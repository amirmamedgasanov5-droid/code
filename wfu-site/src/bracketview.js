import { groupByRound, roundLabel, champion, METHODS } from './bracket.js';
import { esc } from './util.js';

export function bracketHTML(matches, opts = {}) {
  const map = Object.fromEntries(matches.map((m) => [m.id, m]));
  if (!matches.length) return '<div class="empty">Сетка ещё не сформирована</div>';
  const rounds = groupByRound(map);
  const total = rounds.length;
  const c = champion(map);
  return `<div class="bracket-scroll"><div class="bracket">${rounds.map((ms, i) => `<div class="b-round"><h4>${esc(roundLabel(i + 1, total))}</h4><div class="b-list">${ms.map((m) => {
    const slot = (s) => { const f = m[s]; const w = m.winner; return `<div class="b-slot ${!f ? 'tbd' : ''} ${w === s ? 'win' : w ? 'lose' : ''}">${f ? `<b>${esc(f.name)}</b><small>${esc(f.country || '')}</small>` : (m.round === 1 ? 'Свободно' : 'Ожидается')}</div>`; };
    return `<div class="b-match ${m.status} ${opts.click ? 'click' : ''}" data-mid="${m.id}">${slot('a')}${slot('b')}${m.winner || m.status === 'live' || m.cage ? `<div class="b-info"><span>${m.status === 'live' ? '● в эфире' : m.method ? esc(m.method === 'BYE' ? 'без боя' : METHODS[m.method] || m.method) : ''}</span><span>${esc(m.cage ? 'Ринг ' + m.cage : '')}</span></div>` : ''}</div>`;
  }).join('')}</div></div>`).join('')}</div></div>${c ? `<div class="champ"><small class="mute">ЧЕМПИОН ТУРНИРА</small><b>${esc(c.name)}</b>${esc(c.country || '')}</div>` : ''}`;
}
