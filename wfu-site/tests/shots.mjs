import { launch, newPage, loginUI, sleep, BASE } from './lib.mjs';
const b = await launch();
const emails = { fan: 'fan@test.dev', op: 'operator@test.dev', owner: 'amirmamedgasanov5@gmail.com' };

// ids
const probe = await newPage(b, 'index.html'); await sleep(600);
const ids = await probe.evaluate(async () => { const w = window.__wfu; await w.signInWithEmailAndPassword(w.auth, 'amirmamedgasanov5@gmail.com', 'Passw0rd!'); const e = await w.getDocs(w.collection(w.db, 'events')); return e.docs[0].id; }).catch(() => null);
console.log('event', ids);

// operator: go live + put match on air
const op = await newPage(b, 'operator.html#stream'); await loginUI(op, emails.op);
await op.waitForSelector('#go'); await op.click('#go'); await op.waitForSelector('#stop'); await sleep(800);
await op.screenshot({ path: '/tmp/s-op-stream.png' });
await op.click('[data-n=board]'); await op.waitForSelector('[data-air]'); await op.locator('[data-air]').first().click(); await op.waitForSelector('#go'); await op.click('#go'); await sleep(1200);

// desktop viewer
const v = await newPage(b, 'index.html#/live/' + ids); await sleep(5000);
await v.screenshot({ path: '/tmp/s-live.png' });

// fan: mobile
const ctx = await b.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, isMobile: true, hasTouch: true });
const m = await ctx.newPage(); await m.goto(BASE + 'index.html?emu=1'); await sleep(1200);
await m.screenshot({ path: '/tmp/s-m-home.png' });
await m.goto(BASE + 'index.html?emu=1#/event/' + ids); await sleep(1200); await m.screenshot({ path: '/tmp/s-m-event.png', fullPage: true });
await loginUI(m, emails.fan).catch(async () => { await m.click('#login-btn'); });
await m.goto(BASE + 'index.html?emu=1#/my'); await sleep(1500); await m.screenshot({ path: '/tmp/s-m-tickets.png', fullPage: true });
await m.goto(BASE + 'index.html?emu=1#/live/' + ids); await sleep(5000); await m.screenshot({ path: '/tmp/s-m-live.png' });

// desktop public pages
const d = await newPage(b, 'index.html#/event/' + ids); await sleep(1500); await d.screenshot({ path: '/tmp/s-event.png', fullPage: true });
await loginUI(d, emails.fan); await d.goto(BASE + 'index.html?emu=1#/my'); await sleep(1500); await d.screenshot({ path: '/tmp/s-tickets.png' });

// admin
const a = await newPage(b, 'admin.html#tournaments'); await loginUI(a, emails.owner); await sleep(1200);
await a.locator('a.card').first().click(); await sleep(1500); await a.screenshot({ path: '/tmp/s-admin-tour.png', fullPage: true });
await a.click('[data-n=events]'); await sleep(800); await a.click('[data-edit]'); await sleep(500); await a.screenshot({ path: '/tmp/s-admin-event.png' });
console.log('errs', op.errs, v.errs, a.errs, m.errs ?? '');
await b.close();
