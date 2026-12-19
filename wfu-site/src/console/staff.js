import { db, collection, doc, setDoc, deleteDoc, watch, serverTimestamp, audit } from '../fb.js';
import { $, $$, esc, toast, confirmBox } from '../util.js';
import { session, ROLE_LABEL } from '../auth.js';
import { OWNER_EMAIL } from '../fb.js';

export default function staff(root) {
  let list = [];
  root.innerHTML = `<header><h1>Персонал и доступ</h1></header>
    <div class="card" style="margin-bottom:20px"><h3>Добавить сотрудника</h3><form id="f" class="row" style="align-items:flex-end">
      <label class="field" style="margin:0;flex:2;min-width:220px"><span>Email (Google-аккаунт или подтверждённая почта)</span><input type="email" name="email" required></label>
      <label class="field" style="margin:0;flex:1;min-width:140px"><span>Имя</span><input type="text" name="name"></label>
      <label class="field" style="margin:0"><span>Роль</span><select name="role"><option value="operator">Оператор</option><option value="checker">Контролёр</option>${session.isOwner ? '<option value="admin">Администратор</option>' : ''}</select></label>
      <button class="btn" type="submit">Добавить</button></form>
      <p class="mute small" style="margin:10px 0 0">Оператор — табло, бои, эфир. Контролёр — только проверка билетов. Администратор — всё; назначать администраторов может только владелец.</p></div>
    <div id="list"></div>`;
  const draw = () => {
    $('#list', root).innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>Email</th><th>Имя</th><th>Роль</th><th></th></tr></thead><tbody>
      <tr><td><b>${esc(OWNER_EMAIL)}</b></td><td>Владелец</td><td><span class="badge live">Владелец · всё</span></td><td></td></tr>
      ${list.map((s) => `<tr><td>${esc(s.id)}</td><td>${esc(s.name || '')}</td><td><span class="badge ${s.role === 'admin' ? 'bad' : 'blue'}">${esc(ROLE_LABEL[s.role] || s.role)}</span></td>
      <td><div class="acts">${s.role === 'admin' && !session.isOwner ? '' : `<button class="btn sm danger" data-rm="${esc(s.id)}">Убрать доступ</button>`}</div></td></tr>`).join('')}</tbody></table></div>`;
    $$('[data-rm]', root).forEach((b) => (b.onclick = async () => { if (await confirmBox(`Убрать доступ у ${b.dataset.rm}?`, 'Убрать')) deleteDoc(doc(db, 'staff', b.dataset.rm)).then(() => { toast('Доступ закрыт'); audit('staff_remove', { email: b.dataset.rm }); }).catch((e) => toast(e.message, 'err')); }));
  };
  $('#f', root).onsubmit = async (e) => {
    e.preventDefault(); const f = e.target; const email = f.email.value.trim().toLowerCase();
    if (email === OWNER_EMAIL) return toast('Это владелец — доступ уже полный', 'err');
    try { await setDoc(doc(db, 'staff', email), { role: f.role.value, name: f.name.value.trim(), addedBy: session.user.email, createdAt: serverTimestamp() }); toast('Добавлено'); audit('staff_add', { email, role: f.role.value }); f.reset(); }
    catch (er) { toast(er.code === 'permission-denied' ? 'Недостаточно прав для этой роли' : er.message, 'err'); }
  };
  const off = watch(collection(db, 'staff'), (l) => { list = l.sort((a, b) => a.id.localeCompare(b.id)); draw(); });
  return off;
}
