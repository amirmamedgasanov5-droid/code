import { db, collection, doc, setDoc, updateDoc, deleteDoc, writeBatch, watch, serverTimestamp, audit, auth } from '../fb.js';
import { $, $$, esc, toast, modal, confirmBox, fmtDateTime, tsToMs, toCSV, download, KINDS, KIND_COLOR, debounce } from '../util.js';
import { genCode } from '../code128.js';
import { ticketHTML, downloadTicketPng, STATUS } from '../ticket.js';
import { store, onStore, evById, evTitle, eventOptions, defaultEvent } from './common.js';

/** items: [{holder,email?,kind,tierName?,note?,ref?}] — returns created ticket objects */
export async function issueTickets(eventId, items) {
  const ev = evById(eventId);
  const out = [];
  for (let i = 0; i < items.length; i += 200) {
    const b = writeBatch(db);
    items.slice(i, i + 200).forEach((it) => {
      const code = genCode();
      const t = {
        code, eventId, eventTitle: ev?.title || '', eventDate: ev?.date || 0, tierId: '', tierName: it.tierName || '', price: 0, currency: ev?.currency || '₽',
        uid: '', holder: it.holder, email: it.email || '', kind: it.kind || 'spectator', status: 'valid', note: it.note || '', ref: it.ref || '', issuedBy: auth.currentUser?.email || '', createdAt: serverTimestamp(),
      };
      b.set(doc(db, 'tickets', code), t); out.push(t);
    });
    await b.commit();
  }
  audit('tickets_issue', { eventId, n: items.length });
  return out;
}

export default function tickets(root) {
  let list = [], f = { ev: defaultEvent(), st: '', kind: '', q: '' };
  root.innerHTML = `<header><h1>Билеты</h1><div class="row"><button class="btn ghost" id="csv">Экспорт CSV</button><button class="btn" id="issue">+ Выдать билеты</button></div></header>
    <div class="stats" id="stats"></div>
    <div class="toolbar"><select id="fe"></select><select id="fs"><option value="">Все статусы</option>${Object.entries(STATUS).map(([k, [v]]) => `<option value="${k}">${v}</option>`).join('')}</select>
    <select id="fk"><option value="">Все типы</option>${Object.entries(KINDS).map(([k, v]) => `<option value="${k}">${v}</option>`).join('')}</select><input type="search" id="q" placeholder="Код, имя, email" style="flex:1"></div><div id="list"></div>`;
  const filtered = () => {
    const q = f.q.toLowerCase();
    return list.filter((t) => (!f.ev || t.eventId === f.ev) && (!f.st || t.status === f.st) && (!f.kind || t.kind === f.kind) && (!q || [t.code, t.holder, t.email].join(' ').toLowerCase().includes(q)));
  };
  const draw = () => {
    $('#fe', root).innerHTML = eventOptions(f.ev, { all: true });
    const evl = list.filter((t) => !f.ev || t.eventId === f.ev);
    const c = (s) => evl.filter((t) => t.status === s).length;
    $('#stats', root).innerHTML = `<div class="stat"><b>${evl.length}</b><span>Всего</span></div><div class="stat"><b>${c('valid')}</b><span>Действительны</span></div><div class="stat red"><b>${c('used')}</b><span>Вошли</span></div><div class="stat"><b>${c('pending')}</b><span>Ждут подтверждения</span></div><div class="stat"><b>${c('void')}</b><span>Аннулированы</span></div>`;
    const l = filtered().slice(0, 300);
    $('#list', root).innerHTML = l.length ? `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>Код</th><th>Владелец</th><th>Тип</th><th>Событие</th><th>Статус</th><th>Создан</th><th></th></tr></thead><tbody>
      ${l.map((t) => `<tr><td class="mono"><b>${esc(t.code)}</b></td><td>${esc(t.holder)}<br><span class="mute small">${esc(t.email || '')}</span></td>
      <td><span class="chip" style="background:${KIND_COLOR[t.kind] || '#888'}">${esc(KINDS[t.kind] || t.kind)}</span><br><span class="mute small">${esc(t.tierName || '')}</span></td>
      <td class="small">${esc(evTitle(t.eventId))}</td><td><span class="badge ${STATUS[t.status]?.[1] || ''}">${STATUS[t.status]?.[0] || t.status}</span>${t.usedAt ? `<br><span class="mute small">${fmtDateTime(tsToMs(t.usedAt))}</span>` : ''}</td>
      <td class="small">${fmtDateTime(tsToMs(t.createdAt))}</td>
      <td><div class="acts"><button class="btn sm ghost" data-v="${t.code}">Показать</button>
        ${t.status === 'pending' ? `<button class="btn sm green" data-s="valid" data-c="${t.code}">Подтвердить</button>` : ''}
        ${t.status === 'valid' ? `<button class="btn sm dark" data-s="void" data-c="${t.code}">Аннулировать</button>` : ''}
        ${t.status === 'used' ? `<button class="btn sm dark" data-s="valid" data-c="${t.code}">Вернуть в действие</button>` : ''}
        ${t.status === 'void' ? `<button class="btn sm dark" data-s="valid" data-c="${t.code}">Восстановить</button>` : ''}
        <button class="btn sm danger" data-d="${t.code}">×</button></div></td></tr>`).join('')}</tbody></table></div>${filtered().length > 300 ? '<p class="mute small">Показано 300 первых — уточните фильтр</p>' : ''}` : '<div class="empty">Билетов нет</div>';
    $$('[data-v]', root).forEach((b) => (b.onclick = () => show(list.find((t) => t.code === b.dataset.v))));
    $$('[data-s]', root).forEach((b) => (b.onclick = () => {
      const patch = { status: b.dataset.s }; if (b.dataset.s === 'valid') { patch.usedAt = null; patch.usedBy = null; }
      updateDoc(doc(db, 'tickets', b.dataset.c), patch).then(() => { toast('Готово'); audit('ticket_' + b.dataset.s, { code: b.dataset.c }); }).catch((e) => toast(e.message, 'err'));
    }));
    $$('[data-d]', root).forEach((b) => (b.onclick = async () => { if (await confirmBox('Удалить билет безвозвратно?', 'Удалить')) deleteDoc(doc(db, 'tickets', b.dataset.d)).then(() => audit('ticket_delete', { code: b.dataset.d })); }));
  };
  $('#fe', root).onchange = (e) => { f.ev = e.target.value; draw(); };
  $('#fs', root).onchange = (e) => { f.st = e.target.value; draw(); };
  $('#fk', root).onchange = (e) => { f.kind = e.target.value; draw(); };
  $('#q', root).oninput = debounce((e) => { f.q = e.target.value; draw(); }, 200);
  $('#csv', root).onclick = () => download('tickets.csv', toCSV([['Код', 'Владелец', 'Email', 'Тип', 'Категория', 'Событие', 'Статус', 'Вход'], ...filtered().map((t) => [t.code, t.holder, t.email, KINDS[t.kind], t.tierName, evTitle(t.eventId), t.status, t.usedAt ? fmtDateTime(tsToMs(t.usedAt)) : ''])]), 'text/csv');
  $('#issue', root).onclick = () => issueForm(f.ev);
  const off = watch(collection(db, 'tickets'), (l) => { list = l.sort((a, b) => tsToMs(b.createdAt) - tsToMs(a.createdAt)); draw(); });
  const off2 = onStore(() => { if (!f.ev) f.ev = defaultEvent(); draw(); });
  return () => { off(); off2(); };
}

