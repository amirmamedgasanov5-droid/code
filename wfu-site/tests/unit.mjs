import assert from 'node:assert/strict';
import {PATTERNS, encode, svg, genCode, CODE_RE} from '../src/code128.js';
import * as B from '../src/bracket.js';
import fs from 'node:fs';

// Code128 pattern sanity
assert.equal(PATTERNS.length, 107);
PATTERNS.forEach((p,i)=>{ const s=[...p].reduce((a,b)=>a+ +b,0); assert.equal(s, i===106?13:11, 'pattern '+i+' sum'); });
assert.equal(new Set(PATTERNS).size, 107, 'unique patterns');
// known value: "A" in B => start104, 'A'=33, checksum=(104+33)%103=34
const w=encode('A'); assert.equal(w.length, 6*3+7);
for (let i=0;i<50;i++){ const c=genCode(); assert.match(c, CODE_RE); }
fs.writeFileSync('/tmp/bc_test.svg', svg('WFUK7M2Q9XA4B',{module:3,height:80}));

// bracket
for (const n of [2,3,4,5,6,7,8,9,13,16,23]) {
  const f=Array.from({length:n},(_,i)=>({id:'f'+(i+1),name:'F'+(i+1)}));
  const {matches,size,rounds}=B.buildBracket(f);
  assert.equal(size, B.nextPow2(n)); assert.equal(rounds, Math.log2(size));
  assert.equal(Object.keys(matches).length, size-1);
  // no round-1 match with two nulls
  for (let i=0;i<size/2;i++){ const m=matches[B.matchId(1,i)]; assert.ok(m.a||m.b); }
  // play it out: always side 'a' if ready
  let guard=0;
  while(!B.champion(matches) && guard++<500){
    const ready=Object.values(matches).filter(m=>m.status==='ready').sort((x,y)=>x.order-y.order);
    assert.ok(ready.length>0,'stuck n='+n);
    B.applyResult(matches, ready[0].id, guard%2?'a':'b', 'KO');
  }
  const champ=B.champion(matches); assert.ok(champ, 'champ n='+n);
  // top seed gets bye when n not pow2
  if (n!==size) assert.equal(matches.r1_0.method,'BYE');
}
// undo
{
  const f=Array.from({length:4},(_,i)=>({id:'f'+(i+1),name:'F'+(i+1)}));
  const {matches}=B.buildBracket(f);
  B.applyResult(matches,'r1_0','a','KO');
  assert.equal(matches.r2_0.a.id, 'f1');
  B.applyResult(matches,'r1_1','b','TKO');
  assert.equal(matches.r2_0.status,'ready');
  B.applyResult(matches,'r2_0','a','DEC');
  assert.throws(()=>B.clearResult(matches,'r1_0'));
  B.clearResult(matches,'r2_0'); B.clearResult(matches,'r1_0');
  assert.equal(matches.r2_0.a, null); assert.equal(matches.r2_0.status,'pending');
  // re-decide earlier fight after downstream result: edits propagate
  B.applyResult(matches,'r1_0','b','SUB'); B.applyResult(matches,'r2_0','a','KO');
  B.applyResult(matches,'r1_0','a','KO'); // overwrite winner
  assert.equal(matches.r2_0.winner,null); assert.equal(matches.r2_0.a.id,'f1');
}
assert.deepEqual(B.seedOrder(8),[1,8,4,5,2,7,3,6]);
assert.equal(B.roundLabel(3,3),'Финал'); assert.equal(B.roundLabel(1,3),'Четвертьфинал');
console.log('unit OK');
