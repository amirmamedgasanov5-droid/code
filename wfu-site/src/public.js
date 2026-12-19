import {
  db, auth, collection, doc, query, where, orderBy, onSnapshot, getDocs, getDoc, setDoc, deleteDoc, writeBatch, serverTimestamp,
  watch, watchDoc, signInAnonymously, syncClock,
} from './fb.js';
import { session, onSession, resendVerification, logout, authError, refreshSession } from './auth.js';
import { $, $$, esc, toast, modal, confirmBox, fmtDate, fmtTime, fmtDateTime, fmtMoney, tsToMs, KINDS, unsubAll, mobileUA } from './util.js';
import { genCode } from './code128.js';
import { ticketHTML, downloadTicketPng } from './ticket.js';
import { bracketHTML } from './bracketview.js';
import { scoreHTML } from './score.js';
import { Viewer, embedFor } from './p2p.js';

const app = $('#app');
let cleanup = [];
let eventsCache = [];
let liveStreams = [];

/* ------------------------------------------------------------- header */
const nav = [['#/', 'Главная'], ['#/events', 'События'], ['#/live', 'Эфир'], ['#/my', 'Мои билеты']];
function renderHeader() {
  const hash = location.hash || '#/';
  const u = session.user;
  const consoleLink = session.role === 'admin' ? 'admin.html' : session.role === 'operator' ? 'operator.html' : session.role === 'checker' ? 'check.html' : null;
  $('#header').innerHTML = `<div class="container">
    <a href="#/" aria-label="WFU"><span class="logo" role="img" aria-label="WFU"></span></a>
    <nav class="nav">${nav.map(([h, t]) => `<a href="${h}" class="${(h === '#/' ? hash === '#/' || hash === '#' || hash === '' : hash.startsWith(h)) ? 'on' : ''}">${h === '#/live' && liveStreams.length ? '<i class="live-dot"></i>' : ''}${t}</a>`).join('')}</nav>
    ${u ? `<div class="user-menu"><div class="avatar" id="avatar" title="${esc(u.email || '')}">${u.photoURL ? `<img src="${esc(u.photoURL)}" alt="" referrerpolicy="no-referrer">` : esc((u.displayName || u.email || '?')[0].toUpperCase())}</div></div>`
      : `<button class="btn sm" id="login-btn">Войти</button>`}
  </div>`;
  const lb = $('#login-btn'); if (lb) lb.onclick = () => openLogin();
  const av = $('#avatar');
  if (av) av.onclick = (e) => {
    e.stopPropagation(); const ex = $('.menu'); if (ex) return ex.remove();
    const m = document.createElement('div'); m.className = 'menu';
    m.innerHTML = `<div class="who">${esc(u.displayName || '')}<br>${esc(u.email || '')}${!session.verified && u.email ? '<br><b style="color:#f3c04d">email не подтверждён</b>' : ''}</div>
      <a href="#/my">Мои билеты и заявки</a>
      ${consoleLink ? `<a href="${consoleLink}">Открыть консоль</a>` : ''}
      ${!session.verified && u.email ? '<button id="m-verify">Отправить письмо подтверждения</button><button id="m-refresh">Я подтвердил email</button>' : ''}
      <button id="m-out">Выйти</button>`;
    $('.user-menu').append(m);
    $('#m-out', m).onclick = () => logout();
    const v = $('#m-verify', m); if (v) v.onclick = () => resendVerification().then(() => toast('Письмо отправлено')).catch((e) => toast(authError(e), 'err'));
    const r = $('#m-refresh', m); if (r) r.onclick = () => refreshSession().then(() => toast(session.verified ? 'Email подтверждён' : 'Пока не подтверждён', session.verified ? 'ok' : 'err'));
  };
}
addEventListener('click', () => { const m = $('.menu'); if (m) m.remove(); });

