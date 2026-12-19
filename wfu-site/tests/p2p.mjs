import assert from 'node:assert/strict';
import { mkUser, clearAll, launch, newPage, loginUI, sleep } from './lib.mjs';
await clearAll();
const owner = await mkUser('amirmamedgasanov5@gmail.com'); const opU = await mkUser('op@test.dev');
const b = await launch();
const seed = await newPage(b, 'index.html'); await sleep(600);
await seed.evaluate(async ({ e, p }) => { const w = window.__wfu; await w.signInWithEmailAndPassword(w.auth, e, p);
  await w.setDoc(w.doc(w.db, 'events', 'ev1'), { title: 'Live Test', status: 'live', date: Date.now(), tiers: [] });
  await w.setDoc(w.doc(w.db, 'staff', 'op@test.dev'), { role: 'operator' }); }, { e: owner.email, p: 'Passw0rd!' });

console.log('▶ operator goes live');
const op = await newPage(b, 'operator.html#stream'); await loginUI(op, opU.email);
await op.waitForSelector('#go'); await op.selectOption('#ev', 'ev1'); await op.click('#go');
await op.waitForSelector('#stop', { timeout: 15000 });
await sleep(1000);
console.log('  preview playing:', await op.evaluate(() => { const v = document.querySelector('#pv'); return v.videoWidth + 'x' + v.videoHeight; }));

const N = 8; const viewers = [];
for (let i = 0; i < N; i++) {
  const v = await newPage(b, 'index.html#/live/ev1'); viewers.push(v);
  await sleep(i < 5 ? 900 : 2500);
}
const info = async (v) => v.evaluate(() => { const el = document.querySelector('#v'); return { w: el?.videoWidth || 0, t: el?.currentTime || 0, info: document.querySelector('#pinfo')?.textContent || '' }; });
const waitAll = async (list, ms = 40000) => { const t0 = Date.now(); for (;;) { const r = await Promise.all(list.map(info)); if (r.every((x) => x.w > 0)) return r; if (Date.now() - t0 > ms) return r; await sleep(1000); } };
let r = await waitAll(viewers);
console.log('▶ viewers:', r.map((x) => `${x.w}px ${x.info}`));
assert.ok(r.every((x) => x.w > 0), 'all viewers got video');
const levels = r.map((x) => +(x.info.match(/уровень (\d)/) || [])[1]);
console.log('  levels', levels); assert.ok(levels.some((l) => l >= 2), 'relay path used (depth ≥ 2)');
// frames actually advance
await sleep(1500); const r2 = await Promise.all(viewers.map(info));
assert.ok(r2.every((x, i) => x.t > r[i].t), 'video time advances'); console.log('  all videos advancing');
const stat = await op.locator('#stat').innerText(); console.log('  operator stat:', stat.replace(/\n+/g, ' | '));

console.log('▶ kill a relay with children → they must recover');
const relays = []; for (let i = 0; i < N; i++) { const t = (await info(viewers[i])).info; const m = t.match(/раздаю (\d)/); if (m) relays.push([i, +m[1]]); }
console.log('  relays', relays);
if (relays.length) {
  const [ki] = relays[0]; await viewers[ki].context().close();
  const rest = viewers.filter((_, i) => i !== ki);
  await sleep(3000);
  const rr = await waitAll(rest, 45000);
  console.log('  after kill:', rr.map((x) => x.w + 'px'));
  // check videos are still advancing (not frozen) after recovery
  const a = await Promise.all(rest.map(info)); await sleep(2000); const c = await Promise.all(rest.map(info));
  const frozen = c.filter((x, i) => !(x.t > a[i].t)).length; console.log('  frozen after recovery:', frozen); assert.equal(frozen, 0, 'recovered streams advance');
}

console.log('▶ operator stops → viewers see end');
await op.click('#stop'); await op.waitForSelector('.modal [data-y]'); await op.click('.modal [data-y]');
await sleep(2500);
const ended = await Promise.all(viewers.filter((v) => !v.isClosed()).map((v) => v.locator('#st').innerText().catch(() => '')));
console.log('  viewer status:', [...new Set(ended)]);
assert.ok(ended.every((t) => /не идёт/i.test(t)), 'viewers notified');
console.log('errors', op.errs, viewers.map((v) => v.errs).flat().slice(0, 5));
await b.close(); console.log('P2P OK');
