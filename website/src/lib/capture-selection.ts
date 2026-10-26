// Curate presentation without deleting any original evidence.
export interface SelectableCapture {
  file: string; os: string; device: string; capturedAt: string;
  state?: string; label?: string; variant?: string; appearance: string; textSize: string; locale: string;
}
export function selectCaptures<T extends SelectableCapture>(captures: T[], featuredOS?: number[], variantOrder: string[] = [], featuredDevices?: ('iphone' | 'ipad')[]) {
  if (!featuredOS && !variantOrder.length && !featuredDevices) return { featured: captures, archived: [] as T[] };
  const eligible = featuredDevices ? captures.filter(c => featuredDevices.some(device =>
    device === 'ipad' ? c.device.startsWith('iPad') : c.device.startsWith('iPhone')
  )) : captures;
  const preferred = eligible.filter(c => !featuredOS || featuredOS.includes(Number(c.os.split('.')[0])));
  // Runtime fallback stays within the explicitly requested device families.
  const available = preferred.length ? preferred : eligible;
  const deviceKey = (c: T) => `${c.os}:${c.device}`;
  const withVariants = new Set(available.filter(c => c.variant).map(deviceKey));
  const newest = new Map<string, T>();
  for (const capture of available) {
    if (capture.variant && variantOrder.length && !variantOrder.includes(capture.variant)) continue;
    if (!capture.variant && withVariants.has(deviceKey(capture))) continue;
    const key = [deviceKey(capture), capture.variant ?? capture.state ?? capture.label ?? 'default', capture.appearance, capture.textSize, capture.locale].join(':');
    const previous = newest.get(key);
    if (!previous || previous.capturedAt < capture.capturedAt) newest.set(key, capture);
  }
  const order = (c: T) => c.variant ? variantOrder.indexOf(c.variant) : -1;
  const featured = [...newest.values()].sort((a,b) => order(a) - order(b) || a.os.localeCompare(b.os, undefined, { numeric: true }) || a.device.localeCompare(b.device));
  const selected = new Set(featured.map(c => c.file));
  return { featured, archived: captures.filter(c => !selected.has(c.file)) };
}
