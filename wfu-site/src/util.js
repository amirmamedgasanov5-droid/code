export const $ = (s, r = document) => r.querySelector(s);
export const $$ = (s, r = document) => [...r.querySelectorAll(s)];
export const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

export function toast(msg, type = 'ok') {
  let box = $('#toasts');
  if (!box) { box = document.createElement('div'); box.id = 'toasts'; document.body.append(box); }
  const t = document.createElement('div');
  t.className = 'toast ' + type; t.textContent = msg; box.append(t);
  setTimeout(() => t.classList.add('out'), type === 'err' ? 5000 : 2600);
  setTimeout(() => t.remove(), type === 'err' ? 5400 : 3000);
}

export function modal(html, { wide = false, onClose } = {}) {
  const wrap = document.createElement('div');
  wrap.className = 'modal-wrap';
  wrap.innerHTML = `<div class="modal ${wide ? 'wide' : ''}" role="dialog" aria-modal="true"><button class="x" aria-label="Закрыть">×</button><div class="mbody">${html}</div></div>`;
  document.body.append(wrap);
  document.body.classList.add('noscroll');
  const close = () => { wrap.remove(); if (!$('.modal-wrap')) document.body.classList.remove('noscroll'); onClose && onClose(); };
  wrap.addEventListener('mousedown', (e) => { if (e.target === wrap) close(); });
  $('.x', wrap).onclick = close;
  const esck = (e) => { if (e.key === 'Escape') { close(); removeEventListener('keydown', esck); } };
  addEventListener('keydown', esck);
  wrap.close = close; wrap.body = $('.mbody', wrap);
  return wrap;
}

export function confirmBox(text, okLabel = 'Да') {
  return new Promise((res) => {
    const m = modal(`<p class="lead">${esc(text)}</p><div class="row end"><button class="btn ghost" data-n>Отмена</button><button class="btn danger" data-y>${esc(okLabel)}</button></div>`);
    let done = false; const fin = (v) => { if (!done) { done = true; res(v); m.close(); } };
    $('[data-n]', m).onclick = () => fin(false); $('[data-y]', m).onclick = () => fin(true);
    m.addEventListener('mousedown', (e) => { if (e.target === m) fin(false); });
  });
}

const MONTHS = ['января', 'февраля', 'марта', 'апреля', 'мая', 'июня', 'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'];
const pad = (n) => String(n).padStart(2, '0');
export const tsToMs = (t) => (t && t.toMillis ? t.toMillis() : typeof t === 'number' ? t : 0);
export function fmtDate(ms) { if (!ms) return '—'; const d = new Date(ms); return `${d.getDate()} ${MONTHS[d.getMonth()]} ${d.getFullYear()}`; }
export function fmtTime(ms) { if (!ms) return ''; const d = new Date(ms); return `${pad(d.getHours())}:${pad(d.getMinutes())}`; }
export function fmtDateTime(ms) { return ms ? `${fmtDate(ms)}, ${fmtTime(ms)}` : '—'; }
export function toLocalInput(ms) { if (!ms) return ''; const d = new Date(ms); return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`; }
export const fromLocalInput = (s) => (s ? new Date(s).getTime() : 0);
export const fmtMoney = (n, cur = '₽') => (n > 0 ? `${Number(n).toLocaleString('ru-RU')} ${cur || '₽'}` : 'Бесплатно');
export function fmtClock(sec) { sec = Math.max(0, Math.round(sec)); return `${Math.floor(sec / 60)}:${pad(sec % 60)}`; }

export function download(name, text, mime = 'text/plain') {
  const a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob([text], { type: mime + ';charset=utf-8' }));
  a.download = name; document.body.append(a); a.click(); setTimeout(() => { URL.revokeObjectURL(a.href); a.remove(); }, 500);
}
export function toCSV(rows) {
  return '\ufeff' + rows.map((r) => r.map((c) => { const s = String(c ?? ''); return /[",;\n]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s; }).join(';')).join('\n');
}

export const debounce = (fn, ms = 250) => { let t; return (...a) => { clearTimeout(t); t = setTimeout(() => fn(...a), ms); }; };
export const rid = (n = 10) => { const a = new Uint8Array(n); crypto.getRandomValues(a); return [...a].map((b) => 'abcdefghijkmnpqrstuvwxyz23456789'[b % 32]).join(''); };
export const slug = (s) => String(s).toLowerCase().replace(/[^a-zа-я0-9]+/gi, '-').replace(/^-|-$/g, '').slice(0, 40);

export const KINDS = {
  spectator: 'Зритель', vip: 'VIP', fighter: 'Боец', coach: 'Тренер / секундант', media: 'Пресса', judge: 'Судья', staff: 'Персонал',
};
export const KIND_COLOR = { spectator: '#8a8a93', vip: '#d4a72c', fighter: '#e1251b', coach: '#e1751b', media: '#2c8ad4', judge: '#7c4ddc', staff: '#2cb67d' };

export function unsubAll(list) { list.splice(0).forEach((u) => { try { u(); } catch (e) {} }); }

export function mobileUA() { return /Android|iPhone|iPad|iPod|Mobile/i.test(navigator.userAgent); }
