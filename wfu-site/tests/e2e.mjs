import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { mkUser, clearAll, launch, newPage, loginUI, sleep } from './lib.mjs';
const step = (s) => console.log('▶', s);
const must = async (p, what) => { try { return await p; } catch (e) { throw new Error(what + ': ' + e.message); } };

await clearAll();
const owner = await mkUser('amirmamedgasanov5@gmail.com', 'Passw0rd!', 'Owner');
const opU = await mkUser('operator@test.dev'); const chU = await mkUser('checker@test.dev'); const fan = await mkUser('fan@test.dev', 'Passw0rd!', 'Иван Фанов');
const nobody = await mkUser('nobody@test.dev'); const unver = await mkUser('unverified@amirmamedgasanov5.test', 'Passw0rd!', 'U', false);
const b = await launch();

/* ---------- admin: event, tournament, fighters, bracket, staff ---------- */
step('admin login + create event');
const adm = await newPage(b, 'admin.html'); await loginUI(adm, owner.email);
await adm.click('[data-n=events]'); await adm.click('#new');
await adm.fill('.modal [name=title]', 'WFU Championship 1');
await adm.fill('.modal [name=venue]', 'Arena'); await adm.fill('.modal [name=city]', 'Baku');
await adm.selectOption('.modal [name=status]', 'published');
await adm.fill('.modal #tiers [data-k=name]', 'Стандарт'); await adm.fill('.modal #tiers [data-k=price]', '500');
await adm.click('.modal button[type=submit]'); await adm.waitForSelector('.modal', { state: 'detached' });
await adm.waitForSelector('#list tbody tr');
assert.equal(await adm.locator('#list tbody tr').count(), 1);

step('create tournament + 5 fighters + draw');
await adm.click('[data-n=tournaments]'); await adm.click('#new');
await adm.fill('.modal [name=name]', 'Лёгкий вес'); await adm.fill('.modal [name=weightClass]', 'до 70 кг');
await adm.click('.modal button[type=submit]');
await adm.waitForSelector('#addf');
for (const n of ['Ali', 'Bob', 'Carl', 'Dmitry', 'Egor']) { await adm.click('#addf'); await adm.fill('.modal [name=name]', n); await adm.fill('.modal [name=country]', 'XX'); await adm.click('.modal button[type=submit]'); await adm.waitForSelector('.modal', { state: 'detached' }); }
await adm.waitForFunction(() => document.querySelectorAll('.item .grow b').length >= 5);
await adm.click('#draw'); await adm.click('.modal #ord'); await adm.waitForSelector('.b-match');
assert.equal(await adm.locator('.b-match').count(), 7);
const byes = await adm.locator('.b-info', { hasText: 'без боя' }).count(); assert.equal(byes, 3, 'byes');

step('staff add operator + checker');
await adm.click('[data-n=staff]');
await adm.fill('#f [name=email]', opU.email); await adm.selectOption('#f [name=role]', 'operator'); await adm.click('#f button[type=submit]');
await adm.waitForFunction(() => document.querySelectorAll('#list tbody tr').length >= 2); await sleep(300);
await adm.fill('#f [name=email]', chU.email); await adm.selectOption('#f [name=role]', 'checker'); await adm.click('#f button[type=submit]');
await adm.waitForFunction(() => document.querySelectorAll('#list tbody tr').length >= 3);

/* ---------- public: fan buys a ticket, apply as fighter -------------- */
step('fan buys ticket');
const fp = await newPage(b, 'index.html'); await loginUI(fp, fan.email);
await fp.waitForSelector('.ev-card'); await fp.click('.ev-card');
await fp.waitForSelector('[data-buy]'); await fp.click('[data-buy]');
await fp.waitForSelector('.modal #bf'); await fp.selectOption('.modal [name=q]', '2');
const ns = fp.locator('.modal [name=n]'); await ns.nth(0).fill('Иван Фанов'); await ns.nth(1).fill('Пётр Друг');
await fp.click('.modal button[type=submit]');
await fp.waitForSelector('.ticket svg');
assert.equal(await fp.locator('.ticket').count(), 2);
const code = (await fp.locator('.t-code code').first().innerText()).trim(); console.log('ticket', code);
await fp.locator('.t-code .bc svg').first().screenshot({ path: '/tmp/bc_live.png' });

