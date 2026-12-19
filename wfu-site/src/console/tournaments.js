import {
  db, collection, doc, setDoc, updateDoc, deleteDoc, getDocs, writeBatch, serverTimestamp, query, where, watch, watchDoc, audit,
} from '../fb.js';
import { $, $$, esc, toast, modal, confirmBox, unsubAll } from '../util.js';
import { buildBracket, shuffle, METHODS } from '../bracket.js';
import { bracketHTML } from '../bracketview.js';
import { store, onStore, newId, evTitle, eventOptions, defaultEvent, TOUR_STATUS, commitResult } from './common.js';
import { approveApp, rejectApp } from './apps.js';
import { issueTickets } from './tickets.js';

export default function tournaments(root, ctx) {
  if (ctx.arg) return detail(root, ctx.arg);
  return list(root);
}

function list(root) {
  let filter = '';
  root.innerHTML = `<header><h1>Турниры</h1><button class="btn" id="new">+ Новый турнир</button></header>
    <div class="toolbar"><select id="fe"></select></div><div id="list"></div>`;
  const draw = () => {
    $('#fe', root).innerHTML = eventOptions(filter, { all: true });
    const l = store.tours.filter((t) => !filter || t.eventId === filter).sort((a, b) => (a.name || '').localeCompare(b.name || ''));
    $('#list', root).innerHTML = l.length ? `<div class="grid">${l.map((t) => `<a class="card stack" href="#tournaments/${t.id}" style="display:block">
      <div class="row between"><h3 style="margin:0">${esc(t.name)}</h3><span class="badge ${t.status === 'live' ? 'live' : t.status === 'draft' ? '' : 'blue'}">${TOUR_STATUS[t.status] || t.status}</span></div>
      <p class="mute small" style="margin:6px 0 0">${esc(evTitle(t.eventId))}</p><p class="mute small" style="margin:0">${esc(t.weightClass || '')} · бойцов: ${t.fighterCount || 0}${t.championName ? ' · 🏆 ' + esc(t.championName) : ''}</p></a>`).join('')}</div>` : '<div class="empty">Турниров нет</div>';
    $('#fe', root).onchange = (e) => { filter = e.target.value; draw(); };
  };
  $('#new', root).onclick = () => tourForm(null, filter || defaultEvent());
  return onStore(draw);
}

function tourForm(t, eventId) {
  const isNew = !t; t = t || { name: '', weightClass: '', status: 'registration', eventId };
  const m = modal(`<h2>${isNew ? 'Новый турнир' : 'Турнир'}</h2><form id="f">
    <label class="field"><span>Событие</span><select name="eventId" required>${eventOptions(t.eventId)}</select></label>
    <label class="field"><span>Название</span><input type="text" name="name" required maxlength="100" value="${esc(t.name)}" placeholder="Гран-при, лёгкий вес"></label>
    <label class="field"><span>Весовая категория / правила</span><input type="text" name="weightClass" maxlength="100" value="${esc(t.weightClass || '')}" placeholder="до 70 кг, ММА"></label>
    <label class="field"><span>Статус</span><select name="status">${Object.entries(TOUR_STATUS).map(([k, v]) => `<option value="${k}" ${k === t.status ? 'selected' : ''}>${v}</option>`).join('')}</select></label>
    <div class="row end"><button type="button" class="btn ghost" id="c">Отмена</button><button class="btn" type="submit">Сохранить</button></div></form>`);
  $('#c', m).onclick = () => m.close();
  $('#f', m).onsubmit = async (e) => {
    e.preventDefault(); const f = e.target;
    const data = { eventId: f.eventId.value, name: f.name.value.trim(), weightClass: f.weightClass.value.trim(), status: f.status.value };
    const id = t.id || newId('tournaments');
    try {
      await setDoc(doc(db, 'tournaments', id), isNew ? { ...data, fighterCount: 0, createdAt: serverTimestamp() } : data, { merge: true });
      audit(isNew ? 'tour_create' : 'tour_edit', { id, name: data.name }); m.close(); toast('Сохранено');
      if (isNew) location.hash = '#tournaments/' + id;
    } catch (er) { toast(er.message, 'err'); }
  };
}

