import { db, collection, doc, setDoc, updateDoc, deleteDoc, getDocs, query, where, watch, serverTimestamp, audit } from '../fb.js';
import { $, $$, esc, toast, modal, confirmBox, fmtDateTime, tsToMs, toCSV, download } from '../util.js';
import { store, onStore, evTitle, tourById } from './common.js';

export async function approveApp(a) {
  if (!a) return;
  const t = tourById(a.tournamentId);
  const fid = `app_${a.id}`.slice(0, 60);
  const have = await getDocs(collection(db, 'tournaments', a.tournamentId, 'fighters'));
  if (have.docs.some((d) => d.id === fid)) { await updateDoc(doc(db, 'applications', a.id), { status: 'approved' }); return; }
  await setDoc(doc(db, 'tournaments', a.tournamentId, 'fighters', fid), {
    name: a.name, country: a.country || '', club: a.club || '', weight: a.weight || 0, record: a.record || '', order: have.size, source: 'application', appId: a.id, createdAt: serverTimestamp(),
  });
  await updateDoc(doc(db, 'applications', a.id), { status: 'approved', decidedAt: serverTimestamp() });
  await updateDoc(doc(db, 'tournaments', a.tournamentId), { fighterCount: have.size + 1 });
  audit('app_approve', { id: a.id, name: a.name, tournament: t?.name });
}
export async function rejectApp(a) {
  if (!a) return;
  await updateDoc(doc(db, 'applications', a.id), { status: 'rejected', decidedAt: serverTimestamp() });
  audit('app_reject', { id: a.id, name: a.name });
}

export default function apps(root) {
  let list = [], f = { st: 'pending', q: '' };
  root.innerHTML = `<header><h1>Заявки бойцов</h1><button class="btn ghost" id="csv">Экспорт CSV</button></header>
    <div class="toolbar"><div class="pills" id="pl"></div><input type="search" id="q" placeholder="Поиск по имени, стране, email"></div><div id="list"></div>`;
  const draw = () => {
    const cnt = (s) => list.filter((a) => a.status === s).length;
    $('#pl', root).innerHTML = [['pending', 'Новые'], ['approved', 'Приняты'], ['rejected', 'Отклонены'], ['', 'Все']].map(([k, v]) => `<button data-s="${k}" class="${f.st === k ? 'on' : ''}">${v}${k ? ' · ' + cnt(k) : ''}</button>`).join('');
    $$('#pl button', root).forEach((b) => (b.onclick = () => { f.st = b.dataset.s; draw(); }));
    const q = f.q.toLowerCase();
    const l = list.filter((a) => (!f.st || a.status === f.st) && (!q || [a.name, a.country, a.email, a.club].join(' ').toLowerCase().includes(q)));
    $('#list', root).innerHTML = l.length ? `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>Боец</th><th>Турнир</th><th>Вес</th><th>Рекорд</th><th>Контакты</th><th>Подана</th><th>Статус</th><th></th></tr></thead><tbody>
      ${l.map((a) => `<tr><td><b>${esc(a.name)}</b><br><span class="mute small">${esc(a.country)}${a.club ? ' · ' + esc(a.club) : ''}</span></td>
      <td>${esc(a.tournamentName)}<br><span class="mute small">${esc(evTitle(a.eventId))}</span></td><td>${a.weight} кг</td><td>${esc(a.record || '—')}</td>
      <td class="small">${esc(a.email)}<br>${esc(a.phone || '')}</td><td class="small">${fmtDateTime(tsToMs(a.createdAt))}</td>
      <td><span class="badge ${a.status === 'approved' ? 'ok' : a.status === 'rejected' ? 'bad' : 'warn'}">${{ pending: 'Новая', approved: 'Принята', rejected: 'Отклонена' }[a.status]}</span></td>
      <td><div class="acts">${a.status !== 'approved' ? `<button class="btn sm green" data-ok="${a.id}">Принять</button>` : ''}${a.status === 'pending' ? `<button class="btn sm danger" data-no="${a.id}">Отклонить</button>` : ''}<button class="btn sm ghost" data-i="${a.id}">Инфо</button></div></td></tr>`).join('')}</tbody></table></div>` : '<div class="empty">Заявок нет</div>';
    $$('[data-ok]', root).forEach((b) => (b.onclick = () => approveApp(list.find((a) => a.id === b.dataset.ok)).then(() => toast('Боец добавлен в турнир')).catch((e) => toast(e.message, 'err'))));
    $$('[data-no]', root).forEach((b) => (b.onclick = () => rejectApp(list.find((a) => a.id === b.dataset.no)).then(() => toast('Отклонено'))));
    $$('[data-i]', root).forEach((b) => (b.onclick = () => {
      const a = list.find((x) => x.id === b.dataset.i);
      modal(`<h2>${esc(a.name)}</h2><div class="stack"><p><b>Турнир:</b> ${esc(a.tournamentName)}</p><p><b>Страна:</b> ${esc(a.country)} · <b>Клуб:</b> ${esc(a.club || '—')}</p><p><b>Вес:</b> ${a.weight} кг · <b>Рекорд:</b> ${esc(a.record || '—')}</p>
        <p><b>Email:</b> ${esc(a.email)}<br><b>Телефон:</b> ${esc(a.phone)}</p><p style="white-space:pre-wrap"><b>О себе:</b> ${esc(a.notes || '—')}</p></div>`);
    }));
  };
  $('#q', root).oninput = (e) => { f.q = e.target.value; draw(); };
  $('#csv', root).onclick = () => download('applications.csv', toCSV([['Имя', 'Страна', 'Клуб', 'Вес', 'Рекорд', 'Email', 'Телефон', 'Турнир', 'Событие', 'Статус'], ...list.map((a) => [a.name, a.country, a.club, a.weight, a.record, a.email, a.phone, a.tournamentName, a.eventTitle, a.status])]), 'text/csv');
  const off = watch(collection(db, 'applications'), (l) => { list = l.sort((a, b) => tsToMs(b.createdAt) - tsToMs(a.createdAt)); draw(); });
  const off2 = onStore(() => {});
  return () => { off(); off2(); };
}
