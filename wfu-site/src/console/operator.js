import {
  db, collection, doc, setDoc, updateDoc, writeBatch, query, where, watch, watchDoc, serverTimestamp, audit, syncClock,
} from '../fb.js';
import { $, $$, esc, toast, unsubAll, fmtClock } from '../util.js';
import { METHODS, roundLabel } from '../bracket.js';
import { store, onStore, eventOptions, defaultEvent, commitResult } from './common.js';
import { elapsed, remaining } from '../score.js';

/** Scoreboard + fights control. Writes eventState/{eventId} (what viewers see) and match results. */
export default function operator(root) {
  let eid = defaultEvent(), tours = [], matches = [], state = null, cur = null, tick = null;
  const subs = [], inner = [], stateSub = [];
  syncClock();
  root.innerHTML = `<header><h1>Табло и бои</h1><select id="ev" style="width:auto;max-width:100%"></select></header>
    <div class="split"><div class="stack"><div class="opboard" id="board"></div><div id="ctl"></div></div><div><div class="panel-h"><h3>Бои</h3></div><div class="list" id="fights"></div></div></div>`;
  const stRef = () => doc(db, 'eventState', eid);

  const subscribe = () => {
    unsubAll(subs); unsubAll(inner); unsubAll(stateSub); matches = []; tours = [];
    if (!eid) { draw(); return; }
    stateSub.push(watchDoc(stRef(), (s) => { state = s; draw(); }));
    subs.push(watch(query(collection(db, 'tournaments'), where('eventId', '==', eid)), (ts) => {
      unsubAll(inner); matches = []; tours = ts;
      ts.forEach((t) => inner.push(watch(collection(db, 'tournaments', t.id, 'matches'), (ms) => {
        matches = matches.filter((m) => m.tid !== t.id).concat(ms.map((m) => ({ ...m, tid: t.id, tName: t.name, rounds: t.rounds }))); draw();
      })));
      draw();
    }));
  };

  const live = () => matches.find((m) => m.status === 'live');
  const matchLabel = (m) => roundLabel(m.round, m.rounds || Math.max(...matches.filter((x) => x.tid === m.tid).map((x) => x.round)));

  async function putOnAir(m) {
    const b = writeBatch(db);
    matches.filter((x) => x.status === 'live' && !(x.tid === m.tid && x.id === m.id)).forEach((x) => b.update(doc(db, 'tournaments', x.tid, 'matches', x.id), { status: 'ready' }));
    b.update(doc(db, 'tournaments', m.tid, 'matches', m.id), { status: 'live' });
    b.set(stRef(), {
      tournamentId: m.tid, matchId: m.id, aName: m.a.name, bName: m.b.name, roundLabel: `${m.tName} · ${matchLabel(m)}`, status: 'live', round: 1,
      timerRunning: false, timerBase: 0, timerStart: null, timerDuration: state?.timerDuration || 300, message: '', updatedAt: serverTimestamp(),
    });
    await b.commit(); audit('on_air', { tid: m.tid, id: m.id });
  }
  const patch = (p) => setDoc(stRef(), { ...p, updatedAt: serverTimestamp() }, { merge: true }).catch((e) => toast(e.message, 'err'));
  const startT = () => patch({ timerRunning: true, timerStart: serverTimestamp(), timerBase: elapsed(state) });
  const pauseT = () => patch({ timerRunning: false, timerBase: elapsed(state), timerStart: null });
  const resetT = () => patch({ timerRunning: false, timerBase: 0, timerStart: null });
  const nextRound = () => patch({ round: (state?.round || 1) + 1, timerRunning: false, timerBase: 0, timerStart: null });

  async function finish(side, method) {
    const m = live(); if (!m) return;
    try {
      await commitResult(m.tid, matches.filter((x) => x.tid === m.tid), m.id, side, method);
      await setDoc(stRef(), { status: 'idle', aName: '', bName: '', matchId: '', timerRunning: false, timerBase: 0, timerStart: null, message: '', result: { winner: side === 'a' ? m.a.name : m.b.name, method, at: Date.now() }, updatedAt: serverTimestamp() }, { merge: true });
      toast('Результат записан, победитель выходит в следующий круг');
    } catch (e) { toast(e.message, 'err'); }
  }

  const drawBoard = () => {
    const s = state; const m = live();
    const rem = remaining(s), run = s?.timerRunning;
    $('#board', root).innerHTML = s && s.status === 'live' && s.aName ? `<div class="rd">${esc(s.roundLabel || '')}</div><div class="names"><span class="a">${esc(s.aName)}</span><span class="vs">VS</span><span class="b">${esc(s.bName)}</span></div>
      <div class="clock ${run ? 'run' : ''} ${rem < 30 && run ? 'low' : ''}">${fmtClock(rem)}</div><div class="rd">Раунд ${s.round || 1}${s.message ? ' · ' + esc(s.message) : ''}</div>`
      : '<div class="rd" style="padding:40px 0">Бой не выбран. Выберите бой справа и нажмите «В эфир».</div>';
  };
  const draw = () => {
    $('#ev', root).innerHTML = eventOptions(eid, { skipFinished: false });
    drawBoard();
    const m = live(), s = state;
    $('#ctl', root).innerHTML = m && s && s.status === 'live' ? `
      <div class="card"><div class="bigbtns"><button class="btn green" id="go">${s.timerRunning ? '⏸ Пауза' : '▶ Старт'}</button><button class="btn dark" id="rs">⟲ Сброс таймера</button><button class="btn dark" id="nr">Следующий раунд ⏭</button></div>
        <div class="two" style="margin-top:14px"><label class="field" style="margin:0"><span>Длительность раунда</span><select id="dur">${[[180, '3 мин'], [300, '5 мин'], [420, '7 мин'], [600, '10 мин'], [900, '15 мин']].map(([v, l]) => `<option value="${v}" ${(s.timerDuration || 300) === v ? 'selected' : ''}>${l}</option>`).join('')}</select></label>
        <label class="field" style="margin:0"><span>Сообщение на экране</span><input type="text" id="msg" maxlength="40" value="${esc(s.message || '')}" placeholder="Перерыв, пауза…"></label></div></div>
      <div class="card"><h3>Результат боя</h3><label class="field"><span>Способ победы</span><select id="meth">${Object.entries(METHODS).filter(([k]) => k !== 'BYE').map(([k, v]) => `<option value="${k}" ${k === 'DEC' ? 'selected' : ''}>${v}</option>`).join('')}</select></label>
        <div class="win-btns"><button class="btn" data-w="a">Победил<br>${esc(m.a.name)}</button><button class="btn" data-w="b">Победил<br>${esc(m.b.name)}</button></div>
        <button class="btn ghost block" id="off" style="margin-top:10px">Снять бой с эфира (без результата)</button></div>`
      : `<div class="card"><p class="mute" style="margin:0">Табло пусто. Зрители видят только видео${s?.result ? `<br>Последний результат: <b>${esc(s.result.winner)}</b> (${esc(METHODS[s.result.method] || s.result.method)})` : ''}.</p></div>`;
    const g = $('#go', root); if (g) {
      g.onclick = () => (state.timerRunning ? pauseT() : startT()); $('#rs', root).onclick = resetT; $('#nr', root).onclick = nextRound;
      $('#dur', root).onchange = (e) => patch({ timerDuration: +e.target.value });
      $('#msg', root).onchange = (e) => patch({ message: e.target.value.trim() });
      $$('[data-w]', root).forEach((b) => (b.onclick = () => finish(b.dataset.w, $('#meth', root).value)));
      $('#off', root).onclick = async () => {
        const b = writeBatch(db); b.update(doc(db, 'tournaments', m.tid, 'matches', m.id), { status: 'ready' });
        b.set(stRef(), { status: 'idle', aName: '', bName: '', matchId: '', timerRunning: false, timerBase: 0, timerStart: null, updatedAt: serverTimestamp() }, { merge: true }); await b.commit();
      };
    }
    const q = matches.filter((x) => x.status === 'ready' || x.status === 'live').sort((a, b) => (a.cage || '').localeCompare(b.cage || '') || a.order - b.order);
    const done = matches.filter((x) => x.status === 'done' && x.method !== 'BYE').sort((a, b) => b.order - a.order).slice(0, 5);
    $('#fights', root).innerHTML = (q.length ? q.map((x) => `<div class="item ${x.status === 'live' ? 'sel' : ''}"><div class="grow"><b>${esc(x.a.name)} — ${esc(x.b.name)}</b><span class="mute small">${esc(x.tName)} · ${esc(matchLabel(x))}${x.cage ? ' · ринг ' + esc(x.cage) : ''}</span></div>
      ${x.status === 'live' ? '<span class="badge live">в эфире</span>' : `<button class="btn sm" data-air="${x.tid}|${x.id}">В эфир</button>`}</div>`).join('') : '<div class="empty">Нет боёв, готовых к проведению. Сформируйте сетку в разделе «Турниры».</div>')
      + (done.length ? `<h3 style="margin-top:20px">Последние результаты</h3>` + done.map((x) => `<div class="item"><div class="grow"><b>${esc(x[x.winner].name)}</b><span class="mute small">${esc(x.a.name)} — ${esc(x.b.name)} · ${esc(METHODS[x.method] || x.method)}</span></div></div>`).join('') : '');
    $$('[data-air]', root).forEach((b) => (b.onclick = () => { const [tid, id] = b.dataset.air.split('|'); putOnAir(matches.find((x) => x.tid === tid && x.id === id)).catch((e) => toast(e.message, 'err')); }));
  };
  $('#ev', root).onchange = (e) => { eid = e.target.value; subscribe(); };
  const off = onStore(() => { if (!eid) eid = defaultEvent(); $('#ev', root).innerHTML = eventOptions(eid); if (!subs.length) subscribe(); });
  tick = setInterval(() => { if (state?.status === 'live') drawBoard(); }, 250);
  return () => { off(); clearInterval(tick); unsubAll(subs); unsubAll(inner); unsubAll(stateSub); };
}
