import { publishableCapture } from '../website/src/lib/capture-display.mjs';
import { access, readFile, readlink } from 'node:fs/promises';
import path from 'node:path';
import { entries, isRGBAPNG, root } from './catalog.mjs';

const catalog = await entries();
const ids = new Set();
const names = new Set();
const errors = [];
const capturesByPath = new Map(catalog.flatMap(entry => entry.captures.map(c => [path.join(entry.directory, 'captures', c.file), c])));
for (const entry of catalog) {
  const fail = message => errors.push(`${entry.id ?? entry.directory}: ${message}`);
  for (const field of ['id', 'title', 'summary', 'category', 'family', 'kind', 'demoMinIOS', 'swiftFile', 'view']) {
    if (typeof entry[field] !== 'string' || !entry[field]) fail(`missing ${field}`);
  }
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(entry.id)) fail('ID must be a stable kebab-case slug');
  if (ids.has(entry.id)) fail('duplicate ID');
  if (names.has(entry.swiftFile)) fail('duplicate Swift filename');
  ids.add(entry.id); names.add(entry.swiftFile);
  if (!/^\d+\.\d+$/.test(entry.demoMinIOS ?? '')) fail('demoMinIOS must be major.minor');
  if (!Number.isFinite(entry.order)) fail('order must be a number');
  for (const field of ['ownsNavigation', 'captureKeyboard', 'captureScroll', 'captureManual', 'captureStoreKit']) {
    if (entry[field] !== undefined && typeof entry[field] !== 'boolean') fail(`${field} must be boolean`);
  }
  if (entry.captureManual && !entry.captureManualReason) fail('manual captures require a reason');
  if (entry.captureAction && !['tap', 'longPress'].includes(entry.captureAction)) fail('unsupported captureAction');
  if (entry.captureNavigation !== undefined && typeof entry.captureNavigation !== 'boolean') fail('captureNavigation must be boolean');
  if (!Array.isArray(entry.apis) || !entry.apis.length) fail('APIs are required');
  if (!Array.isArray(entry.tags)) fail('tags must be an array');
  const variantIDs = new Set();
  for (const variant of entry.captureVariants ?? []) {
    if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(variant.id) || variantIDs.has(variant.id)) fail('invalid or duplicate capture variant ID');
    variantIDs.add(variant.id);
    if (!variant.label) fail(`missing variant label: ${variant.id}`);
    if (variant.action === 'tapSystemButton' && !variant.actionLabel) fail(`missing system button label: ${variant.id}`);
    if (variant.manual && !variant.manualReason) fail(`manual variant requires a reason: ${variant.id}`);
    if (variant.appearance && !['light', 'dark'].includes(variant.appearance)) fail('invalid variant appearance');
    if (variant.textSize && !['large', 'xxxLarge', 'accessibility3'].includes(variant.textSize)) fail('invalid variant text size');
    if (variant.devices?.some(device => !['iphone', 'ipad', 'duo'].includes(device))) fail('invalid variant device');
    if (variant.versions?.some(version => !Number.isInteger(version) || version < Number(entry.demoMinIOS))) fail('invalid variant OS');
  }
  if (entry.captureFocus) {
    const { x, y, width, height } = entry.captureFocus;
    if (![x,y,width,height].every(Number.isFinite) || x < 0 || y < 0 || width <= 0 || height <= 0 || x + width > 1.001 || y + height > 1.001) fail('capture focus must fit inside normalized image bounds');
  }
  const recordingIDs = new Set();
  for (const variant of entry.recordingVariants ?? []) {
    if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(variant.id) || recordingIDs.has(variant.id)) fail('invalid or duplicate recording variant ID');
    recordingIDs.add(variant.id);
    if (!variant.label || !Number.isFinite(variant.durationSeconds) || variant.durationSeconds < 1 || variant.durationSeconds > 30) fail('invalid recording label or duration');
  }
  try {
    const manifest = JSON.parse(await readFile(path.join(entry.directory, 'recordings/manifest.json'), 'utf8'));
    for (const recording of manifest.recordings) {
      for (const field of ['file', 'label', 'variant', 'device', 'os', 'osBuild', 'sdk', 'xcode', 'recordedAt', 'sourceSHA256', 'videoSHA256']) {
        if (!recording[field]) fail(`recording missing ${field}`);
      }
      if (path.basename(recording.file) !== recording.file || !recording.file.endsWith('.mp4')) fail('invalid recording filename');
      try { await access(path.join(entry.directory, 'recordings', recording.file)); }
      catch { fail(`missing recording ${recording.file}`); }
    }
  } catch (error) { if (error.code !== 'ENOENT') fail(`invalid recordings: ${error.message}`); }
  try {
    const code = await readFile(path.join(entry.directory, entry.swiftFile), 'utf8');
    if (!code.includes(`struct ${entry.view}: View`)) fail('Swift view does not match metadata');
    const link = path.join(root, 'app/Atlas/Atlas/Examples', entry.swiftFile);
    if (path.resolve(path.dirname(link), await readlink(link)) !== path.join(entry.directory, entry.swiftFile)) fail('wrong Swift symlink');
  } catch (error) { fail(error.message); }
  const prose = entry.markdown.replace(/^```[^\n]*\n[\s\S]*?^```\s*$/gm, '').replace(/`[^`\n]*`/g, '');
  for (const image of prose.matchAll(/!\[[^\]]*\]\(([^ )]+\.png)\)/g)) {
    const capture = capturesByPath.get(path.resolve(entry.directory, image[1]));
    if (capture && !publishableCapture(capture)) fail(`use a full-display Duo screenshot: ${image[1]}`);
  }
  for (const match of prose.matchAll(/!?\[[^\]]*\]\(([^)]+)\)/g)) {
    const url = match[1];
    if (/^(https?:|#)/.test(url)) continue;
    try { await access(path.resolve(entry.directory, url)); } catch { fail(`broken local link: ${url}`); }
  }
  for (const capture of entry.captures ?? []) {
    for (const field of ['file', 'device', 'os', 'osBuild', 'sdk', 'xcode', 'appearance', 'textSize', 'locale', 'state', 'capturedAt', 'sourceSHA256']) {
      if (!capture[field]) fail(`capture missing ${field}`);
    }
    const file = path.join(entry.directory, 'captures', capture.file);
    try {
      if (capture.device === 'iPhone Duo' && publishableCapture(capture)) {
        if (!isRGBAPNG(await readFile(file))) fail(`Duo gallery PNG requires transparency: ${capture.file}`);
        if (capture.displayMask === 'simulator-black') await access(path.join(path.dirname(file), 'originals', capture.file));
      } else {
        await access(file);
      }
    } catch (error) { fail(error.message); }
  }
}
if (!catalog.length) errors.push('Catalog is empty');
if (errors.length) { console.error(errors.join('\n')); process.exit(1); }
console.log(`Validated ${catalog.length} entries, local links, Swift references, and capture provenance.`);
