import { svg as barcodeSvg, draw as drawBars, encode, totalModules } from './code128.js';
import { esc, fmtDateTime, KINDS, KIND_COLOR } from './util.js';

export const STATUS = {
  pending: ['Ожидает подтверждения', 'warn'],
  valid: ['Действителен', 'ok'],
  used: ['Использован', 'bad'],
  void: ['Аннулирован', 'bad'],
};

export function ticketHTML(t, ev) {
  const [stLabel, stCls] = STATUS[t.status] || [t.status, ''];
  const color = KIND_COLOR[t.kind] || '#888';
  const active = t.status === 'valid';
  return `<article class="ticket ${t.status}" style="--kc:${color}">
    <div class="t-main">
      <div class="t-top"><span class="logo sm" role="img" aria-label="WFU"></span><span class="chip" style="background:${color}">${esc(KINDS[t.kind] || t.kind)}</span></div>
      <h3>${esc(ev?.title || t.eventTitle || 'Событие')}</h3>
      <p class="mute">${esc(fmtDateTime(ev?.date || t.eventDate))}${ev?.venue ? ' · ' + esc(ev.venue) : ''}</p>
      <div class="t-holder"><small>Владелец</small><b>${esc(t.holder)}</b></div>
      ${t.tierName ? `<div class="t-holder"><small>Категория</small><b>${esc(t.tierName)}</b></div>` : ''}
      ${t.note ? `<div class="t-holder"><small>Примечание</small><b>${esc(t.note)}</b></div>` : ''}
      <span class="badge ${stCls}">${esc(stLabel)}</span>
    </div>
    <div class="t-code">
      ${active ? `<div class="bc">${barcodeSvg(t.code, { module: 2, height: 80 })}</div>` : `<div class="bc off">${active ? '' : esc(stLabel)}</div>`}
      <code>${esc(t.code)}</code>
    </div>
  </article>`;
}

export async function ticketPng(t, ev) {
  const W = 1200, H = 520, c = document.createElement('canvas'); c.width = W; c.height = H;
  const x = c.getContext('2d');
  x.fillStyle = '#0b0b0d'; x.fillRect(0, 0, W, H);
  const color = KIND_COLOR[t.kind] || '#888';
  x.fillStyle = color; x.fillRect(0, 0, 14, H);
  // logo
  try {
    const img = await new Promise((res, rej) => { const i = new Image(); i.onload = () => res(i); i.onerror = rej; i.src = 'img/logo.png'; });
    x.drawImage(img, 60, 50, 170, 170 * img.height / img.width);
  } catch (e) {}
  x.fillStyle = color; x.font = '700 24px system-ui,Arial'; x.textAlign = 'right';
  x.fillText((KINDS[t.kind] || t.kind).toUpperCase(), 780, 80);
  x.textAlign = 'left'; x.fillStyle = '#f4f4f4';
  x.font = '800 44px system-ui,Arial'; wrap(x, ev?.title || t.eventTitle || '', 60, 170, 720, 50, 2);
  x.fillStyle = '#9a9aa3'; x.font = '24px system-ui,Arial';
  x.fillText(fmtDateTime(ev?.date || t.eventDate) + (ev?.venue ? ' · ' + ev.venue : ''), 60, 290);
  x.fillStyle = '#f4f4f4'; x.font = '700 34px system-ui,Arial'; x.fillText(t.holder || '', 60, 380);
  x.fillStyle = '#9a9aa3'; x.font = '22px system-ui,Arial'; x.fillText(t.tierName || '', 60, 420);
  // barcode panel
  x.fillStyle = '#fff'; x.fillRect(820, 60, 330, 400);
  const mod = Math.floor(290 / (totalModules(encode(t.code)) + 20));
  const bw = (totalModules(encode(t.code)) + 20) * mod;
  x.save(); x.translate(820 + (330 - bw) / 2, 0);
  drawBars(x, t.code, 10 * mod, 110, mod, 220);
  x.restore();
  x.fillStyle = '#000'; x.font = '700 26px ui-monospace,Menlo,monospace'; x.textAlign = 'center';
  x.fillText(t.code, 985, 395);
  return new Promise((res) => c.toBlob(res, 'image/png'));
}

function wrap(x, text, px, py, maxW, lh, maxLines) {
  const words = String(text).split(' '); let line = '', y = py, n = 0;
  for (const w of words) {
    const test = line ? line + ' ' + w : w;
    if (x.measureText(test).width > maxW && line) { x.fillText(line, px, y); line = w; y += lh; if (++n >= maxLines) return; }
    else line = test;
  }
  if (line) x.fillText(line, px, y);
}

export async function downloadTicketPng(t, ev) {
  const blob = await ticketPng(t, ev);
  const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = `WFU-${t.code}.png`;
  document.body.append(a); a.click(); setTimeout(() => { URL.revokeObjectURL(a.href); a.remove(); }, 500);
}
