import { db, doc, setDoc, deleteDoc, updateDoc, serverTimestamp, audit } from '../fb.js';
import { $, $$, esc, toast, modal, confirmBox, fmtDateTime, toLocalInput, fromLocalInput, rid, slug } from '../util.js';
import { store, onStore, newId, EVENT_STATUS } from './common.js';

export default function events(root) {
  root.innerHTML = `<header><h1>События</h1><button class="btn" id="new">+ Новое событие</button></header><div id="list"></div>`;
  const draw = () => {
    $('#list', root).innerHTML = store.events.length ? `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>Событие</th><th>Дата</th><th>Статус</th><th>Билеты</th><th></th></tr></thead><tbody>
      ${store.events.map((e) => `<tr><td><b>${esc(e.title)}</b><br><span class="mute small">${esc(e.venue || '')}${e.city ? ', ' + esc(e.city) : ''}</span></td>
        <td>${fmtDateTime(e.date)}</td>
        <td><select data-st="${e.id}" style="width:auto">${Object.entries(EVENT_STATUS).map(([k, v]) => `<option value="${k}" ${k === e.status ? 'selected' : ''}>${v}</option>`).join('')}</select></td>
        <td class="small">${(e.tiers || []).map((t) => `${esc(t.name)}${t.closed ? ' (закрыт)' : ''}`).join('<br>') || '—'}${e.requireApproval ? '<br><span class="badge warn">с подтверждением</span>' : ''}</td>
        <td><div class="acts"><a class="btn sm ghost" href="index.html#/event/${e.id}" target="_blank">Открыть</a><button class="btn sm dark" data-edit="${e.id}">Изменить</button><button class="btn sm danger" data-del="${e.id}">×</button></div></td></tr>`).join('')}</tbody></table></div>`
      : '<div class="empty">Создайте первое событие</div>';
    $$('[data-st]', root).forEach((s) => (s.onchange = () => updateDoc(doc(db, 'events', s.dataset.st), { status: s.value }).then(() => { toast('Статус обновлён'); audit('event_status', { id: s.dataset.st, status: s.value }); }).catch((e) => toast(e.message, 'err'))));
    $$('[data-edit]', root).forEach((b) => (b.onclick = () => form(store.events.find((e) => e.id === b.dataset.edit))));
    $$('[data-del]', root).forEach((b) => (b.onclick = async () => {
      const e = store.events.find((x) => x.id === b.dataset.del);
      if (await confirmBox(`Удалить событие «${e.title}»? Турниры и билеты останутся в базе.`, 'Удалить')) deleteDoc(doc(db, 'events', e.id)).then(() => { toast('Удалено'); audit('event_delete', { id: e.id }); });
    }));
  };
  $('#new', root).onclick = () => form(null);
  return onStore(draw);
}