function detail(root, tid) {
  const subs = []; let t = null, fighters = [], matches = [], apps = [];
  root.innerHTML = '<div class="empty">Загрузка…</div>';
  const hasBracket = () => matches.length > 0;

  const draw = () => {
    if (!t) { root.innerHTML = '<div class="empty">Турнир не найден</div>'; return; }
    const pend = apps.filter((a) => a.status === 'pending');
    root.innerHTML = `<header><div><p style="margin:0"><a class="mute" href="#tournaments">← все турниры</a></p><h1>${esc(t.name)}</h1><span class="mute">${esc(evTitle(t.eventId))} · ${esc(t.weightClass || '')}</span></div>
      <div class="row"><select id="st" style="width:auto">${Object.entries(TOUR_STATUS).map(([k, v]) => `<option value="${k}" ${k === t.status ? 'selected' : ''}>${v}</option>`).join('')}</select>
      <button class="btn dark" id="edit">Изменить</button><button class="btn danger" id="del">Удалить</button></div></header>
      <div class="split"><div><div class="panel-h"><h3>Сетка</h3><div class="row">
        <button class="btn sm" id="draw">${hasBracket() ? 'Пересоздать сетку' : 'Сформировать сетку'}</button>${hasBracket() ? '<button class="btn sm ghost" id="reset">Сбросить сетку</button>' : ''}</div></div>
        ${hasBracket() ? bracketHTML(matches, { click: true }) : '<div class="empty">Добавьте бойцов (минимум 2) и сформируйте сетку</div>'}
        ${t.championName ? '' : hasBracket() ? '<p class="mute small">Нажмите на бой, чтобы указать результат, ринг или порядок.</p>' : ''}</div>
      <div class="stack"><div class="card"><div class="panel-h"><h3>Бойцы (${fighters.length})</h3><div class="row"><button class="btn sm" id="addf">+ Добавить</button><button class="btn sm ghost" id="acc" ${fighters.length ? '' : 'disabled'}>Аккредитации</button></div></div>
        <div class="list">${fighters.length ? fighters.map((f, i) => `<div class="item"><b class="mute" style="width:22px">${i + 1}</b><div class="grow"><b>${esc(f.name)}</b><span class="mute small">${esc(f.country || '')}${f.club ? ' · ' + esc(f.club) : ''}${f.weight ? ' · ' + f.weight + ' кг' : ''}</span></div>
          ${hasBracket() ? '' : `<button class="btn sm ghost" data-up="${f.id}" ${i === 0 ? 'disabled' : ''}>↑</button><button class="btn sm ghost" data-dn="${f.id}" ${i === fighters.length - 1 ? 'disabled' : ''}>↓</button>`}
          <button class="btn sm danger" data-rf="${f.id}" ${hasBracket() ? 'disabled title="Сначала сбросьте сетку"' : ''}>×</button></div>`).join('') : '<div class="empty" style="padding:18px">Бойцов пока нет</div>'}</div></div>
      ${pend.length ? `<div class="card"><h3>Новые заявки (${pend.length})</h3><div class="list">${pend.map((a) => `<div class="item"><div class="grow"><b>${esc(a.name)}</b><span class="mute small">${esc(a.country)} · ${a.weight} кг · ${esc(a.record || '')}</span></div>
        <button class="btn sm green" data-ap="${a.id}">Принять</button><button class="btn sm danger" data-rj="${a.id}">×</button></div>`).join('')}</div></div>` : ''}</div></div>`;

    $('#st', root).onchange = (e) => updateDoc(doc(db, 'tournaments', tid), { status: e.target.value }).then(() => toast('Статус обновлён'));
    $('#edit', root).onclick = () => tourForm(t, t.eventId);
    $('#del', root).onclick = async () => {
      if (!(await confirmBox(`Удалить турнир «${t.name}» вместе с сеткой?`, 'Удалить'))) return;
      const b = writeBatch(db);
      matches.forEach((m) => b.delete(doc(db, 'tournaments', tid, 'matches', m.id)));
      fighters.forEach((f) => b.delete(doc(db, 'tournaments', tid, 'fighters', f.id)));
      b.delete(doc(db, 'tournaments', tid)); await b.commit(); audit('tour_delete', { id: tid }); location.hash = '#tournaments';
    };
    $('#addf', root).onclick = () => fighterForm();
    $('#acc', root).onclick = accreditations;
    $('#draw', root).onclick = drawBracket;
    const rs = $('#reset', root); if (rs) rs.onclick = resetBracket;
    $$('[data-rf]', root).forEach((b) => (b.onclick = () => deleteDoc(doc(db, 'tournaments', tid, 'fighters', b.dataset.rf)).then(syncCount)));
    $$('[data-up]', root).forEach((b) => (b.onclick = () => move(b.dataset.up, -1)));
    $$('[data-dn]', root).forEach((b) => (b.onclick = () => move(b.dataset.dn, 1)));
    $$('[data-ap]', root).forEach((b) => (b.onclick = () => approveApp(apps.find((a) => a.id === b.dataset.ap)).then(() => toast('Боец добавлен')).catch((e) => toast(e.message, 'err'))));
    $$('[data-rj]', root).forEach((b) => (b.onclick = () => rejectApp(apps.find((a) => a.id === b.dataset.rj))));
    $$('.b-match', root).forEach((el) => (el.onclick = () => matchModal(matches.find((m) => m.id === el.dataset.mid))));
  };

  const syncCount = async () => {
    const s = await getDocs(collection(db, 'tournaments', tid, 'fighters'));
    updateDoc(doc(db, 'tournaments', tid), { fighterCount: s.size }).catch(() => {});
  };
  const move = async (fid, dir) => {
    const i = fighters.findIndex((f) => f.id === fid), j = i + dir; if (j < 0 || j >= fighters.length) return;
    const b = writeBatch(db); const a = fighters[i], c = fighters[j];
    b.update(doc(db, 'tournaments', tid, 'fighters', a.id), { order: j }); b.update(doc(db, 'tournaments', tid, 'fighters', c.id), { order: i }); await b.commit();
  };

  function fighterForm() {
    const m = modal(`<h2>Добавить бойца</h2><form id="f"><label class="field"><span>Имя</span><input type="text" name="name" required maxlength="100"></label>
      <div class="two"><label class="field"><span>Страна</span><input type="text" name="country" maxlength="60"></label><label class="field"><span>Клуб</span><input type="text" name="club" maxlength="80"></label></div>
      <label class="field"><span>Вес, кг</span><input type="number" name="weight" step="0.1"></label><div class="row end"><button class="btn" type="submit">Добавить</button></div></form>`);
    $('#f', m).onsubmit = async (e) => {
      e.preventDefault(); const f = e.target;
      await setDoc(doc(db, 'tournaments', tid, 'fighters', newId('x')), { name: f.name.value.trim(), country: f.country.value.trim(), club: f.club.value.trim(), weight: +f.weight.value || 0, order: fighters.length, source: 'admin', createdAt: serverTimestamp() });
      syncCount(); m.close();
    };
  }

  async function drawBracket() {
    if (fighters.length < 2) return toast('Нужно минимум 2 бойца', 'err');
    if (hasBracket() && matches.some((x) => x.winner && x.method !== 'BYE') && !(await confirmBox('В сетке уже есть результаты. Они будут потеряны. Продолжить?', 'Пересоздать'))) return;
    const m = modal(`<h2>Жеребьёвка</h2><p class="mute">Бойцов: ${fighters.length}. Если число не степень двойки, верхние номера пройдут первый круг без боя.</p>
      <div class="stack"><button class="btn block" id="rnd">🎲 Случайная жеребьёвка</button><button class="btn block dark" id="ord">По порядку списка (1-й — сеяный №1)</button></div>`);
    const go = async (random) => {
      try {
        const order = random ? shuffle(fighters) : fighters.slice();
        const { matches: map, size, rounds } = buildBracket(order);
        const b = writeBatch(db);
        matches.forEach((x) => b.delete(doc(db, 'tournaments', tid, 'matches', x.id)));
        Object.values(map).forEach((x) => { const { id, ...rest } = x; b.set(doc(db, 'tournaments', tid, 'matches', id), rest); });
        b.update(doc(db, 'tournaments', tid), { status: 'bracket', fighterCount: fighters.length, bracketSize: size, rounds, championName: '', championId: '' });
        await b.commit(); audit('bracket_draw', { tid, random, n: fighters.length }); m.close(); toast('Сетка сформирована');
      } catch (er) { toast(er.message, 'err'); }
    };
    $('#rnd', m).onclick = () => go(true); $('#ord', m).onclick = () => go(false);
  }
  async function resetBracket() {
    if (!(await confirmBox('Удалить сетку и все результаты боёв?', 'Сбросить'))) return;
    const b = writeBatch(db); matches.forEach((x) => b.delete(doc(db, 'tournaments', tid, 'matches', x.id)));
    b.update(doc(db, 'tournaments', tid), { status: 'registration', championName: '', championId: '' }); await b.commit(); audit('bracket_reset', { tid }); toast('Сетка сброшена');
  }

  function matchModal(mt) {
    if (!mt) return;
    const canResult = mt.a && mt.b && !mt.winner;
    const m = modal(`<h2>Бой ${esc(mt.id)}</h2>
      <div class="opboard" style="padding:14px"><div class="names"><span class="a">${esc(mt.a?.name || '—')}</span><span class="vs">VS</span><span class="b">${esc(mt.b?.name || '—')}</span></div></div>
      ${mt.winner ? `<p class="lead" style="margin-top:14px">Победитель: <b>${esc(mt[mt.winner].name)}</b> · ${esc(METHODS[mt.method] || mt.method)}</p>` : ''}
      ${canResult ? `<label class="field" style="margin-top:14px"><span>Способ победы</span><select id="meth">${Object.entries(METHODS).filter(([k]) => k !== 'BYE').map(([k, v]) => `<option value="${k}" ${k === 'DEC' ? 'selected' : ''}>${v}</option>`).join('')}</select></label>
        <div class="win-btns"><button class="btn green" data-w="a">Победил<br>${esc(mt.a.name)}</button><button class="btn green" data-w="b">Победил<br>${esc(mt.b.name)}</button></div>` : ''}
      ${mt.winner && mt.method !== 'BYE' ? '<button class="btn ghost block" id="undo" style="margin-top:14px">Отменить результат</button>' : ''}
      <div class="two" style="margin-top:14px"><label class="field"><span>Ринг / площадка</span><input type="text" id="cage" value="${esc(mt.cage || '')}" maxlength="10"></label><label class="field"><span>Порядок боя</span><input type="number" id="ord" value="${mt.order}"></label></div>
      <div class="row end"><button class="btn dark" id="sv">Сохранить ринг и порядок</button></div>`);
    $$('[data-w]', m).forEach((b) => (b.onclick = async () => {
      try { await commitResult(tid, matches, mt.id, b.dataset.w, $('#meth', m).value); m.close(); toast('Результат записан'); } catch (e) { toast(e.message, 'err'); }
    }));
    const un = $('#undo', m); if (un) un.onclick = async () => { try { await commitResult(tid, matches, mt.id, null); m.close(); toast('Результат отменён'); } catch (e) { toast(e.message, 'err'); } };
    $('#sv', m).onclick = () => updateDoc(doc(db, 'tournaments', tid, 'matches', mt.id), { cage: $('#cage', m).value.trim(), order: +$('#ord', m).value || mt.order }).then(() => { m.close(); toast('Сохранено'); });
  }

  async function accreditations() {
    const ex = await getDocs(query(collection(db, 'tickets'), where('eventId', '==', t.eventId), where('kind', '==', 'fighter')));
    const have = new Set(ex.docs.map((d) => d.data().ref));
    const todo = fighters.filter((f) => !have.has(`fighter:${tid}:${f.id}`));
    if (!todo.length) return toast('Всем бойцам уже выданы аккредитации');
    if (!(await confirmBox(`Выдать аккредитации «Боец» (${todo.length} шт.)? Они появятся в разделе «Билеты».`, 'Выдать'))) return;
    await issueTickets(t.eventId, todo.map((f) => ({ holder: f.name, kind: 'fighter', tierName: t.name, note: [f.country, f.weight ? f.weight + ' кг' : ''].filter(Boolean).join(', '), ref: `fighter:${tid}:${f.id}` })));
    toast(`Выдано: ${todo.length}`);
  }

  subs.push(watchDoc(doc(db, 'tournaments', tid), (x) => { t = x; draw(); }));
  subs.push(watch(collection(db, 'tournaments', tid, 'fighters'), (l) => { fighters = l.sort((a, b) => (a.order ?? 0) - (b.order ?? 0)); draw(); }));
  subs.push(watch(collection(db, 'tournaments', tid, 'matches'), (l) => { matches = l; draw(); }));
  subs.push(watch(query(collection(db, 'applications'), where('tournamentId', '==', tid)), (l) => { apps = l; draw(); }));
  return () => unsubAll(subs);
}