import { openLogin } from './loginui.js';
/* login moved to loginui.js */
async function requireLogin(msg) { return session.user || openLogin(msg || 'Войдите, чтобы продолжить'); }

async function ensureAnon() {
  if (auth.currentUser) return auth.currentUser;
  return (await signInAnonymously(auth)).user;
}

/* ------------------------------------------------------------- helpers */
const evStatusBadge = (e) => e.status === 'live' ? '<span class="badge live">Идёт сейчас</span>' : e.status === 'finished' ? '<span class="badge">Завершено</span>' : '<span class="badge blue">Скоро</span>';
function evCard(e) {
  const d = new Date(e.date || 0);
  return `<a class="ev-card" href="#/event/${e.id}">
    <div class="ev-cover">${e.cover ? `<img src="${esc(e.cover)}" alt="" loading="lazy" referrerpolicy="no-referrer">` : '<span class="logo"></span>'}<div class="dt">${e.date ? fmtDate(e.date) : ''}</div></div>
    <div class="ev-body"><div class="row between" style="margin-bottom:8px">${evStatusBadge(e)}<span class="mute small">${esc(e.city || '')}</span></div>
    <h3>${esc(e.title)}</h3><p class="mute small">${esc(e.venue || '')}${e.date ? ' · ' + fmtTime(e.date) : ''}</p></div></a>`;
}
const sortEvents = (l) => l.slice().sort((a, b) => (a.date || 0) - (b.date || 0));
const upcoming = () => sortEvents(eventsCache.filter((e) => e.status !== 'finished'));
const past = () => sortEvents(eventsCache.filter((e) => e.status === 'finished')).reverse();