function form(e) {
  const isNew = !e;
  e = e || { title: '', date: Date.now() + 14 * 86400000, venue: '', city: '', currency: '₽', status: 'draft', requireApproval: false, salesOpen: true, cover: '', description: '', tiers: [{ id: 'standard', name: 'Стандарт', price: 0, note: '', closed: false }] };
  const m = modal('', { wide: true });
  let tiers = JSON.parse(JSON.stringify(e.tiers || []));
  const tierRows = () => tiers.map((t, i) => `<div class="item" data-i="${i}"><div class="grow two" style="grid-template-columns:2fr 1fr 2fr"><input type="text" data-k="name" placeholder="Название" value="${esc(t.name)}"><input type="number" data-k="price" min="0" step="1" placeholder="Цена" value="${t.price ?? 0}"><input type="text" data-k="note" placeholder="Описание" value="${esc(t.note || '')}"></div>
    <label class="check" style="margin:0"><input type="checkbox" data-k="closed" ${t.closed ? 'checked' : ''}> закрыт</label><button type="button" class="btn sm danger" data-rm="${i}">×</button></div>`).join('');
  const draw = () => {
    m.body.innerHTML = `<h2>${isNew ? 'Новое событие' : 'Событие'}</h2><form id="f">
      <label class="field"><span>Название</span><input type="text" name="title" required maxlength="120" value="${esc(e.title)}"></label>
      <div class="three"><label class="field"><span>Дата и время</span><input type="datetime-local" name="date" required value="${toLocalInput(e.date)}"></label>
        <label class="field"><span>Площадка</span><input type="text" name="venue" value="${esc(e.venue)}"></label><label class="field"><span>Город</span><input type="text" name="city" value="${esc(e.city)}"></label></div>
      <div class="three"><label class="field"><span>Статус</span><select name="status">${Object.entries(EVENT_STATUS).map(([k, v]) => `<option value="${k}" ${k === e.status ? 'selected' : ''}>${v}</option>`).join('')}</select></label>
        <label class="field"><span>Валюта</span><input type="text" name="currency" maxlength="5" value="${esc(e.currency || '₽')}"></label>
        <label class="field"><span>Обложка (URL, необязательно)</span><input type="url" name="cover" value="${esc(e.cover || '')}"></label></div>
      <label class="field"><span>Описание</span><textarea name="description">${esc(e.description || '')}</textarea></label>
      <label class="check"><input type="checkbox" name="salesOpen" ${e.salesOpen !== false ? 'checked' : ''}> Продажа билетов открыта</label>
      <label class="check"><input type="checkbox" name="requireApproval" ${e.requireApproval ? 'checked' : ''}> Билеты выдаются только после подтверждения администратором</label>
      <div class="panel-h"><h3>Категории билетов</h3><button type="button" class="btn sm dark" id="addt">+ Категория</button></div>
      <div class="list" id="tiers">${tierRows()}</div>
      <p class="mute small">Вместимость не ограничивается автоматически: закрывайте категорию галочкой «закрыт», когда места закончились (в «Билетах» видно, сколько выдано).</p>
      <div class="err" id="e"></div><div class="row end"><button type="button" class="btn ghost" id="cancel">Отмена</button><button class="btn" type="submit">Сохранить</button></div></form>`;
    $('#addt', m).onclick = () => { sync(); tiers.push({ id: rid(5), name: '', price: 0, note: '', closed: false }); $('#tiers', m).innerHTML = tierRows(); bindRm(); };
    $('#cancel', m).onclick = () => m.close();
    bindRm();
    $('#f', m).onsubmit = async (ev) => {
      ev.preventDefault(); sync(); const f = ev.target;
      const clean = tiers.filter((t) => t.name.trim()).map((t) => ({ id: t.id || slug(t.name) || rid(5), name: t.name.trim(), price: Math.max(0, +t.price || 0), note: (t.note || '').trim(), closed: !!t.closed }));
      const data = {
        title: f.title.value.trim(), date: fromLocalInput(f.date.value), venue: f.venue.value.trim(), city: f.city.value.trim(), status: f.status.value,
        currency: f.currency.value.trim() || '₽', cover: f.cover.value.trim(), description: f.description.value.trim(),
        salesOpen: f.salesOpen.checked, requireApproval: f.requireApproval.checked, tiers: clean, updatedAt: serverTimestamp(),
      };
      try {
        const id = e.id || newId('events');
        await setDoc(doc(db, 'events', id), isNew ? { ...data, createdAt: serverTimestamp() } : data, { merge: true });
        audit(isNew ? 'event_create' : 'event_edit', { id, title: data.title });
        toast('Сохранено'); m.close();
      } catch (er) { $('#e', m).textContent = er.message; }
    };
  };
  const bindRm = () => $$('[data-rm]', m).forEach((b) => (b.onclick = () => { sync(); tiers.splice(+b.dataset.rm, 1); $('#tiers', m).innerHTML = tierRows(); bindRm(); }));
  const sync = () => $$('#tiers .item', m).forEach((row) => {
    const t = tiers[+row.dataset.i]; if (!t) return;
    $$('[data-k]', row).forEach((i) => { t[i.dataset.k] = i.type === 'checkbox' ? i.checked : i.value; });
  });
  draw();
}
