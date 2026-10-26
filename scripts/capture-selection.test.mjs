import { test } from 'node:test';
import assert from 'node:assert/strict';
import { selectCaptures } from '../website/src/lib/capture-selection.ts';
const capture = (file, os, overrides = {}) => ({file, os, device:'iPhone', capturedAt:'2026-10-24T00:00:00Z', appearance:'light', textSize:'large', locale:'en_US', ...overrides});
test('curation retains excluded evidence and does not change unrelated pages', () => {
 const all = [capture('18','18.5'),capture('26','26.5'),capture('27','27.0')];
 assert.deepEqual(selectCaptures(all).featured, all);
 assert.deepEqual(selectCaptures(all,[18,27]).featured.map(c=>c.file),['18','27']);
 assert.deepEqual(selectCaptures(all,[18,27]).archived.map(c=>c.file),['26']);
});
test('new states replace same-device defaults; other devices remain represented', () => {
 const all = [capture('default','27.0'),capture('ipad','27.0',{device:'iPad'}),capture('plain-old','27.0',{variant:'plain'}),capture('plain-new','27.0',{variant:'plain',capturedAt:'2026-10-25T00:00:00Z'}),capture('grouped','27.0',{variant:'grouped'})];
 const result=selectCaptures(all,[27],['grouped','plain']);
 assert.deepEqual(result.featured.map(c=>c.file),['ipad','grouped','plain-new']);
 assert.deepEqual(result.archived.map(c=>c.file),['default','plain-old']);
});
test('appearance, text size, and meaningful versions are not conflated', () => {
 const all = [capture('26auto','26.5',{variant:'auto'}),capture('27auto','27.0',{variant:'auto'}),capture('27dark','27.0',{variant:'auto',appearance:'dark'}),capture('27large','27.0',{variant:'auto',textSize:'accessibility3'})];
 assert.equal(selectCaptures(all,[26,27],['auto']).featured.length,4);
});
test('missing preferred runtime does not erase all available evidence', () => {
 const all=[capture('18','18.5')];
 assert.deepEqual(selectCaptures(all,[27]).featured,all);
});
test('manual state comparisons survive OS curation', () => {
 const all=['active','stale','completed'].map(state=>capture(state,'27.0',{state}));
 assert.equal(selectCaptures(all,[27]).featured.length,3);
});
test('removed variant definitions go to the archive', () => {
 const all=[capture('removed','27.0',{variant:'old'}),capture('current','27.0',{variant:'new'})];
 assert.deepEqual(selectCaptures(all,[27],['new']).featured.map(c=>c.file),['current']);
});

test('explicit iPad curation archives legacy phone captures without discarding evidence', () => {
 const all=[capture('phone-default','27.0'),capture('ipad-default','27.0',{device:'iPad Pro'}),capture('ipad-enabled','27.0',{device:'iPad Pro',variant:'enabled'}),capture('ipad-disabled','27.0',{device:'iPad Pro',variant:'disabled'})];
 const result=selectCaptures(all,[27],['enabled','disabled'],['ipad']);
 assert.deepEqual(result.featured.map(c=>c.file),['ipad-enabled','ipad-disabled']);
 assert.deepEqual(result.archived.map(c=>c.file),['phone-default','ipad-default']);
 assert.equal(result.featured.length+result.archived.length,all.length);
});
test('explicit device selection never falls back to an unrelated phone', () => {
 const phoneOnly=[capture('phone','27.0')];
 assert.deepEqual(selectCaptures(phoneOnly,[27],[],['ipad']),{featured:[],archived:phoneOnly});
 const mixed=[...phoneOnly,capture('older-ipad','18.5',{device:'iPad Pro'})];
 assert.deepEqual(selectCaptures(mixed,[27],[],['ipad']).featured.map(c=>c.file),['older-ipad']);
});

test('removed variants cannot suppress a usable same-device baseline', () => {
 const all=[capture('baseline','27.0'),capture('removed','27.0',{variant:'old'})];
 const result=selectCaptures(all,[27],['new']);
 assert.deepEqual(result.featured.map(c=>c.file),['baseline']);
 assert.deepEqual(result.archived.map(c=>c.file),['removed']);
});
test('runtime fallback considers only applicable variants', () => {
 const all=[capture('baseline','18.5'),capture('removed','27.0',{variant:'old'})];
 assert.deepEqual(selectCaptures(all,[27],['new']).featured.map(c=>c.file),['baseline']);
});
test('current source wins within an equivalent environment even if its capture is older', () => {
 const all=[capture('current','27.0',{variant:'plain',sourceSHA256:'current'}),capture('newer-stale','27.0',{variant:'plain',sourceSHA256:'old',textSize:'Large',capturedAt:'2026-10-25T00:00:00Z'}),capture('dark-fallback','27.0',{variant:'plain',appearance:'dark',sourceSHA256:'old'})];
 const result=selectCaptures(all,[27],['plain'],undefined,'current');
 assert.deepEqual(result.featured.map(c=>c.file),['current','dark-fallback']);
 assert.deepEqual(result.archived.map(c=>c.file),['newer-stale']);
});
