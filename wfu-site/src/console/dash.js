import { db, collection, query, where, watch } from '../fb.js';
import { $, esc, fmtDateTime, tsToMs, unsubAll } from '../util.js';
import { store, onStore } from './common.js';

export default function dash(root) {
  let tk = [], ap = [], st = [];
  root.innerHTML = '<header><h1>Обзор</h1></header><div class="stats" id="s"></div><div class="split"><div><h3>Ближайшие события</h3><div class="list" id="ev"></div></div><div><h3>Быстрые действия</h3><div class="list">'
    + '<a class="item click" href="#events"><b>Создать / изменить событие</b></a><a class="item click" href="#tournaments"><b>Турниры и сетки</b></a><a class="item click" href="#apps"><b>Заявки бойцов</b></a>'
    + '<a class="item click" href="#tickets"><b>Выдать билеты</b></a><a class="item click" href="#board"><b>Открыть табло и бои</b></a><a class="item click" href="#stream"><b>Запустить эфир</b></a><a class="item click" href="#check"><b>Проверка билетов</b></a></div></div></div>';
  const draw = () => {
    const c = (s) => tk.filter((t) => t.status === s).length;
    $('#s', root).innerHTML = `<div class="stat"><b>${store.events.filter((e) => e.status !== 'finished').length}</b><span>Активных событий</span></div><div class="stat"><b>${store.tours.length}</b><span>Турниров</span></div>
      <div class="stat"><b>${c('valid') + c('used')}</b><span>Билетов выдано</span></div><div class="stat red"><b>${c('used')}</b><span>Прошли на вход</span></div>
      <div class="stat"><b>${c('pending')}</b><span>Билетов ждут</span></div><div class="stat"><b>${ap.filter((a) => a.status === 'pending').length}</b><span>Новых заявок бойцов</span></div>
      <div class="stat ${st.length ? 'red' : ''}"><b>${st.length ? '● LIVE' : '—'}</b><span>Эфир</span></div>`;
    $('#ev', root).innerHTML = store.events.filter((e) => e.status !== 'finished').sort((a, b) => a.date - b.date).slice(0, 5).map((e) => `<div class="item"><div class="grow"><b>${esc(e.title)}</b><span class="mute small">${fmtDateTime(e.date)}</span></div>
      <span class="badge">${tk.filter((t) => t.eventId === e.id && t.status !== 'void').length} бил.</span></div>`).join('') || '<div class="empty">Нет событий</div>';
  };
  const subs = [watch(collection(db, 'tickets'), (l) => { tk = l; draw(); }), watch(collection(db, 'applications'), (l) => { ap = l; draw(); }), watch(query(collection(db, 'streams'), where('live', '==', true)), (l) => { st = l; draw(); }), onStore(draw)];
  return () => unsubAll(subs);
}
