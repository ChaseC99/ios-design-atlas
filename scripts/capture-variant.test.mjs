import assert from 'node:assert/strict';
import test from 'node:test';
import {
  effectiveEnvironment,
  normalizeAppearance,
  normalizeTextSize,
  validateVariantCapture,
} from './capture-system-surface.mjs';

import { publishableCapture } from '../website/src/lib/capture-display.mjs';

const variant = {
  id: 'selected-result', label: 'Loaded selection', code: 'loadTransferable()',
  versions: [27], devices: ['iphone'], appearance: 'light', textSize: 'large',
};
const entry = { captureVariants: [variant] };
const capture = {
  variant: variant.id, label: variant.label, code: variant.code,
  os: '27.0', device: 'iPhone 18 Pro', appearance: 'light', textSize: 'Large',
};

test('accepts a declared variant without changing its metadata', () => {
  const original = structuredClone(capture);
  assert.doesNotThrow(() => validateVariantCapture(entry, capture));
  assert.deepEqual(capture, original);
});

for (const [name, changed, message] of [
  ['unknown variant', { variant: 'missing' }, /declared capture variant/],
  ['conflicting label', { label: 'Choose one' }, /label must match/],
  ['conflicting code', { code: 'differentAPI()' }, /code must match/],
  ['unsupported OS', { os: '26.5' }, /iOS version/],
  ['malformed OS', { os: '27 beta' }, /iOS version/],
  ['unsupported device', { device: 'iPad Pro' }, /device/],
  ['wrong appearance', { appearance: 'dark' }, /appearance/],
  ['wrong text size', { textSize: 'accessibility3' }, /text size/],
]) {
  test(`rejects ${name} before a manual capture can be imported`, () => {
    assert.throws(() => validateVariantCapture(entry, { ...capture, ...changed }), message);
  });
}

test('uses the declared default environment and permits variants without code', () => {
  const minimal = { id: 'plain', label: 'Plain' };
  assert.doesNotThrow(() => validateVariantCapture({ captureVariants: [minimal] }, {
    variant: minimal.id, label: minimal.label, os: '27.1', device: 'iPad Pro',
    appearance: 'Light', textSize: 'large',
  }));
});

test('accepts canonical simulator aliases used by comparison status', () => {
  assert.equal(normalizeAppearance(' Dark '), 'dark');
  for (const [declared, aliases] of [
    ['large', ['Large', 'UICTContentSizeCategoryL']],
    ['xxxLarge', ['extra-extra-extra-large', 'UICTContentSizeCategoryXXXL']],
    ['accessibility3', ['accessibility-extra-large', 'UICTContentSizeCategoryAccessibilityXL']],
  ]) {
    for (const alias of aliases) {
      assert.equal(normalizeTextSize(alias), declared);
      assert.doesNotThrow(() => validateVariantCapture({ captureVariants: [{ ...variant, textSize: declared }] }, {
        ...capture, appearance: 'Light', textSize: alias,
      }));
    }
  }
  assert.notEqual(normalizeTextSize('accessibility-large'), normalizeTextSize('accessibility3'));
  assert.notEqual(normalizeAppearance('dark'), normalizeAppearance('light'));
});

test('requires both effective app settings instead of inferring them from a variant', () => {
  for (const options of [
    { variant: variant.id },
    { variant: variant.id, appearance: 'light' },
    { variant: variant.id, 'text-size': 'large' },
  ]) {
    assert.throws(() => effectiveEnvironment(options, 'light', 'Large'), /both --appearance and --text-size/);
  }
});

test('rejects invalid explicit settings', () => {
  assert.throws(() => effectiveEnvironment({ appearance: 'automatic', 'text-size': 'large' }, 'light', 'Large'), /--appearance/);
  assert.throws(() => effectiveEnvironment({ appearance: 'light', 'text-size': 'huge' }, 'light', 'Large'), /--text-size/);
});

test('keeps explicit app overrides and documents differing simulator settings', () => {
  const result = effectiveEnvironment({ variant: variant.id, appearance: 'light', 'text-size': 'large' }, 'dark', 'accessibility-extra-large');
  assert.equal(result.appearance, 'light');
  assert.equal(result.textSize, 'large');
  assert.match(result.environmentNotes, /explicitly declared.*light appearance; large text/);
  assert.match(result.environmentNotes, /Simulator settings differ: dark appearance; accessibility-extra-large text/);
});

test('equivalent aliases do not produce a false override warning', () => {
  const result = effectiveEnvironment({ variant: variant.id, appearance: 'dark', 'text-size': 'accessibility3' }, 'Dark', 'accessibility-extra-large');
  assert.match(result.environmentNotes, /explicitly declared/);
  assert.doesNotMatch(result.environmentNotes, /settings differ/);
});

test('preserves legacy system capture behavior when no variant or override is declared', () => {
  assert.deepEqual(effectiveEnvironment({}, 'dark', 'ExtraLarge'), { appearance: 'dark', textSize: 'ExtraLarge' });
  assert.doesNotThrow(() => validateVariantCapture(entry, { state: 'Native system surface', label: 'Custom legacy label' }));
});

test('Duo evidence must come from a Duo and include the native display mask for publication', () => {
  const forDuo = { captureVariants: [{ ...variant, devices: ['duo'] }] };
  assert.throws(() => validateVariantCapture(forDuo, capture), /device/);
  const duo = { ...capture, device: 'iPhone Duo' };
  assert.doesNotThrow(() => validateVariantCapture(forDuo, duo));
  assert.equal(publishableCapture(duo), false);
  assert.equal(publishableCapture({ ...duo, displayMask: 'simulator-black' }), true);
  assert.equal(publishableCapture({ ...duo, displayMask: 'simulator-alpha' }), true);
  assert.equal(publishableCapture(capture), true);
});
