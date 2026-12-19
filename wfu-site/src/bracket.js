// Single-elimination bracket logic (pure functions, no Firebase).
export const METHODS = {
  KO: 'Нокаут', TKO: 'Технический нокаут', SUB: 'Сабмишн', DEC: 'Решение судей',
  DQ: 'Дисквалификация', WO: 'Неявка', BYE: 'Проход без боя',
};

export const nextPow2 = (n) => { let p = 1; while (p < n) p <<= 1; return p; };

export function seedOrder(size) {
  let order = [1, 2];
  while (order.length < size) {
    const n = order.length * 2;
    order = order.flatMap((s) => [s, n + 1 - s]);
  }
  return order.slice(0, size);
}

export const matchId = (round, idx) => `r${round}_${idx}`;
export const totalRounds = (size) => Math.log2(size);

export function roundLabel(round, rounds) {
  const left = rounds - round;
  if (left === 0) return 'Финал';
  if (left === 1) return 'Полуфинал';
  if (left === 2) return 'Четвертьфинал';
  return `1/${2 ** left} финала`;
}

const fighterRef = (f) => (f ? { id: f.id, name: f.name, country: f.country || '', club: f.club || '' } : null);

/** fighters ordered by seed (1st = top seed). Returns array of match objects keyed by id. */
export function buildBracket(fighters) {
  const n = fighters.length;
  if (n < 2) throw new Error('Нужно минимум 2 бойца');
  const size = nextPow2(n);
  const rounds = totalRounds(size);
  const order = seedOrder(size);
  const slots = order.map((s) => fighterRef(fighters[s - 1]));
  const map = {};
  for (let r = 1; r <= rounds; r++) {
    const count = size / 2 ** r;
    for (let i = 0; i < count; i++) {
      map[matchId(r, i)] = {
        id: matchId(r, i), round: r, idx: i, a: null, b: null,
        winner: null, method: null, status: 'pending', cage: '', order: r * 1000 + i,
      };
    }
  }
  for (let i = 0; i < size / 2; i++) {
    const m = map[matchId(1, i)];
    m.a = slots[2 * i]; m.b = slots[2 * i + 1];
  }
  // byes
  for (let i = 0; i < size / 2; i++) {
    const m = map[matchId(1, i)];
    if (m.a && !m.b) applyResult(map, m.id, 'a', 'BYE');
    else if (!m.a && m.b) applyResult(map, m.id, 'b', 'BYE');
  }
  refreshStatuses(map);
  return { matches: map, size, rounds };
}

export function refreshStatuses(map) {
  for (const m of Object.values(map)) {
    if (m.winner) { m.status = 'done'; continue; }
    if (m.status === 'live') continue;
    m.status = m.a && m.b ? 'ready' : 'pending';
  }
}

const roundsOf = (map) => Math.max(...Object.values(map).map((m) => m.round));

/** Sets winner and advances them. Mutates map; returns ids of changed matches. */
export function applyResult(map, id, side, method) {
  const m = map[id];
  if (!m) throw new Error('Нет такого боя: ' + id);
  if (side !== 'a' && side !== 'b') throw new Error('side must be a|b');
  if (!m[side]) throw new Error('Некому побеждать');
  const changed = new Set([id]);
  m.winner = side; m.method = method || 'DEC'; m.status = 'done';
  const rounds = roundsOf(map);
  if (m.round < rounds) {
    const next = map[matchId(m.round + 1, Math.floor(m.idx / 2))];
    const slot = m.idx % 2 === 0 ? 'a' : 'b';
    next[slot] = fighterRef(m[side]);
    if (next.winner) { // result of next fight is invalid now
      next.winner = null; next.method = null; next.status = 'pending';
      clearDownstream(map, next, changed);
    }
    changed.add(next.id);
  }
  refreshStatuses(map);
  return [...changed];
}

function clearDownstream(map, m, changed) {
  const rounds = roundsOf(map);
  if (m.round >= rounds) return;
  const next = map[matchId(m.round + 1, Math.floor(m.idx / 2))];
  const slot = m.idx % 2 === 0 ? 'a' : 'b';
  next[slot] = null; changed.add(next.id);
  if (next.winner) { next.winner = null; next.method = null; next.status = 'pending'; clearDownstream(map, next, changed); }
}

/** Undo result. Allowed only while the next fight is not decided. */
export function clearResult(map, id) {
  const m = map[id];
  if (!m || !m.winner) return [];
  if (m.method === 'BYE') throw new Error('Проход без боя отменить нельзя');
  const changed = new Set([id]);
  const rounds = roundsOf(map);
  if (m.round < rounds) {
    const next = map[matchId(m.round + 1, Math.floor(m.idx / 2))];
    if (next.winner) throw new Error('Сначала отмените результат следующего боя');
    if (next.status === 'live') throw new Error('Следующий бой уже идёт');
    next[m.idx % 2 === 0 ? 'a' : 'b'] = null; changed.add(next.id);
  }
  m.winner = null; m.method = null; m.status = 'pending';
  refreshStatuses(map);
  return [...changed];
}

export function champion(map) {
  const r = roundsOf(map);
  const f = map[matchId(r, 0)];
  return f && f.winner ? f[f.winner] : null;
}

export function groupByRound(map) {
  const rounds = roundsOf(map);
  const out = [];
  for (let r = 1; r <= rounds; r++) {
    out.push(Object.values(map).filter((m) => m.round === r).sort((x, y) => x.idx - y.idx));
  }
  return out;
}

export function shuffle(arr, rnd = Math.random) {
  const a = arr.slice();
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rnd() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
  return a;
}