step('second tournament (registration open)');
await adm.click('[data-n=tournaments]'); await adm.click('#new');
await adm.fill('.modal [name=name]', 'Тяжёлый вес'); await adm.click('.modal button[type=submit]'); await adm.waitForSelector('#addf');
step('fighter application');
await fp.goto('http://localhost:5173/index.html?emu=1#/events'); await fp.waitForSelector('.ev-card'); await fp.click('.ev-card');
await fp.waitForSelector('[data-apply]'); await fp.click('[data-apply]');
await fp.waitForSelector('#af'); await fp.fill('#af [name=country]', 'AZ'); await fp.fill('#af [name=weight]', '69.5'); await fp.fill('#af [name=phone]', '+994'); await fp.click('#af button[type=submit]');
await fp.waitForSelector('text=На рассмотрении');
step('admin approves application');
await adm.click('[data-n=apps]'); await adm.waitForSelector('[data-ok]'); await adm.click('[data-ok]');
await adm.waitForSelector('text=Принята', { timeout: 8000 }).catch(() => {});

/* ---------- checker ---------------------------------------------------- */
step('checker scans');
const ch = await newPage(b, 'check.html'); await loginUI(ch, chU.email); await ch.waitForSelector('#code');
await ch.fill('#code', code); await ch.press('#code', 'Enter');
await ch.waitForSelector('.result.ok'); assert.match(await ch.locator('#res').innerText(), /Проход разрешён/i);
assert.match(await ch.locator('#res').innerText(), /Иван Фанов|Пётр Друг/i);
await sleep(2700); await ch.fill('#code', code); await ch.press('#code', 'Enter');
await ch.waitForSelector('.result.bad'); assert.match(await ch.locator('#res').innerText(), /Уже использован/i);
await ch.fill('#code', 'WFUABCDEFGHJ'); await sleep(2700); await ch.press('#code', 'Enter');
await ch.waitForFunction(() => /Не найден/i.test(document.querySelector('#res').innerText));
await ch.screenshot({ path: '/tmp/shot-check.png' });
// checker has no admin access
const chAdm = await newPage(b, 'admin.html'); await loginUI(chAdm, chU.email); await chAdm.waitForSelector('.gate');
assert.match(await chAdm.locator('.gate').innerText(), /не имеет доступа/i);

/* ---------- operator: put match on air, timer, result ------------------ */
step('operator board');
const op = await newPage(b, 'operator.html'); await loginUI(op, opU.email);
await op.waitForSelector('[data-air]'); await op.locator('[data-air]').first().click();
await op.waitForSelector('#go'); await op.click('#go'); await sleep(1500);
const clock = await op.locator('.clock').innerText(); assert.notEqual(clock, '5:00', 'timer runs');
await op.click('#go');
await op.click('[data-w=a]');
await op.waitForFunction(() => /Табло пусто/i.test(document.querySelector('#ctl').innerText), null, { timeout: 8000 });
await op.screenshot({ path: '/tmp/shot-operator.png' });
const dbState = await op.evaluate(async () => { const w = window.__wfu; const ts = await w.getDocs(w.collection(w.db, 'tournaments')); const t = ts.docs.find((d) => d.data().name === 'Лёгкий вес'); const ms = await w.getDocs(w.collection(w.db, 'tournaments', t.id, 'matches')); return { status: t.data().status, done: ms.docs.map((d) => d.data()).filter((m) => m.winner && m.method !== 'BYE').length, r2: ms.docs.map((d) => d.data()).filter((m) => m.round === 2).map((m) => [m.a?.name, m.b?.name]) }; });
console.log('db state after operator result', JSON.stringify(dbState));
assert.equal(dbState.status, 'live'); assert.equal(dbState.done, 1);
// public viewer sees result in bracket
await fp.goto('http://localhost:5173/index.html?emu=1#/events'); await fp.click('.ev-card'); await fp.waitForSelector('a:has-text("Сетка")'); await fp.click('a:has-text("Сетка")');
await fp.waitForSelector('.b-slot.win'); await fp.screenshot({ path: '/tmp/shot-bracket.png', fullPage: true });
await adm.click('[data-n=tickets]'); await adm.waitForSelector('text=Вошли'); await adm.screenshot({ path: '/tmp/shot-tickets.png' });

console.log('errors:', { adm: adm.errs, fp: fp.errs, ch: ch.errs, op: op.errs });
await b.close();
console.log('E2E OK');
