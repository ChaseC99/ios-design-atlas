import assert from 'node:assert/strict';
import test from 'node:test';
import { validateMotionRecording } from './record-motion.mjs';

const variant = {
  id: 'fade', label: 'Fade', code: '.transition(.opacity)',
  durationSeconds: 8, versions: [27],
};
const entry = { recordingVariants: [variant] };
const recording = {
  variant: 'fade', label: 'Fade', code: '.transition(.opacity)', os: '27.0',
  requestedDurationSeconds: 8, durationSeconds: 7.98,
  appearance: 'light', textSize: 'Large',
};

test('accepts declared recording metadata without modifying evidence', () => {
  const original = structuredClone(recording);
  assert.equal(validateMotionRecording(entry, recording), variant);
  assert.deepEqual(recording, original);
});

for (const [name, changed, expected] of [
  ['unknown variant', { variant: 'missing' }, /declared recordingVariants/],
  ['changed label', { label: 'Slide' }, /label must match/],
  ['changed code', { code: '.transition(.scale)' }, /code must match/],
  ['missing code', { code: undefined }, /code must match/],
  ['unsupported OS', { os: '26.5' }, /iOS version/],
  ['malformed OS', { os: '27 beta' }, /iOS version/],
  ['numeric OS', { os: 27 }, /iOS version/],
  ['outdated requested duration', { requestedDurationSeconds: 6 }, /Requested recording duration/],
  ['missing requested duration', { requestedDurationSeconds: undefined }, /Requested recording duration/],
  ['string requested duration', { requestedDurationSeconds: '8' }, /Requested recording duration/],
  ['short media', { durationSeconds: 6.999 }, /within one second/],
  ['long media', { durationSeconds: 9.001 }, /within one second/],
  ['missing media duration', { durationSeconds: undefined }, /within one second/],
  ['nonfinite media duration', { durationSeconds: Infinity }, /within one second/],
  ['empty media duration', { durationSeconds: 0 }, /within one second/],
  ['wrong effective appearance', { appearance: 'dark' }, /appearance must be light/],
  ['automatic effective appearance', { appearance: 'automatic' }, /appearance must be light/],
  ['wrong effective text size', { textSize: 'extra-large' }, /text size must be Large/],
  ['missing effective text size', { textSize: undefined }, /text size must be Large/],
]) {
  test(`rejects ${name}`, () => {
    assert.throws(() => validateMotionRecording(entry, { ...recording, ...changed }), expected);
  });
}

test('allows exact one-second duration boundaries', () => {
  for (const durationSeconds of [7, 8, 9]) {
    assert.doesNotThrow(() => validateMotionRecording(entry, { ...recording, durationSeconds }));
  }
});

test('normalizes equivalent effective environment aliases', () => {
  for (const textSize of ['large', 'Large', ' UICTContentSizeCategoryL ']) {
    assert.doesNotThrow(() => validateMotionRecording(entry, {
      ...recording, appearance: ' Light ', textSize,
    }));
  }
});

test('uses default iOS27 support and allows a variant without code', () => {
  const minimal = { id: 'curves', label: 'Three curves', durationSeconds: 8 };
  assert.doesNotThrow(() => validateMotionRecording({ recordingVariants: [minimal] }, {
    ...recording, variant: minimal.id, label: minimal.label, code: undefined, os: '27.1',
  }));
  assert.throws(() => validateMotionRecording({ recordingVariants: [minimal] }, {
    ...recording, variant: minimal.id, label: minimal.label,
  }), /code must match/);
});

test('checks against the current duration declaration', () => {
  assert.throws(() => validateMotionRecording({ recordingVariants: [{ ...variant, durationSeconds: 10 }] }, recording), /Requested recording duration/);
});
