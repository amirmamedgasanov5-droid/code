import { createRequire } from 'node:module'; const { chromium } = createRequire('/opt/node22/lib/node_modules/')('playwright');
export const BASE = 'http://localhost:5173/';
const AUTH = 'http://127.0.0.1:9099/identitytoolkit.googleapis.com/v1/';
export async function mkUser(email, password = 'Passw0rd!', name = email.split('@')[0], verified = true) {
  const r = await fetch(AUTH + 'accounts:signUp?key=x', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ email, password, displayName: name, returnSecureToken: true }) });
  const j = await r.json(); if (!j.localId) throw new Error('signUp ' + JSON.stringify(j));
  if (verified) {
    const u = await fetch(AUTH + 'accounts:update?key=x', { method: 'POST', headers: { 'content-type': 'application/json', Authorization: 'Bearer owner' }, body: JSON.stringify({ localId: j.localId, emailVerified: true }) });
    const uj = await u.json(); if (uj.error) throw new Error('verify ' + JSON.stringify(uj));
  }
  return { email, password, uid: j.localId };
}
export async function clearAll() {
  await fetch('http://127.0.0.1:9099/emulator/v1/projects/demo-wfu/accounts', { method: 'DELETE' });
  await fetch('http://127.0.0.1:8080/emulator/v1/projects/demo-wfu/databases/(default)/documents', { method: 'DELETE' });
}
export async function launch(extra = []) {
  return chromium.launch({ args: ['--use-fake-device-for-media-stream', '--use-fake-ui-for-media-stream', '--autoplay-policy=no-user-gesture-required', ...extra] });
}
export async function newPage(browser, path, { logs } = {}) {
  const ctx = await browser.newContext({ viewport: { width: 1360, height: 900 } });
  await ctx.grantPermissions(['camera', 'microphone']).catch(() => {});
  const page = await ctx.newPage();
  const errs = [];
  page.on('pageerror', (e) => errs.push('pageerror: ' + e.message));
  page.on('console', (m) => { if (m.type() === 'error' && !/favicon|Failed to load resource.*(404|403)/.test(m.text())) errs.push('console: ' + m.text()); if (logs) console.log('[' + path + ']', m.text()); });
  page.errs = errs;
  const [pp, hh] = path.split('#'); await page.goto(BASE + pp + (pp.includes('?') ? '&' : '?') + 'emu=1' + (hh ? '#' + hh : ''));
  return page;
}
export async function loginUI(page, email, password = 'Passw0rd!') {
  await page.waitForSelector('#li, #login-btn', { timeout: 10000 });
  await page.click('#li, #login-btn');
  await page.fill('.modal [name=email]', email);
  await page.fill('.modal [name=pass]', password);
  await page.click('.modal button[type=submit]');
  await page.waitForSelector('.modal', { state: 'detached', timeout: 10000 });
}
export const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
