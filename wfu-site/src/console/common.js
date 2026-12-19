import { db, collection, doc, watch, writeBatch, setDoc, updateDoc, serverTimestamp, audit } from '../fb.js';
import { esc, fmtDate } from '../util.js';
import { applyResult, clearResult, champion, refreshStatuses, roundLabel } from '../bracket.js';

export const store = { events: [], tours: [], ready: false };
const subs = new Set();
const emit = () => subs.forEach((f) => { try { f(store); } catch (e) { console.error(e); } });
let started = false;
export function initStore() {
  if (started) return; started = true;
  watch(collection(db, 'events'), (l) => { store.events = l.sort((a, b) => (b.date || 0) - (a.date || 0)); store.ready = true; emit(); });
  watch(collection(db, 'tournaments'), (l) => { store.tours = l; emit(); });
}
export function onStore(fn) { subs.add(fn); if (store.ready) fn(store); return () => subs.delete(fn); }
export const evById = (id) => store.events.find((e) => e.id === id);
export const evTitle = (id) => evById(id)?.title || id || '—';
export const tourById = (id) => store.tours.find((t) => t.id === id);
export const newId = (c) => doc(collection(db, c)).id;

export function eventOptions(selected, { all = false, allLabel = 'Все события', skipFinished = false } = {}) {
  const l = store.events.filter((e) => !skipFinished || e.status !== 'finished');
  return (all ? `<option value="">${esc(allLabel)}</option>` : '') + l.map((e) => `<option value="${e.id}" ${e.id === selected ? 'selected' : ''}>${esc(e.title)} · ${fmtDate(e.date)}</option>`).join('');
}
export function defaultEvent() {
  return (store.events.find((e) => e.status === 'live') || store.events.filter((e) => e.status !== 'finished').sort((a, b) => (a.date || 0) - (b.date || 0))[0] || store.events[0])?.id || '';
}

export const TOUR_STATUS = { draft: 'Черновик', registration: 'Приём заявок', bracket: 'Сетка готова', live: 'Идёт', finished: 'Завершён' };
export const EVENT_STATUS = { draft: 'Черновик', published: 'Опубликовано', live: 'Идёт сейчас', finished: 'Завершено' };

/** Apply a fight result (or undo it) for the whole bracket and persist the changed matches. */
export async function commitResult(tid, matchesArr, id, side, method) {
  const map = Object.fromEntries(matchesArr.map((m) => [m.id, JSON.parse(JSON.stringify(m))]));
  const changed = side ? applyResult(map, id, side, method) : clearResult(map, id);
  const b = writeBatch(db);
  const clean = (m) => { const { id: _i, ...rest } = m; return rest; };
  changed.forEach((cid) => b.set(doc(db, 'tournaments', tid, 'matches', cid), clean(map[cid])));
  const ch = champion(map);
  const rounds = Math.max(...Object.values(map).map((m) => m.round));
  const anyDone = Object.values(map).some((m) => m.winner && m.method !== 'BYE');
  const patch = ch ? { status: 'finished', championName: ch.name, championId: ch.id } : anyDone ? { status: 'live', championName: '', championId: '' } : {};
  if (Object.keys(patch).length) b.update(doc(db, 'tournaments', tid), patch);
  await b.commit();
  audit(side ? 'result' : 'result_undo', { tid, id, side, method });
  return { map, rounds, champion: ch };
}
export { roundLabel, refreshStatuses };
