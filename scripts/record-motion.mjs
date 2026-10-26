import { execFileSync, spawn } from 'node:child_process';
import { readFile, writeFile, mkdir, copyFile, realpath, stat } from 'node:fs/promises';
import { constants } from 'node:fs';
import { createHash } from 'node:crypto';
import { parseArgs } from 'node:util';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { normalizeAppearance, normalizeTextSize } from './capture-system-surface.mjs';
import { entries, root } from './catalog.mjs';

function variantFor(entry, id) {
  const variant = entry.recordingVariants?.find(item => item.id === id);
  if (!variant || !/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(variant.id)) {
    throw new Error('Choose a declared recordingVariants id from this entry.');
  }
  if (typeof variant.label !== 'string' || !variant.label.trim()) throw new Error('Recording variant requires a label.');
  if (!Number.isFinite(variant.durationSeconds) || variant.durationSeconds < 1 || variant.durationSeconds > 30) {
    throw new Error('Recording duration must be between 1 and 30 seconds.');
  }
  if (variant.versions !== undefined && (!Array.isArray(variant.versions) || !variant.versions.length || variant.versions.some(v => !Number.isInteger(v) || v < 18))) {
    throw new Error('Recording versions must be an array of iOS major versions.');
  }
  if (variant.code !== undefined && typeof variant.code !== 'string') throw new Error('Recording code must be text.');
  return variant;
}

export function validateMotionRecording(entry, item) {
  const variant = variantFor(entry, item.variant);
  if (item.label !== variant.label) throw new Error('Recording label must match the declared variant.');
  if (item.code !== variant.code) throw new Error('Recording code must match the declared variant.');
  if (typeof item.os !== 'string' || !/^\d+(?:\.\d+)*$/.test(item.os)
      || !(variant.versions ?? [27]).includes(Number(item.os.split('.')[0]))) {
    throw new Error('Recording variant is not requested for this iOS version.');
  }
  if (item.requestedDurationSeconds !== variant.durationSeconds) {
    throw new Error('Requested recording duration must match the current declared variant.');
  }
  if (!Number.isFinite(item.durationSeconds) || item.durationSeconds <= 0
      || Math.abs(item.durationSeconds - variant.durationSeconds) > 1) {
    throw new Error('Actual recording duration must be within one second of the declared duration.');
  }
  if (normalizeAppearance(item.appearance) !== 'light') {
    throw new Error('Effective recording appearance must be light.');
  }
  if (normalizeTextSize(item.textSize) !== 'large') {
    throw new Error('Effective recording text size must be Large.');
  }
  return variant;
}

