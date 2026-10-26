// Curate presentation without deleting any original evidence.
interface CaptureEnvironment {
  file: string; os: string; device: string;
  appearance: string; textSize: string; locale: string; sourceSHA256?: string;
}
export interface SelectableCapture extends CaptureEnvironment {
  capturedAt: string; state?: string; label?: string; variant?: string;
}
export interface SelectableRecording extends CaptureEnvironment {
  recordedAt: string; variant: string;
}
type DeviceFamily = 'iphone' | 'ipad';

const deviceKey = (capture: CaptureEnvironment) => `${capture.os}:${capture.device}`;
const environmentKey = (capture: CaptureEnvironment) => {
  const compactSize = capture.textSize.replace(/[^a-z0-9]/gi, '').toLowerCase();
  const textSize = ['large', 'uictcontentsizecategoryl'].includes(compactSize) ? 'large'
    : ['xxxlarge', 'extraextraextralarge', 'uictcontentsizecategoryxxxl'].includes(compactSize) ? 'xxxlarge'
    : ['accessibility3', 'accessibilityextralarge', 'uictcontentsizecategoryaccessibilityxl'].includes(compactSize) ? 'accessibility3'
    : compactSize;
  return [capture.appearance.trim().toLowerCase(), textSize, capture.locale].join(':');
};
const shouldReplace = (source: string | undefined, date: string, previousSource: string | undefined, previousDate: string, currentSourceHash?: string) => {
  const current = !!currentSourceHash && source === currentSourceHash;
  const previousCurrent = !!currentSourceHash && previousSource === currentSourceHash;
  return current !== previousCurrent ? current : date > previousDate;
};

export function selectCaptures<T extends SelectableCapture>(captures: T[], featuredOS?: number[], variantOrder: string[] = [], featuredDevices?: DeviceFamily[], currentSourceHash?: string) {
  if (!featuredOS && !variantOrder.length && !featuredDevices && !currentSourceHash) return { featured: captures, archived: [] as T[] };
  const eligible = captures.filter(capture =>
    (!featuredDevices || featuredDevices.some(device => device === 'ipad' ? capture.device.startsWith('iPad') : capture.device.startsWith('iPhone')))
    && (!capture.variant || !variantOrder.length || variantOrder.includes(capture.variant))
  );
  // Apply variant eligibility before runtime fallback and baseline suppression.
  const preferred = eligible.filter(c => !featuredOS || featuredOS.includes(Number(c.os.split('.')[0])));
  const available = preferred.length ? preferred : eligible;
  const withVariants = new Set(available.filter(c => c.variant).map(deviceKey));
  const newest = new Map<string, T>();
  for (const capture of available) {
    if (!capture.variant && withVariants.has(deviceKey(capture))) continue;
    const key = [deviceKey(capture), capture.variant ?? capture.state ?? capture.label ?? 'default', environmentKey(capture)].join(':');
    const previous = newest.get(key);
    if (!previous || shouldReplace(capture.sourceSHA256, capture.capturedAt, previous.sourceSHA256, previous.capturedAt, currentSourceHash)) newest.set(key, capture);
  }
  const order = (c: T) => c.variant ? variantOrder.indexOf(c.variant) : -1;
  const featured = [...newest.values()].sort((a,b) => order(a) - order(b) || a.os.localeCompare(b.os, undefined, { numeric: true }) || a.device.localeCompare(b.device));
  const selected = new Set(featured.map(c => c.file));
  return { featured, archived: captures.filter(c => !selected.has(c.file)) };
}

export function selectRecordings<T extends SelectableRecording>(recordings: T[], variantOrder: string[] = [], currentSourceHash?: string) {
  const newest = new Map<string, T>();
  for (const recording of recordings) {
    if (variantOrder.length && !variantOrder.includes(recording.variant)) continue;
    const key = [deviceKey(recording), recording.variant, environmentKey(recording)].join(':');
    const previous = newest.get(key);
    if (!previous || shouldReplace(recording.sourceSHA256, recording.recordedAt, previous.sourceSHA256, previous.recordedAt, currentSourceHash)) newest.set(key, recording);
  }
  const featured = [...newest.values()].sort((a,b) => variantOrder.indexOf(a.variant) - variantOrder.indexOf(b.variant) || a.os.localeCompare(b.os, undefined, { numeric: true }) || a.device.localeCompare(b.device));
  const selected = new Set(featured.map(recording => recording.file));
  return { featured, archived: recordings.filter(recording => !selected.has(recording.file)) };
}

export function selectMedia<C extends SelectableCapture, R extends SelectableRecording>(captures: C[], recordings: R[], options: {
  featuredOS?: number[]; variantOrder?: string[]; featuredDevices?: DeviceFamily[];
  recordingOrder?: string[]; currentSourceHash?: string; recordingOnly?: boolean;
}) {
  const images = selectCaptures(captures, options.featuredOS, options.variantOrder, options.featuredDevices, options.currentSourceHash);
  const motion = selectRecordings(recordings, options.recordingOrder, options.currentSourceHash);
  const hasCurrentMotion = !!options.currentSourceHash && motion.featured.some(recording => recording.sourceSHA256 === options.currentSourceHash);
  const featured = options.recordingOnly && hasCurrentMotion
    ? images.featured.filter(capture => (capture.variant && capture.variant !== 'default') || (capture.state && capture.state !== 'default'))
    : images.featured;
  const selected = new Set(featured.map(capture => capture.file));
  return { featured, archived: captures.filter(capture => !selected.has(capture.file)), recordings: motion.featured, archivedRecordings: motion.archived };
}
