import { test } from 'node:test';
import assert from 'node:assert/strict';
import { selectRecordings, selectMedia } from '../website/src/lib/capture-selection.ts';

const recording = (file, overrides={}) => ({
 file,variant:'fade',os:'27.0',device:'iPhone',appearance:'light',textSize:'Large',locale:'en_US',recordedAt:'2026-10-24T00:00:00Z',sourceSHA256:'current',...overrides,
});
const still = (file, overrides={}) => ({
 file,os:'27.0',device:'iPhone',appearance:'light',textSize:'large',locale:'en_US',capturedAt:'2026-10-24T00:00:00Z',state:'default',sourceSHA256:'old',...overrides,
});
test('recordings keep the newest per variant, exact OS, device, and environment', () => {
 const all=[recording('older'),recording('newer',{recordedAt:'2026-10-25T00:00:00Z',textSize:'large'}),recording('older-os',{os:'26.5'}),recording('ipad',{device:'iPad'}),recording('dark',{appearance:'dark'}),recording('larger',{textSize:'accessibility3'}),recording('other-locale',{locale:'ar'}),recording('slide',{variant:'slide'})];
 const result=selectRecordings(all,['fade','slide'],'current');
 assert.equal(result.featured.length,7);
 assert.deepEqual(result.archived.map(item=>item.file),['older']);
 assert.equal(result.featured.at(-1).variant,'slide');
});
test('recording curation prefers current source but retains stale fallback environments', () => {
 const all=[recording('current'),recording('newer-stale',{sourceSHA256:'old',recordedAt:'2026-10-25T00:00:00Z'}),recording('stale-dark',{appearance:'dark',sourceSHA256:'old'}),recording('removed',{variant:'removed'})];
 const result=selectRecordings(all,['fade'],'current');
 assert.deepEqual(result.featured.map(item=>item.file),['current','stale-dark']);
 assert.deepEqual(result.archived.map(item=>item.file),['newer-stale','removed']);
});
test('current motion replaces only legacy default stills on recording-only pages', () => {
 const captures=[still('default'),still('meaningful-state',{state:'Expanded detail'})];
 const result=selectMedia(captures,[recording('motion')],{featuredOS:[27],recordingOrder:['fade'],recordingOnly:true,currentSourceHash:'current'});
 assert.deepEqual(result.featured.map(item=>item.file),['meaningful-state']);
 assert.deepEqual(result.archived.map(item=>item.file),['default']);
 assert.deepEqual(result.recordings.map(item=>item.file),['motion']);
});
test('stale or missing videos do not remove fallback stills', () => {
 for(const recordings of [[],[recording('old-motion',{sourceSHA256:'old'})]]) {
  const result=selectMedia([still('default')],recordings,{featuredOS:[27],recordingOrder:['fade'],recordingOnly:true,currentSourceHash:'current'});
  assert.deepEqual(result.featured.map(item=>item.file),['default']);
 }
});
test('pages with image comparisons retain stills alongside current videos', () => {
 const result=selectMedia([still('default')],[recording('motion')],{featuredOS:[27],recordingOrder:['fade'],recordingOnly:false,currentSourceHash:'current'});
 assert.deepEqual(result.featured.map(item=>item.file),['default']);
 assert.deepEqual(result.archived,[]);
});
