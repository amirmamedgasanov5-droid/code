import { session, onSession, logout, resendVerification, refreshSession, ROLE_LABEL } from './auth.js';
import { openLogin } from './loginui.js';
import { $, $$, esc, toast } from './util.js';
import { initStore } from './console/common.js';
import dash from './console/dash.js';
import events from './console/events.js';
import tournaments from './console/tournaments.js';
import apps from './console/apps.js';
import tickets from './console/tickets.js';
import operator from './console/operator.js';
import broadcast from './console/broadcast.js';
import check from './console/check.js';
import staff from './console/staff.js';
import auditLog from './console/audit.js';

const mode = document.body.dataset.mode || 'admin';
const root = $('#root');

const MODS = {
  dash: ['Обзор', '▦', dash], events: ['События', '📅', events], tournaments: ['Турниры и сетки', '🏆', tournaments], apps: ['Заявки бойцов', '🥊', apps],
  tickets: ['Билеты', '🎫', tickets], board: ['Табло и бои', '⏱', operator], stream: ['Трансляция', '📡', broadcast], check: ['Проверка билетов', '✅', check],
  staff: ['Персонал', '👥', staff], audit: ['Журнал', '📜', auditLog],
};
const MENUS = {
  admin: [['Управление', ['dash', 'events', 'tournaments', 'apps', 'tickets']], ['Оператор', ['board', 'stream']], ['Зал', ['check']], ['Система', ['staff', 'audit']]],
  operator: [['Оператор', ['board', 'stream']]],
  check: [['Зал', ['check']]],
};
const ALLOWED = { admin: ['admin'], operator: ['admin', 'operator'], check: ['admin', 'checker'] };
const TITLE = { admin: 'Админ-консоль', operator: 'Консоль оператора', check: 'Консоль проверки' };

let cleanup = null;
let started = false;

function gate(html) {
  root.innerHTML = `<div class="gate"><div class="card stack"><span class="logo lg" style="display:block;margin:0 auto 10px"></span><h2 style="margin:0">${TITLE[mode]}</h2>${html}</div></div>`;
}

function stop() {
  if (cleanup) { try { cleanup(); } catch (e) { console.error(e); } cleanup = null; }
}

function render() {
  stop();
  if (!session.ready) return gate('<p class="mute">Загрузка…</p>');
  if (!session.user) {
    gate('<p class="mute">Для доступа войдите в аккаунт персонала.</p><button class="btn lg block" id="li">Войти</button>');
    $('#li').onclick = () => openLogin('Вход для персонала WFU');
    return;
  }
  if (!ALLOWED[mode].includes(session.role)) {
    const u = session.user;
    const own = { admin: 'admin.html', operator: 'operator.html', checker: 'check.html' }[session.role];
    gate(`<p>Аккаунт <b>${esc(u.email || '')}</b> не имеет доступа к этой консоли.</p>
      ${!session.verified && u.email ? '<p class="err">Email не подтверждён. Подтвердите почту (или войдите через Google): права назначаются только подтверждённым адресам.</p><button class="btn dark" id="v">Отправить письмо</button><button class="btn dark" id="r">Я подтвердил</button>' : '<p class="mute small">Попросите владельца добавить ваш email в раздел «Персонал».</p>'}
      ${own ? `<a class="btn" href="${own}">Перейти в свою консоль</a>` : ''}<a class="btn ghost" href="index.html">На сайт</a><button class="btn ghost" id="out">Выйти</button>`);
    const v = $('#v'); if (v) v.onclick = () => resendVerification().then(() => toast('Письмо отправлено')).catch((e) => toast(e.message, 'err'));
    const r = $('#r'); if (r) r.onclick = () => refreshSession().then(() => { if (!session.verified) toast('Пока не подтверждён', 'err'); });
    $('#out').onclick = logout;
    return;
  }
  if (!started) { initStore(); started = true; }
  const menu = MENUS[mode].map(([t, ids]) => ({ t, ids }));
  const first = menu[0].ids[0];
  const parse = () => {
    const [name, ...rest] = (location.hash.slice(1) || first).split('/');
    return { name: MODS[name] && menu.some((g) => g.ids.includes(name)) ? name : first, arg: rest.join('/') };
  };
  const others = [['admin.html', 'Админ-консоль', ['admin']], ['operator.html', 'Консоль оператора', ['admin', 'operator']], ['check.html', 'Консоль проверки', ['admin', 'checker']]]
    .filter(([h, , r]) => r.includes(session.role) && !h.startsWith(mode));
  const link = (h, t, ext) => `<a class="nv" style="display:flex;padding:10px 12px;color:var(--mute);gap:10px;border-radius:10px" href="${h}" ${ext ? 'target="_blank"' : ''}>${t}</a>`;
  root.innerHTML = `<div class="console"><aside class="side" id="side"><div class="brand"><span class="logo"></span><small>${mode === 'admin' ? 'Admin' : mode === 'operator' ? 'Operator' : 'Check-in'}</small></div>
    ${menu.map((g) => `<div class="sep">${g.t}</div>${g.ids.map((id) => `<button class="nv" data-n="${id}"><span>${MODS[id][1]}</span>${MODS[id][0]}</button>`).join('')}`).join('')}
    <div class="sep">Ссылки</div>${link('index.html', '🌐 Сайт', true)}${others.map(([h, t]) => link(h, '↗ ' + t)).join('')}
    <div class="foot">${esc(session.user.email)}<br><b style="color:var(--text)">${session.isOwner ? 'Владелец' : ROLE_LABEL[session.role]}</b> · <a href="#" id="out" style="text-decoration:underline">выйти</a></div></aside>
    <main class="cmain"><button class="btn ghost sm burger" id="bg" style="margin-bottom:12px">☰ Меню</button><div id="view"></div></main></div>`;
  $('#out').onclick = (e) => { e.preventDefault(); logout(); };
  $('#bg').onclick = () => $('#side').classList.toggle('open');
  const show = () => {
    stop();
    const { name, arg } = parse();
    $$('.side .nv[data-n]').forEach((b) => b.classList.toggle('on', b.dataset.n === name));
    $('#side').classList.remove('open');
    const v = $('#view'); v.innerHTML = '';
    try { cleanup = MODS[name][2](v, { arg, mode }); } catch (e) { console.error(e); v.innerHTML = `<div class="empty">Ошибка модуля: ${esc(e.message)}</div>`; }
  };
  $$('.side .nv[data-n]').forEach((b) => (b.onclick = () => { if (location.hash.slice(1) === b.dataset.n) show(); else location.hash = b.dataset.n; }));
  window.onhashchange = show;
  show();
}

let lastKey = '';
onSession(() => {
  const key = [session.ready, session.user?.uid, session.role, session.verified].join('|');
  if (key === lastKey) return;
  lastKey = key;
  render();
});
render();