const isListRoute = () => /^(#\/?|#\/events)$/.test(location.hash || '#/');
function subEvents() {
  return watch(query(collection(db, 'events'), where('status', 'in', ['published', 'live', 'finished'])), (l) => { eventsCache = l; if (isListRoute()) route(true); });
}
function subStreams() {
  return watch(query(collection(db, 'streams'), where('live', '==', true)), (l) => { const was = liveStreams.length; liveStreams = l; renderHeader(); if (was !== l.length && (isListRoute() || /^#\/live\/?$/.test(location.hash))) route(true); });
}

/* ---------------------------------------------------------------- home */
function home() {
  const next = upcoming()[0];
  const liveEv = next && next.status === 'live' ? next : null;
  app.innerHTML = `<div class="container">
    <section class="hero">
      <span class="logo bg"></span>
      ${next ? `<div class="row" style="margin-bottom:14px">${evStatusBadge(next)}${liveStreams.length ? '<span class="badge live"><i class="live-dot" style="background:#fff"></i>Прямой эфир</span>' : ''}</div>
        <h1>${esc(next.title)}</h1>
        <div class="meta"><span>📅 <b>${fmtDateTime(next.date)}</b></span>${next.venue ? `<span>📍 <b>${esc(next.venue)}${next.city ? ', ' + esc(next.city) : ''}</b></span>` : ''}</div>
        <div class="row"><a class="btn lg" href="#/event/${next.id}">Билеты и участие</a>${liveStreams.length ? '<a class="btn lg ghost" href="#/live">Смотреть эфир</a>' : ''}</div>`
      : `<span class="logo lg" style="display:block;margin-bottom:22px"></span><h1 style="font-size:clamp(24px,4vw,40px)">Мировой союз бойцов</h1><p class="lead mute">Турниры, билеты, прямые трансляции и сетки. Ближайшие события появятся здесь.</p>
        <div class="row"><a class="btn lg ghost" href="#/events">Все события</a></div>`}
    </section>
    <section class="section"><h2>Ближайшие события</h2>
      ${upcoming().length ? `<div class="grid">${upcoming().map(evCard).join('')}</div>` : '<div class="empty">Пока нет опубликованных событий</div>'}</section>
    ${past().length ? `<section class="section"><h2>Прошедшие</h2><div class="grid">${past().slice(0, 6).map(evCard).join('')}</div></section>` : ''}
  </div>`;
  return () => {};
}
function eventsView() {
  app.innerHTML = `<div class="container"><section class="section"><h2>События</h2>
    ${eventsCache.length ? `<div class="grid">${[...upcoming(), ...past()].map(evCard).join('')}</div>` : '<div class="empty">Пока нет опубликованных событий</div>'}</section></div>`;
  return () => {};
}

/* --------------------------------------------------------------- event */
function eventView([, id]) {
  const subs = [];
  app.innerHTML = '<div class="container"><div class="empty">Загрузка…</div></div>';
  let ev = null, tours = [];
  const draw = () => {
    if (!ev) { app.innerHTML = '<div class="container"><div class="empty">Событие не найдено или ещё не опубликовано</div></div>'; return; }
    const tiers = (ev.tiers || []);
    const salesOpen = ev.salesOpen !== false && ev.status !== 'finished';
    const isLive = liveStreams.some((s) => s.id === id);
    app.innerHTML = `<div class="container">
      <section class="hero"><span class="logo bg"></span>
        <div class="row" style="margin-bottom:12px">${evStatusBadge(ev)}${isLive ? '<a class="badge live" href="#/live/' + id + '"><i class="live-dot" style="background:#fff"></i>Смотреть эфир</a>' : ''}</div>
        <h1>${esc(ev.title)}</h1>
        <div class="meta"><span>📅 <b>${fmtDateTime(ev.date)}</b></span>${ev.venue ? `<span>📍 <b>${esc(ev.venue)}${ev.city ? ', ' + esc(ev.city) : ''}</b></span>` : ''}</div>
        <div class="row">${isLive ? `<a class="btn lg" href="#/live/${id}">Смотреть онлайн</a>` : ''}${salesOpen && tiers.length ? '<a class="btn lg ghost" href="#tickets" id="to-t">Купить билет</a>' : ''}</div>
      </section>
      ${ev.description ? `<section class="section"><div class="card"><p class="lead" style="white-space:pre-wrap;margin:0">${esc(ev.description)}</p></div></section>` : ''}
      ${tiers.length ? `<section class="section" id="tickets"><h2>Билеты</h2>
        ${!salesOpen ? '<div class="empty">Продажа билетов закрыта</div>' : `<div class="tiers">${tiers.map((t) => `<div class="tier">
          <h3>${esc(t.name)}</h3><div class="price">${fmtMoney(t.price, ev.currency)}</div><p class="mute small grow">${esc(t.note || '')}</p>
          ${t.closed ? '<button class="btn" disabled>Распродано</button>' : `<button class="btn" data-buy="${esc(t.id)}">${ev.requireApproval ? 'Подать заявку' : 'Получить билет'}</button>`}</div>`).join('')}</div>
          ${ev.requireApproval ? '<p class="mute small" style="margin-top:10px">Билеты выдаются после подтверждения организатором. Статус виден в разделе «Мои билеты».</p>' : ''}`}</section>` : ''}
      <section class="section"><h2>Турниры и сетки</h2>
        ${tours.length ? `<div class="grid">${tours.map((t) => `<div class="card stack">
          <div class="row between"><h3 style="margin:0">${esc(t.name)}</h3>${tourBadge(t)}</div>
          <p class="mute" style="margin:0">${[esc(t.weightClass || ''), t.fighterCount ? 'бойцов: ' + t.fighterCount : ''].filter(Boolean).join(' · ')}</p>
          <div class="row">${['bracket', 'live', 'finished'].includes(t.status) ? `<a class="btn sm" href="#/bracket/${t.id}">Сетка</a>` : ''}
          ${t.status === 'registration' ? `<button class="btn sm" data-apply="${t.id}">Подать заявку бойца</button>` : ''}</div></div>`).join('')}</div>` : '<div class="empty">Турниры скоро появятся</div>'}</section>
    </div>`;
    $$('[data-buy]').forEach((b) => (b.onclick = () => buyModal(ev, tiers.find((t) => t.id === b.dataset.buy))));
    $$('[data-apply]').forEach((b) => (b.onclick = () => applyModal(ev, tours.find((t) => t.id === b.dataset.apply))));
    const tt = $('#to-t'); if (tt) tt.onclick = (e) => { e.preventDefault(); $('#tickets').scrollIntoView({ behavior: 'smooth' }); };
  };
  subs.push(watchDoc(doc(db, 'events', id), (e) => { ev = e; draw(); }));
  subs.push(watch(query(collection(db, 'tournaments'), where('eventId', '==', id), where('status', 'in', ['registration', 'bracket', 'live', 'finished'])), (l) => { tours = l; draw(); }));
  return () => unsubAll(subs);
}
const tourBadge = (t) => ({ registration: '<span class="badge warn">Приём заявок</span>', bracket: '<span class="badge blue">Сетка готова</span>', live: '<span class="badge live">Идёт</span>', finished: '<span class="badge">Завершён</span>' }[t.status] || '');

async function buyModal(ev, tier) {
  const u = await requireLogin('Войдите, чтобы получить билет'); if (!u) return;
  const m = modal(`<h2>${esc(tier.name)}</h2><p class="mute">${esc(ev.title)} · ${fmtMoney(tier.price, ev.currency)}</p>
    <form id="bf"><label class="field"><span>Количество</span><select name="q">${[1, 2, 3, 4].map((n) => `<option>${n}</option>`).join('')}</select></label>
    <div id="names"></div><div class="err" id="e"></div>
    <button class="btn block" type="submit">${ev.requireApproval ? 'Отправить заявку' : 'Получить билет'}</button>
    ${tier.price > 0 ? '<p class="mute small" style="margin-top:10px">Оплата выполняется организатором отдельно; билет активируется после подтверждения.</p>' : ''}</form>`);
  const names = () => {
    const q = +$('[name=q]', m).value; const cur = $$('[name=n]', m).map((i) => i.value);
    $('#names', m).innerHTML = Array.from({ length: q }, (_, i) => `<label class="field"><span>Имя на билете ${q > 1 ? i + 1 : ''}</span><input type="text" name="n" required maxlength="80" value="${esc(cur[i] ?? (i === 0 ? u.displayName || '' : ''))}"></label>`).join('');
  };
  names(); $('[name=q]', m).onchange = names;
  $('#bf', m).onsubmit = async (e) => {
    e.preventDefault(); const btn = $('button[type=submit]', m); btn.disabled = true; $('#e', m).textContent = '';
    try {
      const mine = await getDocs(query(collection(db, 'tickets'), where('uid', '==', u.uid), where('eventId', '==', ev.id)));
      const have = mine.docs.filter((d) => d.data().status !== 'void').length;
      const hs = $$('[name=n]', m).map((i) => i.value.trim()).filter(Boolean);
      if (have + hs.length > 6) throw new Error(`На один аккаунт — не более 6 билетов (у вас уже ${have})`);
      const b = writeBatch(db);
      hs.forEach((h) => {
        const code = genCode();
        b.set(doc(db, 'tickets', code), {
          code, eventId: ev.id, eventTitle: ev.title, eventDate: ev.date || 0, tierId: tier.id, tierName: tier.name, price: tier.price || 0, currency: ev.currency || '₽',
          uid: u.uid, holder: h, email: u.email || '', kind: 'spectator', status: ev.requireApproval ? 'pending' : 'valid', note: '', createdAt: serverTimestamp(),
        });
      });
      await b.commit(); m.close(); toast('Готово! Билеты в разделе «Мои билеты»'); location.hash = '#/my';
    } catch (er) { $('#e', m).textContent = er.message; btn.disabled = false; }
  };
}

async function applyModal(ev, t) {
  const u = await requireLogin('Войдите, чтобы подать заявку бойца'); if (!u) return;
  const m = modal(`<h2>Заявка бойца</h2><p class="mute">${esc(t.name)}${t.weightClass ? ' · ' + esc(t.weightClass) : ''}</p>
    <form id="af"><label class="field"><span>Имя и фамилия</span><input type="text" name="name" required maxlength="100" value="${esc(u.displayName || '')}"></label>
    <div class="two"><label class="field"><span>Страна</span><input type="text" name="country" required maxlength="60"></label><label class="field"><span>Город / клуб</span><input type="text" name="club" maxlength="80"></label></div>
    <div class="two"><label class="field"><span>Вес, кг</span><input type="number" name="weight" min="30" max="200" step="0.1" required></label><label class="field"><span>Рекорд (В-П-Н)</span><input type="text" name="record" placeholder="5-1-0" maxlength="20"></label></div>
    <div class="two"><label class="field"><span>Телефон</span><input type="text" name="phone" maxlength="30" required></label><label class="field"><span>Email</span><input type="email" name="email" value="${esc(u.email || '')}" required></label></div>
    <label class="field"><span>О себе / достижения</span><textarea name="notes" maxlength="800"></textarea></label>
    <div class="err" id="e"></div><button class="btn block" type="submit">Отправить заявку</button></form>`);
  $('#af', m).onsubmit = async (e) => {
    e.preventDefault(); const f = e.target, btn = $('button[type=submit]', f); btn.disabled = true;
    try {
      const dup = await getDocs(query(collection(db, 'applications'), where('uid', '==', u.uid), where('tournamentId', '==', t.id)));
      if (dup.docs.some((d) => d.data().status !== 'rejected')) throw new Error('Вы уже подали заявку на этот турнир');
      const id = `${t.id}_${u.uid}`;
      await setDoc(doc(db, 'applications', id), {
        uid: u.uid, tournamentId: t.id, tournamentName: t.name, eventId: ev.id, eventTitle: ev.title, status: 'pending', createdAt: serverTimestamp(),
        name: f.name.value.trim(), country: f.country.value.trim(), club: f.club.value.trim(), weight: +f.weight.value, record: f.record.value.trim(),
        phone: f.phone.value.trim(), email: f.email.value.trim(), notes: f.notes.value.trim(),
      });
      m.close(); toast('Заявка отправлена. Статус — в разделе «Мои билеты»'); location.hash = '#/my';
    } catch (er) { $('#e', m).textContent = er.code === 'permission-denied' ? 'Заявка уже существует или приём закрыт' : er.message; btn.disabled = false; }
  };
}

/* ------------------------------------------------------------- bracket */
function bracketView([, tid]) {
  const subs = []; let t = null, ms = [];
  app.innerHTML = '<div class="container"><div class="empty">Загрузка…</div></div>';
  const draw = () => {
    if (!t) { app.innerHTML = '<div class="container"><div class="empty">Турнир не найден</div></div>'; return; }
    app.innerHTML = `<div class="container"><section class="section"><p><a class="mute" href="#/event/${t.eventId}">← к событию</a></p>
      <h2>${esc(t.name)} ${tourBadge(t)}</h2><p class="mute">${esc(t.weightClass || '')}</p>${bracketHTML(ms)}</section></div>`;
  };
  subs.push(watchDoc(doc(db, 'tournaments', tid), (x) => { t = x; draw(); }));
  subs.push(watch(collection(db, 'tournaments', tid, 'matches'), (l) => { ms = l; draw(); }));
  return () => unsubAll(subs);
}

/* ---------------------------------------------------------------- live */
function liveView([, eidParam]) {
  const subs = []; let viewer = null, tick = null, stream = null, eid = eidParam || null, state = null, matches = [], ev = null, useBackup = false;
  const pick = () => { if (!eid && liveStreams.length === 1) eid = liveStreams[0].id; };
  const stopViewer = () => { if (viewer) { viewer.stop(); viewer = null; } clearInterval(tick); unsubAll(subs); };

  const offline = () => {
    const nx = upcoming()[0];
    app.innerHTML = `<div class="container"><section class="section"><h2>Прямой эфир</h2>
      <div class="player"><div class="status"><div><h3>Сейчас трансляции нет</h3><p class="mute">${nx ? `Ближайшее событие: <b>${esc(nx.title)}</b> — ${fmtDateTime(nx.date)}` : 'Следите за анонсами'}</p></div></div></div>
      ${liveStreams.length > 1 ? '' : ''}</section></div>`;
  };
  const chooser = () => {
    app.innerHTML = `<div class="container"><section class="section"><h2>Прямой эфир</h2><div class="grid">${liveStreams.map((s) => {
      const e = eventsCache.find((x) => x.id === s.id); return `<a class="ev-card" href="#/live/${s.id}"><div class="ev-body" style="padding-top:18px"><span class="badge live">В эфире</span><h3 style="margin-top:10px">${esc(s.title || e?.title || s.id)}</h3></div></a>`; }).join('')}</div></section></div>`;
  };

  pick();
  if (!eid) { if (liveStreams.length > 1) chooser(); else offline(); return () => {}; }

  app.innerHTML = `<div class="container"><section class="section">
    <div class="row between" style="margin-bottom:14px"><h2 id="ltitle" style="margin:0">Прямой эфир</h2><span id="lbadge"></span></div>
    <div class="player" id="player"><video id="v" playsinline autoplay muted></video><div id="sc"></div><div class="ctrl" id="ctrl"></div><div class="status" id="st"><div><div class="spin"></div><b>Подключение…</b></div></div></div>
    <div class="row" style="margin-top:12px"><span class="mute small" id="pinfo"></span><span class="grow"></span>
      <label class="check small" style="margin:0"><input type="checkbox" id="relay" ${mobileUA() ? '' : 'checked'}> Помогать трансляции (ретранслировать другим зрителям)</label></div>
    <div id="below"></div></section></div>`;
  const v = $('#v'), st = $('#st'), ctrl = $('#ctrl');
  ctrl.innerHTML = '<button id="mute">🔇 Включить звук</button><button id="fs">⛶</button>';
  $('#mute').onclick = () => { v.muted = !v.muted; $('#mute').textContent = v.muted ? '🔇 Включить звук' : '🔊 Звук включён'; };
  $('#fs').onclick = () => { const p = $('#player'); (document.fullscreenElement ? document.exitFullscreen() : p.requestFullscreen && p.requestFullscreen()); };
  const setStatus = (html) => { st.innerHTML = html; st.classList.toggle('hide', !html); };

  const startP2P = async () => {
    try { await ensureAnon(); } catch (e) {
      setStatus(`<div><b>Нужен вход</b><p class="mute">Войдите в аккаунт, чтобы смотреть эфир.</p><button class="btn" id="li">Войти</button></div>`);
      $('#li').onclick = async () => { if (await openLogin()) { setStatus('<div><div class="spin"></div><b>Подключение…</b></div>'); startP2P(); } };
      return;
    }
    syncClock();
    if (viewer) viewer.stop();
    viewer = new Viewer(eid, {
      video: v, relay: $('#relay').checked, iceServers: stream?.iceServers,
      onState: (s) => {
        if (useBackup) return;
        if (s === 'live') { setStatus(''); v.play().catch(() => {}); }
        else if (s === 'waiting') setStatus('<div><div class="spin"></div><b>Ожидаем сигнал от студии…</b><p class="mute small">Как только оператор начнёт — картинка появится сама</p></div>');
        else setStatus('<div><div class="spin"></div><b>Подключение к потоку…</b></div>');
        updInfo();
      },
      onStats: updInfo,
    });
    viewer.start();
  };
  const updInfo = () => { const i = $('#pinfo'); if (i && viewer) i.textContent = viewer.state === 'live' ? `P2P · уровень ${viewer.depth}${viewer.downstream ? ` · раздаю ${viewer.downstream}` : ''}` : ''; };
  $('#relay').onchange = (e) => viewer && viewer.setRelay(e.target.checked);

  const showBackup = () => {
    const emb = embedFor(stream?.fallbackUrl); if (!emb) return;
    useBackup = true; if (viewer) { viewer.stop(); viewer = null; }
    const p = $('#player'); p.innerHTML = emb.type === 'iframe' ? `<iframe src="${esc(emb.src)}" allow="autoplay; fullscreen; picture-in-picture" allowfullscreen></iframe>` : `<video src="${esc(emb.src)}" controls autoplay playsinline></video>`;
    $('#pinfo').innerHTML = '<a href="" id="back2p">Вернуться к P2P-потоку</a>';
    $('#back2p').onclick = (e) => { e.preventDefault(); route(true); };
  };

  const below = () => {
    const live = matches.find((m) => m.status === 'live');
    const upn = matches.filter((m) => m.status === 'ready').sort((a, b) => a.order - b.order).slice(0, 5);
    $('#below').innerHTML = `${stream?.fallbackUrl ? '<div class="row" style="margin-top:14px"><button class="btn ghost sm" id="bk">Не грузится? Резервный канал</button></div>' : ''}
      ${upn.length ? `<h3 style="margin-top:28px">Следующие бои</h3><div class="list">${upn.map((m) => `<div class="item"><div class="grow"><b>${esc(m.a?.name)} — ${esc(m.b?.name)}</b><span class="mute small">${esc(m.tName || '')}</span></div><span class="badge">${m.cage ? 'Ринг ' + esc(m.cage) : 'ожидает'}</span></div>`).join('')}</div>` : ''}`;
    const bk = $('#bk'); if (bk) bk.onclick = showBackup;
  };

  // data
  subs.push(watchDoc(doc(db, 'streams', eid), (s) => {
    const wasLive = stream?.live; stream = s;
    $('#ltitle').textContent = s?.title || ev?.title || 'Прямой эфир';
    $('#lbadge').innerHTML = s?.live ? '<span class="badge live"><i class="live-dot" style="background:#fff"></i>В эфире</span>' : '<span class="badge">Эфир завершён</span>';
    if (s?.live && !wasLive) startP2P();
    if (!s?.live) { if (viewer) { viewer.stop(); viewer = null; } setStatus('<div><h3>Трансляция не идёт</h3><p class="mute">Эфир завершён или ещё не начался</p></div>'); }
    below();
  }));
  subs.push(watchDoc(doc(db, 'events', eid), (e) => { ev = e; }));
  subs.push(watchDoc(doc(db, 'eventState', eid), (s) => { state = s; $('#sc').innerHTML = scoreHTML(s); }));
  tick = setInterval(() => { const el = $('#sc'); if (el && state) el.innerHTML = scoreHTML(state); }, 250);
  const inner = [];
  subs.push(() => unsubAll(inner));
  subs.push(watch(query(collection(db, 'tournaments'), where('eventId', '==', eid), where('status', 'in', ['bracket', 'live', 'finished'])), (ts) => {
    unsubAll(inner); matches = [];
    ts.forEach((t) => inner.push(watch(collection(db, 'tournaments', t.id, 'matches'), (ms) => {
      matches = matches.filter((m) => m.tid !== t.id).concat(ms.map((m) => ({ ...m, tid: t.id, tName: t.name }))); below();
    })));
  }));
  return stopViewer;
}

/* ------------------------------------------------------------------ my */
function myView() {
  const subs = [];
  const draw = (tickets, apps) => {
    app.innerHTML = `<div class="container"><section class="section"><h2>Мои билеты</h2>
      ${tickets.length ? `<div class="tickets">${tickets.map((t) => `<div>${ticketHTML(t, eventsCache.find((e) => e.id === t.eventId))}<div class="row" style="margin-top:8px">
        ${t.status === 'valid' ? `<button class="btn sm ghost" data-png="${t.code}">Скачать PNG</button><button class="btn sm ghost" onclick="print()">Печать</button>` : ''}
        ${t.status === 'pending' ? `<button class="btn sm ghost" data-del="${t.code}">Отозвать заявку</button>` : ''}</div></div>`).join('')}</div>`
        : '<div class="empty">Билетов пока нет. <a href="#/events" style="color:var(--red2)">Выбрать событие</a></div>'}</section>
      ${apps.length ? `<section class="section"><h2>Мои заявки бойца</h2><div class="list">${apps.map((a) => `<div class="item"><div class="grow"><b>${esc(a.tournamentName)}</b><span class="mute small">${esc(a.eventTitle)} · ${esc(a.name)}</span></div>
        <span class="badge ${a.status === 'approved' ? 'ok' : a.status === 'rejected' ? 'bad' : 'warn'}">${a.status === 'approved' ? 'Принята' : a.status === 'rejected' ? 'Отклонена' : 'На рассмотрении'}</span></div>`).join('')}</div></section>` : ''}</div>`;
    $$('[data-png]').forEach((b) => (b.onclick = () => { const t = tickets.find((x) => x.code === b.dataset.png); downloadTicketPng(t, eventsCache.find((e) => e.id === t.eventId)); }));
    $$('[data-del]').forEach((b) => (b.onclick = async () => { if (await confirmBox('Отозвать заявку на билет?')) deleteDoc(doc(db, 'tickets', b.dataset.del)).then(() => toast('Отозвано')).catch((e) => toast(e.message, 'err')); }));
  };
  if (!session.user) {
    app.innerHTML = '<div class="container"><section class="section"><div class="empty"><p class="lead">Войдите, чтобы увидеть свои билеты</p><button class="btn" id="li">Войти</button></div></section></div>';
    $('#li').onclick = () => openLogin();
    const off = onSession(() => { if (session.user) { off(); route(true); } });
    return off;
  }
  let tk = [], ap = [];
  subs.push(watch(query(collection(db, 'tickets'), where('uid', '==', session.user.uid)), (l) => { tk = l.sort((a, b) => tsToMs(b.createdAt) - tsToMs(a.createdAt)); draw(tk, ap); }));
  subs.push(watch(query(collection(db, 'applications'), where('uid', '==', session.user.uid)), (l) => { ap = l; draw(tk, ap); }));
  return () => unsubAll(subs);
}

/* -------------------------------------------------------------- router */
const routes = [
  [/^#?\/?$/, home], [/^#\/events$/, eventsView], [/^#\/event\/([\w-]+)$/, eventView],
  [/^#\/bracket\/([\w-]+)$/, bracketView], [/^#\/live(?:\/([\w-]+))?$/, liveView], [/^#\/my$/, myView],
];
function route(soft) {
  const h = location.hash || '#/';
  cleanup.splice(0).forEach((f) => { try { f && f(); } catch (e) { console.error(e); } });
  renderHeader();
  for (const [re, fn] of routes) {
    const m = h.match(re);
    if (m) { const c = fn(m); cleanup.push(c); if (!soft) scrollTo(0, 0); return; }
  }
  app.innerHTML = '<div class="container"><div class="empty">Страница не найдена</div></div>';
}
addEventListener('hashchange', () => route(false));

onSession(() => { renderHeader(); if (/^#\/my/.test(location.hash)) route(true); });
subEvents(); subStreams();
$('#footer').innerHTML = '<div class="container"><span class="logo sm"></span><p style="margin-top:8px">© WFU · World Fighting Union</p></div>';
route(false);