async function main() {
const { values } = parseArgs({ options: {
  device: { type: 'string' }, entry: { type: 'string' }, variant: { type: 'string' },
  output: { type: 'string' }, import: { type: 'string' }, help: { type: 'boolean' },
} });
if (values.help) {
  console.log(`Record a catalog motion variant from an already-installed Atlas build.
  node scripts/record-motion.mjs --device UUID --entry animation-curves \\
    --variant curves --output work/animation-curves-review
Review the original recording.mp4, then explicitly import the reviewed record:
  node scripts/record-motion.mjs --import work/animation-curves-review/record.json

The entry must declare recordingVariants in README frontmatter. Duration is 1–30 seconds.
Recording relaunches com.chase.Atlas with ATLAS_RECORDING=1, the named ATLAS_VARIANT,
light appearance, and standard Large text. The simulator must already be booted.
The app launches just before recording; motion examples should dwell initially and loop.
No build, install, transcoding, or automatic import is performed. Output must be a new
folder beneath work/. Use an installed app built from current source; its build/source
relationship cannot be proved by this command. Imports preserve original H.264 pixels
and reject changed source/video hashes. Review is required before --import.`);
  process.exit(0);
}
if (values.import && ['device', 'entry', 'variant', 'output'].some(key => values[key])) {
  throw new Error('Use --import by itself; see --help.');
}
const run = (program, args, options = {}) => execFileSync(program, args, {
  encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'], timeout: 30_000, ...options,
}).trim();
const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const slug = value => value.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');
const inside = (base, file) => file.startsWith(base + path.sep);
const catalog = await entries();
const appID = 'com.chase.Atlas';

async function reviewPath(value, existing = false) {
  const target = path.resolve(root, value);
  const work = path.resolve(root, 'work');
  if (!inside(work, target)) throw new Error('Keep review artifacts under work/.');
  const physicalWork = await realpath(work);
  let parent = existing ? target : path.dirname(target);
  for (;;) {
    try {
      const physicalParent = await realpath(parent);
      if (physicalParent !== physicalWork && !inside(physicalWork, physicalParent)) {
        throw new Error('Review path escapes work/ through a symlink.');
      }
      break;
    } catch (error) {
      if (error.code !== 'ENOENT') throw error;
      if (parent === path.dirname(parent)) throw error;
      parent = path.dirname(parent);
    }
  }
  return target;
}

// A finalized MP4 must contain media and a movie header, not just a partial ftyp.
function boxes(bytes, start = 0, end = bytes.length) {
  const result = [];
  for (let offset = start; offset < end;) {
    if (offset + 8 > end) throw new Error('Truncated MP4 box.');
    let size = bytes.readUInt32BE(offset);
    let header = 8;
    if (size === 1) {
      if (offset + 16 > end) throw new Error('Truncated MP4 extended box.');
      size = Number(bytes.readBigUInt64BE(offset + 8)); header = 16;
    } else if (size === 0) size = end - offset;
    if (!Number.isSafeInteger(size) || size < header || offset + size > end) throw new Error('Invalid MP4 box size.');
    result.push({ type: bytes.toString('ascii', offset + 4, offset + 8), start: offset + header, end: offset + size });
    offset += size;
  }
  return result;
}
function videoDuration(bytes) {
  const top = boxes(bytes);
  const movie = top.find(box => box.type === 'moov');
  if (!top.some(box => box.type === 'ftyp') || !top.some(box => box.type === 'mdat' && box.end > box.start) || !movie) {
    throw new Error('Recording is empty or is not a finalized MP4.');
  }
  const header = boxes(bytes, movie.start, movie.end).find(box => box.type === 'mvhd');
  if (!header) throw new Error('MP4 duration header is missing.');
  const version = bytes[header.start];
  const required = version === 1 ? 32 : 20;
  if (![0, 1].includes(version) || header.end - header.start < required) throw new Error('Invalid MP4 duration header.');
  const scale = bytes.readUInt32BE(header.start + (version === 1 ? 20 : 12));
  const duration = version === 1 ? Number(bytes.readBigUInt64BE(header.start + 24)) : bytes.readUInt32BE(header.start + 16);
  const seconds = duration / scale;
  if (!Number.isFinite(seconds) || seconds <= 0 || seconds > 40) throw new Error('Invalid or unexpectedly long recording.');
  return Math.round(seconds * 1000) / 1000;
}
function markdownText(value) {
  return value.replaceAll('\\', '\\\\').replaceAll('[', '\\[').replaceAll(']', '\\]').replaceAll('\n', ' ');
}
function recordingMarkdown(entry, recordings) {
  const links = recordings.map(item => `### ${markdownText(item.label)} · iOS ${item.os}\n\n${markdownText(item.device)} · ${item.appearance} appearance · ${item.textSize} text · ${item.durationSeconds} seconds\n\n[Watch ${markdownText(item.label)}](recordings/${item.file})`).join('\n\n');
  const block = `<!-- recordings:start -->\n${links}\n<!-- recordings:end -->`;
  const marker = /<!-- recordings:start -->[\s\S]*?<!-- recordings:end -->/;
  if (marker.test(entry.markdown)) return entry.markdown.replace(marker, block);
  if (/<!-- recordings:(?:start|end) -->/.test(entry.markdown)) throw new Error('Incomplete recording markers.');
  if (/^## Recordings\s*$/m.test(entry.markdown)) throw new Error('Existing Recordings section needs recording markers before import.');
  if (entry.markdown.includes('\n## Full example\n')) return entry.markdown.replace('\n## Full example\n', `\n## Recordings\n\n${block}\n\n## Full example\n`);
  return `${entry.markdown.trimEnd()}\n\n## Recordings\n\n${block}\n`;
}

async function recordVideo(device, filename, seconds) {
  const child = spawn('xcrun', ['simctl', 'io', device, 'recordVideo', '--codec=h264', filename], { stdio: ['ignore', 'pipe', 'pipe'] });
  let diagnostics = '';
  let stopTimer, killTimer;
  let requestedStop = false;
  let interrupted = false;
  const stop = () => {
    requestedStop = true;
    child.kill('SIGINT');
    killTimer = setTimeout(() => child.kill('SIGKILL'), 10_000);
  };
  const cancel = () => { interrupted = true; clearTimeout(stopTimer); if (!requestedStop) stop(); };
  process.on('SIGINT', cancel);
  process.on('SIGTERM', cancel);
  child.stdout.on('data', bytes => { diagnostics += bytes.toString(); });
  child.stderr.on('data', bytes => { diagnostics += bytes.toString(); });
  try {
    await new Promise((resolve, reject) => {
      child.once('error', reject);
      child.once('spawn', () => { stopTimer = setTimeout(stop, seconds * 1000); });
      child.once('close', (code, signal) => {
        if (interrupted) reject(new Error('Recording interrupted; nothing imported.'));
        else if (!requestedStop || code !== 0 || signal) reject(new Error(`simctl recording failed (${code ?? signal}): ${diagnostics.trim()}`));
        else if (/\b(error|failed|failure)\b/i.test(diagnostics)) reject(new Error(`simctl reported a recording error: ${diagnostics.trim()}`));
        else resolve();
      });
    });
  } finally {
    clearTimeout(stopTimer); clearTimeout(killTimer);
    process.off('SIGINT', cancel); process.off('SIGTERM', cancel);
  }
}

if (values.import) {
  const recordPath = await reviewPath(values.import, true);
  const record = JSON.parse(await readFile(recordPath, 'utf8'));
  if (record.version !== 1 || record.video !== 'recording.mp4' || !record.recording) throw new Error('Unsupported recording record.');
  const entry = catalog.find(item => item.id === record.entry);
  if (!entry) throw new Error('Unknown catalog entry.');
  const item = record.recording;
  for (const field of ['device', 'os', 'osBuild', 'sdk', 'xcode', 'appearance', 'textSize', 'locale', 'label', 'variant', 'recordedAt', 'sourceSHA256', 'videoSHA256']) {
    if (typeof item[field] !== 'string' || !item[field]) throw new Error(`Missing ${field}.`);
  }
  if (!Number.isFinite(Date.parse(item.recordedAt)) || item.captureMethod !== 'simctl-video' || item.sourceApplication !== appID) throw new Error('Invalid recording metadata.');
  validateMotionRecording(entry, item);
  if (hash(await readFile(path.join(entry.directory, entry.swiftFile))) !== item.sourceSHA256) throw new Error('Source changed; record the current build again.');
  const video = await reviewPath(path.join(path.dirname(recordPath), record.video), true);
  const bytes = await readFile(video);
  if (hash(bytes) !== item.videoSHA256) throw new Error('Original video does not match record.');
  if (videoDuration(bytes) !== item.durationSeconds) throw new Error('Video duration does not match record.');
  const directory = path.join(entry.directory, 'recordings');
  const manifestPath = path.join(directory, 'manifest.json');
  let recordings = [];
  try { recordings = JSON.parse(await readFile(manifestPath, 'utf8')).recordings; }
  catch (error) { if (error.code !== 'ENOENT') throw error; }
  if (!Array.isArray(recordings)) throw new Error('Invalid recordings manifest.');
  const file = `ios-${slug(item.os)}-${slug(item.device)}-${item.variant}-${Date.parse(item.recordedAt)}.mp4`;
  if (recordings.some(existing => existing.file === file || existing.videoSHA256 === item.videoSHA256)) throw new Error('This recording is already imported.');
  recordings = [...recordings, { ...item, file }];
  const markdown = recordingMarkdown(entry, recordings);
  await mkdir(directory, { recursive: true });
  await copyFile(video, path.join(directory, file), constants.COPYFILE_EXCL);
  await writeFile(manifestPath, `${JSON.stringify({ recordings }, null, 2)}\n`);
  await writeFile(path.join(entry.directory, 'README.md'), markdown);
  console.log(`Imported reviewed recording for ${entry.id}: ${item.label}.`);
} else {
  for (const key of ['device', 'entry', 'variant', 'output']) if (!values[key]) throw new Error(`Provide --${key}; see --help.`);
  const entry = catalog.find(item => item.id === values.entry);
  if (!entry) throw new Error('Unknown catalog entry.');
  const variant = variantFor(entry, values.variant);
  const output = await reviewPath(values.output);
  try { await stat(output); throw new Error('Output already exists; choose a new work/ folder.'); }
  catch (error) { if (error.code !== 'ENOENT') throw error; }
  const inventory = JSON.parse(run('xcrun', ['simctl', 'list', '--json']));
  const [runtimeID, devices] = Object.entries(inventory.devices).find(([, list]) => list.some(item => item.udid === values.device)) ?? [];
  const device = devices?.find(item => item.udid === values.device);
  const runtime = inventory.runtimes.find(item => item.identifier === runtimeID);
  if (!device?.isAvailable || device.state !== 'Booted' || !runtime) throw new Error('Select an available, booted simulator.');
  if (!(variant.versions ?? [27]).includes(Number.parseInt(runtime.version, 10))) throw new Error('This recording variant does not target the selected iOS version.');
  run('xcrun', ['simctl', 'get_app_container', device.udid, appID, 'app']);
  const model = inventory.devicetypes.find(item => item.identifier === device.deviceTypeIdentifier)?.name ?? device.name;
  const sourceSHA256 = hash(await readFile(path.join(entry.directory, entry.swiftFile)));
  const recording = {
    device: model, ...(device.name !== model ? { simulatorName: device.name } : {}),
    os: runtime.version, osBuild: runtime.buildversion,
    sdk: `iOS ${run('xcrun', ['--sdk', 'iphonesimulator', '--show-sdk-version'])}`,
    xcode: run('xcodebuild', ['-version']).replaceAll('\n', '; '),
    appearance: 'light', textSize: 'Large',
    simulatorAppearance: run('xcrun', ['simctl', 'ui', device.udid, 'appearance']),
    simulatorTextSize: run('xcrun', ['simctl', 'ui', device.udid, 'content_size']),
    locale: run('xcrun', ['simctl', 'spawn', device.udid, 'defaults', 'read', '-g', 'AppleLocale']),
    variant: variant.id, label: variant.label, ...(variant.code ? { code: variant.code } : {}),
    requestedDurationSeconds: variant.durationSeconds,
    sourceApplication: appID, captureMethod: 'simctl-video', sourceSHA256,
  };
  await mkdir(path.dirname(output), { recursive: true });
  await mkdir(output);
  run('xcrun', ['simctl', 'launch', '--terminate-running-process', device.udid, appID, '--entry', entry.id, '--capture'], {
    env: { ...process.env, SIMCTL_CHILD_ATLAS_RECORDING: '1', SIMCTL_CHILD_ATLAS_VARIANT: variant.id, SIMCTL_CHILD_ATLAS_APPEARANCE: 'light', SIMCTL_CHILD_ATLAS_TEXT_SIZE: 'large' },
  });
  // simctl launch returns before SwiftUI has rendered. Let the native launch
  // transition finish; review still verifies that the first frame is complete.
  await new Promise(resolve => setTimeout(resolve, 5000));
  recording.recordedAt = new Date().toISOString();
  const video = path.join(output, 'recording.mp4');
  await recordVideo(device.udid, video, variant.durationSeconds);
  const bytes = await readFile(video);
  recording.durationSeconds = videoDuration(bytes);
  if (recording.durationSeconds < variant.durationSeconds - 1) throw new Error('Recording started too late; review and record the full sequence again.');
  recording.videoSHA256 = hash(bytes);
  validateMotionRecording(entry, recording);
  if (hash(await readFile(path.join(entry.directory, entry.swiftFile))) !== sourceSHA256) throw new Error('Source changed while recording; record the current build again.');
  await writeFile(path.join(output, 'record.json'), `${JSON.stringify({ version: 1, entry: entry.id, video: 'recording.mp4', recording }, null, 2)}\n`, { flag: 'wx' });
  console.log(`Review ${path.relative(root, video)} before importing record.json. Nothing imported.`);
}

}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  await main();
}
