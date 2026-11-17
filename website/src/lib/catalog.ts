import type { CollectionEntry } from 'astro:content';
import type { ImageMetadata } from 'astro';
import { publishableCapture } from './capture-display.mjs';
import { selectMedia } from './capture-selection';
import { createHash } from 'node:crypto';
import { createMarkdownProcessor } from '@astrojs/markdown-remark';

const markdown = createMarkdownProcessor();

const images = import.meta.glob<ImageMetadata>('../../../catalog/**/captures/*.png', { eager: true, import: 'default' });
const manifests = import.meta.glob<{ captures: Capture[] }>('../../../catalog/**/captures/manifest.json', { eager: true, import: 'default' });
const videos = import.meta.glob<string>('../../../catalog/**/recordings/*.mp4', { eager: true, query: '?url', import: 'default' });
const recordingManifests = import.meta.glob<{ recordings: Recording[] }>('../../../catalog/**/recordings/manifest.json', { eager: true, import: 'default' });
export interface Recording {
  file: string; label: string; code?: string; variant: string; durationSeconds: number;
  device: string; os: string; osBuild: string; sdk: string; xcode: string;
  appearance: string; textSize: string; locale: string;
  sourceSHA256: string; videoSHA256: string; recordedAt: string; url?: string;
}
const sources = import.meta.glob<string>('../../../catalog/**/*.swift', { eager: true, query: '?raw', import: 'default' });
export interface Capture {
  file: string; device: string; os: string; osBuild: string; state: string;
  appearance: string; textSize: string; locale: string; xcode: string; sdk: string;
  capturedAt: string; sourceSHA256: string; image?: ImageMetadata;
  framing?: 'screen' | 'isolated' | 'system'; environmentNotes?: string;
  label?: string; sourceApplication?: string; variant?: string; code?: string;
  simulatorName?: string; displayMask?: 'simulator-black' | 'simulator-alpha';
}
export async function details(entry: CollectionEntry<'catalog'>) {
  const manifestPath = Object.keys(manifests).find(key => key.endsWith(`/${entry.id}/captures/manifest.json`));
  if (!manifestPath) throw new Error(`Missing capture manifest for ${entry.id}`);
  const directory = manifestPath.replace('/captures/manifest.json', '');
  const manifest = manifests[`${directory}/captures/manifest.json`];
  if (!manifest) throw new Error(`Missing capture manifest for ${entry.id}`);
  const captures: Capture[] = manifest.captures.filter(publishableCapture).map((capture: Capture) => ({
    ...capture,
    image: images[`${directory}/captures/${capture.file}`],
  })).sort((a, b) => a.os.localeCompare(b.os, undefined, { numeric: true }));
  const source = sources[`${directory}/${entry.data.swiftFile}`];
  if (!source) throw new Error(`Missing Swift source for ${entry.id}`);
  const allRecordings = (recordingManifests[`${directory}/recordings/manifest.json`]?.recordings ?? []).map(recording => ({ ...recording, url: videos[`${directory}/recordings/${recording.file}`] }));
  const body = entry.body ?? '';
  const description = body.split(/\n\s*\n/).map(part => part.trim())
    .find(part => part && !/^(#|```|<!--)/.test(part)) ?? entry.data.summary;
  const snippet = body.match(/^```swift\s*\n([\s\S]*?)^```/m)?.[1].trim();
  const descriptionHTML = (await (await markdown).render(description)).code;
  const currentSourceHash = createHash('sha256').update(source).digest('hex');
  const options = {
    featuredDevices: entry.data.featuredDevices,
    variantOrder: entry.data.captureVariants?.map(variant => variant.id),
    recordingOrder: entry.data.recordingVariants?.map(variant => variant.id),
    currentSourceHash,
    recordingOnly: !!entry.data.recordingVariants?.length && !entry.data.captureVariants?.length,
  };
  const media = selectMedia(captures, allRecordings, { ...options, featuredOS: entry.data.featuredOS });
  const versions = [...new Set([...captures, ...allRecordings].map(item => parseInt(item.os)))].sort((a,b) => a-b);
  const galleries = versions.map(version => {
    const stills = captures.filter(c => parseInt(c.os) === version);
    const videos = allRecordings.filter(r => parseInt(r.os) === version);
    // An older demo can illustrate a different question. Keep those originals
    // accessible, but never caption them as evidence of the new comparison.
    const relevantStills = entry.data.oneChange ? stills.filter(c => c.sourceSHA256 === currentSourceHash) : stills;
    const relevantVideos = entry.data.oneChange ? videos.filter(r => r.sourceSHA256 === currentSourceHash) : videos;
    const selected = selectMedia(relevantStills, relevantVideos, options);
    const primary = new Set(selected.featured.map(c => c.file));
    return { version, ...selected, archived: stills.filter(c => !primary.has(c.file)),
      awaitingComparison: entry.data.oneChange && !selected.featured.length && !selected.recordings.length };
  });
  const preferred = versions.filter(version => entry.data.featuredOS?.includes(version));
  const initialVersion = preferred.at(-1) ?? versions.at(-1);
  return { captures, ...media, galleries, initialVersion, source, description: description.replace(/`([^`]+)`/g, '$1'), descriptionHTML, snippet, catalogPath: directory.replace('../../../', '') };
}
export function collections(entries: CollectionEntry<'catalog'>[]) {
  return [...new Set(entries.map(entry => entry.data.category))].map(name => ({
    name,
    entries: entries.filter(entry => entry.data.category === name),
  }));
}
export const github = 'https://github.com/ChaseC99/ios-design-atlas';
