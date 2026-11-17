// Both masks come from Simulator. Older black-masked captures have a
// transparent presentation PNG and keep the original attachment in originals/.
export function publishableCapture(capture) {
  return capture.device !== 'iPhone Duo' || ['simulator-black', 'simulator-alpha'].includes(capture.displayMask);
}
