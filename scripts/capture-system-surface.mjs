import { execFileSync } from 'node:child_process';
import { readFile, writeFile, mkdir, copyFile } from 'node:fs/promises';
import { constants } from 'node:fs';
import { createHash } from 'node:crypto';
import { parseArgs } from 'node:util';
import path from 'node:path';
import { entries, root } from './catalog.mjs';

const { values } = parseArgs({ options: {
  device: { type: 'string' }, entry: { type: 'string' }, state: { type: 'string' },
  label: { type: 'string' }, 'source-app': { type: 'string' },
  output: { type: 'string' }, import: { type: 'string' }, help: { type: 'boolean' },
} });
if (values.help) {
  console.log(`Record an already-presented native system surface; no UI is opened automatically.
  node scripts/capture-system-surface.mjs --device UUID --entry live-activities \\
    --state 'Compact Dynamic Island; three stops remaining' --output work/activity-compact
Review the original capture.png, then explicitly import the reviewed record:
  node scripts/capture-system-surface.mjs --import work/activity-compact/record.json
The original pixels are preserved. Imports reject changed source or image hashes.
This records appearance, text size, locale, runtime, SDK, Xcode, and capture method.
Use the app built from the current source. This command does not prove that build relationship.
For an observed Apple-app screen, provide --source-app <bundle-id> and --label <app-name>.
The source hash then identifies the accompanying Atlas study, not the observed app's code.`);
  process.exit(0);
}
const run = (program, args) => execFileSync(program, args, { encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'] }).trim();
const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const slug = value => value.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');
const catalog = await entries();
if (values.import) {
  const recordPath = path.resolve(root, values.import);
  const record = JSON.parse(await readFile(recordPath, 'utf8'));
  const entry = catalog.find(item => item.id === record.entry);
  if (!entry) throw new Error('Unknown catalog entry');
  if (record.version !== 1 || record.image !== 'capture.png') throw new Error('Unsupported capture record');
  const currentHash = hash(await readFile(path.join(entry.directory, entry.swiftFile)));
  if (currentHash !== record.capture.sourceSHA256) throw new Error('Source changed; record the current build again.');
  const pngPath = path.join(path.dirname(recordPath), record.image);
  const png = await readFile(pngPath);
  if (png.subarray(0, 8).toString('hex') !== '89504e470d0a1a0a' || hash(png) !== record.imageSHA256) throw new Error('Original PNG does not match record.');
  for (const field of ['device', 'os', 'osBuild', 'sdk', 'xcode', 'appearance', 'textSize', 'locale', 'state', 'capturedAt']) {
    if (typeof record.capture[field] !== 'string' || !record.capture[field]) throw new Error(`Missing ${field}`);
  }
  if (!Number.isFinite(Date.parse(record.capture.capturedAt))) throw new Error('Invalid timestamp');
  if (record.capture.captureMethod !== 'simctl-system-surface') throw new Error('Invalid capture method');
  if (record.capture.sourceApplication && record.capture.sourceApplication !== 'com.chase.Atlas' && !record.capture.label) throw new Error('Observed app captures require a visible label');
  const file = `ios-${slug(record.capture.os)}-${slug(record.capture.device)}-system-${Date.parse(record.capture.capturedAt)}.png`;
  const capture = { ...record.capture, file };
  if (entry.captures.some(item => item.file === file)) throw new Error('This capture is already imported.');
  const captures = [...entry.captures, capture];
  const images = captures.map(item => `### ${item.device} · iOS ${item.os}\n\n${item.state}. ${item.appearance} appearance; ${item.textSize} text; ${item.locale}.\n\n![${entry.title} on ${item.device}, iOS ${item.os}](captures/${item.file})`).join('\n\n');
  const marker = /<!-- captures:start -->[\s\S]*?<!-- captures:end -->/;
  if (!marker.test(entry.markdown)) throw new Error('Missing capture markers');
  await copyFile(pngPath, path.join(entry.directory, 'captures', file), constants.COPYFILE_EXCL);
  await writeFile(path.join(entry.directory, 'captures/manifest.json'), `${JSON.stringify({ captures }, null, 2)}\n`);
  await writeFile(path.join(entry.directory, 'README.md'), entry.markdown.replace(marker, `<!-- captures:start -->\n${images}\n<!-- captures:end -->`));
  console.log(`Imported reviewed system surface for ${entry.id}.`);
} else {
  for (const key of ['device', 'entry', 'state', 'output']) if (!values[key]) throw new Error(`Provide --${key}; see --help.`);
  if (values['source-app'] && values['source-app'] !== 'com.chase.Atlas' && !values.label) throw new Error('Provide --label to identify the observed app.');
  const entry = catalog.find(item => item.id === values.entry);
  if (!entry) throw new Error('Unknown catalog entry');
  const output = path.resolve(root, values.output);
  if (!output.startsWith(path.join(root, 'work') + path.sep)) throw new Error('Keep review artifacts under work/.');
  const inventory = JSON.parse(run('xcrun', ['simctl', 'list', '--json']));
  const [runtimeID, devices] = Object.entries(inventory.devices).find(([, list]) => list.some(item => item.udid === values.device)) ?? [];
  const device = devices?.find(item => item.udid === values.device);
  const runtime = inventory.runtimes.find(item => item.identifier === runtimeID);
  if (!device?.isAvailable || device.state !== 'Booted' || !runtime) throw new Error('Select an available, booted simulator.');
  const deviceModel = inventory.devicetypes.find(item => item.identifier === device.deviceTypeIdentifier)?.name ?? device.name;
  const capture = {
    device: deviceModel, ...(device.name !== deviceModel ? { simulatorName: device.name } : {}),
    os: runtime.version, osBuild: runtime.buildversion,
    sdk: `iOS ${run('xcrun', ['--sdk', 'iphonesimulator', '--show-sdk-version'])}`,
    xcode: run('xcodebuild', ['-version']).replaceAll('\n', '; '),
    appearance: run('xcrun', ['simctl', 'ui', device.udid, 'appearance']),
    textSize: run('xcrun', ['simctl', 'ui', device.udid, 'content_size']),
    locale: run('xcrun', ['simctl', 'spawn', device.udid, 'defaults', 'read', '-g', 'AppleLocale']),
    state: values.state, capturedAt: new Date().toISOString(), framing: 'system',
    ...(values.label ? { label: values.label } : {}),
    sourceApplication: values['source-app'] ?? 'com.chase.Atlas',
    captureMethod: 'simctl-system-surface',
    sourceSHA256: hash(await readFile(path.join(entry.directory, entry.swiftFile))),
  };
  await mkdir(path.dirname(output), { recursive: true });
  await mkdir(output);
  const image = path.join(output, 'capture.png');
  run('xcrun', ['simctl', 'io', device.udid, 'screenshot', image]);
  const record = { version: 1, entry: entry.id, image: 'capture.png', imageSHA256: hash(await readFile(image)), capture };
  await writeFile(path.join(output, 'record.json'), `${JSON.stringify(record, null, 2)}\n`);
  console.log(`Review ${path.relative(root, image)} before importing record.json. Nothing imported.`);
}