function show(t) {
  const m = modal(`<div style="margin:-10px"><div class="tickets" style="grid-template-columns:1fr">${ticketHTML(t, evById(t.eventId))}</div></div>
    <div class="row end" style="margin-top:14px"><button class="btn ghost" id="png">Скачать PNG</button><button class="btn" id="pr">Печать</button></div>`, { wide: true });
  $('#png', m).onclick = () => downloadTicketPng(t, evById(t.eventId));
  $('#pr', m).onclick = () => print();
}

function issueForm(eventId) {
  const m = modal(`<h2>Выдать билеты</h2><form id="f">
    <label class="field"><span>Событие</span><select name="ev" required>${eventOptions(eventId)}</select></label>
    <label class="field"><span>Тип</span><select name="kind">${Object.entries(KINDS).map(([k, v]) => `<option value="${k}">${v}</option>`).join('')}</select></label>
    <label class="field"><span>Список (по одному в строке: Имя; email; примечание)</span><textarea name="list" required placeholder="Иван Петров; ivan@mail.com; ряд A\nМария Смирнова"></textarea></label>
    <label class="field"><span>Категория (необязательно)</span><input type="text" name="tier" maxlength="60"></label>
    <div class="err" id="e"></div><div class="row end"><button class="btn" type="submit">Выдать</button></div></form>`);
  $('#f', m).onsubmit = async (e) => {
    e.preventDefault(); const f = e.target;
    const items = f.list.value.split('\n').map((l) => l.trim()).filter(Boolean).map((l) => { const [holder, email, note] = l.split(/[;\t]/).map((x) => x.trim()); return { holder, email: email || '', note: note || '', kind: f.kind.value, tierName: f.tier.value.trim() }; });
    if (!items.length || items.length > 500) return ($('#e', m).textContent = 'От 1 до 500 строк');
    try {
      const out = await issueTickets(f.ev.value, items); m.close(); toast(`Выдано: ${out.length}`);
      if (out.length <= 20) show(out[0]);
    } catch (er) { $('#e', m).textContent = er.message; }
  };
}
