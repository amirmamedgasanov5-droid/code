import { serverNow } from './fb.js';
import { tsToMs, esc, fmtClock } from './util.js';

/** Seconds elapsed in the current round according to shared scoreboard state. */
export function elapsed(st) {
  if (!st) return 0;
  const base = st.timerBase || 0;
  if (!st.timerRunning) return base;
  const start = tsToMs(st.timerStart) || serverNow();
  return base + Math.max(0, (serverNow() - start) / 1000);
}
export function remaining(st) {
  const d = st?.timerDuration || 300;
  return Math.max(0, d - elapsed(st));
}

export function scoreHTML(st) {
  if (!st || !st.aName || st.status === 'idle') return '';
  const rem = remaining(st);
  const msg = st.message ? esc(st.message) : '';
  return `<div class="score">
    <div class="f a">${esc(st.aName)}</div>
    <div class="mid"><div class="t">${fmtClock(rem)}</div><small>${esc(st.roundLabel || '')}${st.round ? ' · Раунд ' + st.round : ''}${msg ? ' · ' + msg : ''}</small></div>
    <div class="f b">${esc(st.bName)}</div>
  </div>`;
}
