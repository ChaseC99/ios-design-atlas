import { readFile } from 'node:fs/promises';
import { createHash } from 'node:crypto';
import path from 'node:path';
import { entries } from './catalog.mjs';
import { normalizeAppearance, normalizeTextSize } from './capture-system-surface.mjs';

const expected = [];
for (const entry of await entries()) {
  if (!entry.captureVariants?.length && !entry.recordingVariants?.length) continue;
  const sourceHash = createHash('sha256').update(await readFile(path.join(entry.directory, entry.swiftFile))).digest('hex');
  for (const variant of entry.captureVariants ?? []) {
    for (const os of variant.versions ?? [27]) for (const device of variant.devices ?? ['iphone']) {
      const match = entry.captures.find(c => c.variant === variant.id && Number(c.os.split('.')[0]) === os && (device === 'ipad' ? c.device.includes('iPad') : c.device.includes('iPhone')) && c.sourceSHA256 === sourceHash && normalizeAppearance(c.appearance) === normalizeAppearance(variant.appearance ?? 'light') && normalizeTextSize(c.textSize) === normalizeTextSize(variant.textSize ?? 'large'));
      expected.push({ entry: entry.id, variant: variant.id, os, device, type: 'image', captured: !!match });
    }
  }
  let recordings = [];
  try { recordings = JSON.parse(await readFile(path.join(entry.directory, 'recordings/manifest.json'), 'utf8')).recordings; }
  catch (error) { if (error.code !== 'ENOENT') throw error; }
  for (const variant of entry.recordingVariants ?? []) for (const os of variant.versions ?? [27]) {
    const match = recordings.find(r => r.variant === variant.id && Number(r.os.split('.')[0]) === os && r.sourceSHA256 === sourceHash && normalizeAppearance(r.appearance) === 'light' && normalizeTextSize(r.textSize) === 'large');
    expected.push({ entry: entry.id, variant: variant.id, os, device: 'iphone', type: 'video', captured: !!match });
  }
}
const summary = {
  images: { expected: expected.filter(e => e.type === 'image').length, captured: expected.filter(e => e.type === 'image' && e.captured).length },
  videos: { expected: expected.filter(e => e.type === 'video').length, captured: expected.filter(e => e.type === 'video' && e.captured).length },
};
if (process.argv.includes('--json')) console.log(JSON.stringify({ summary, missing: expected.filter(e => !e.captured) }, null, 2));
else {
  console.log(`Current-source comparisons: ${summary.images.captured}/${summary.images.expected} images; ${summary.videos.captured}/${summary.videos.expected} videos.`);
  for (const id of [...new Set(expected.filter(e => !e.captured).map(e => e.entry))]) {
    const missing = expected.filter(e => e.entry === id && !e.captured);
    console.log(`${id}: ${missing.length} pending`);
  }
}
