import { db, collection, query, orderBy, limit, watch } from '../fb.js';
import { $, esc, fmtDateTime, tsToMs } from '../util.js';

export default function auditLog(root) {
  root.innerHTML = '<header><h1>Журнал действий</h1></header><div id="l"></div>';
  return watch(query(collection(db, 'audit'), orderBy('ts', 'desc'), limit(150)), (l) => {
    $('#l', root).innerHTML = l.length ? `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>Время</th><th>Кто</th><th>Действие</th><th>Детали</th></tr></thead><tbody>${l.map((a) => `<tr><td class="small">${fmtDateTime(tsToMs(a.ts))}</td><td class="small">${esc(a.by)}</td><td><b>${esc(a.action)}</b></td><td class="mono small mute">${esc(JSON.stringify(a.data || {}))}</td></tr>`).join('')}</tbody></table></div>` : '<div class="empty">Пока пусто</div>';
  });
}
