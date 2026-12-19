import { session, onSession, loginGoogle, loginEmail, registerEmail, resetPassword, authError } from './auth.js';
import { $, esc, toast, modal } from './util.js';

export function openLogin(msg) {
  return new Promise((resolve) => {
    let mode = 'in', done = false;
    const m = modal('', { onClose: () => { off(); if (!done) resolve(null); } });
    const finish = () => { done = true; resolve(session.user); m.close(); };
    const off = onSession(() => { if (session.user && !done) finish(); });
    const draw = () => {
      m.body.innerHTML = `<h2>${mode === 'in' ? 'Вход' : 'Регистрация'}</h2>
        ${msg ? `<p class="mute">${esc(msg)}</p>` : ''}
        <button class="btn dark block" id="g">Войти через Google</button>
        <p class="center mute small" style="margin:14px 0">или по email</p>
        <form id="f" novalidate>
          ${mode === 'up' ? '<label class="field"><span>Имя</span><input type="text" name="name" autocomplete="name" required></label>' : ''}
          <label class="field"><span>Email</span><input type="email" name="email" autocomplete="email" required></label>
          <label class="field"><span>Пароль</span><input type="password" name="pass" autocomplete="${mode === 'in' ? 'current-password' : 'new-password'}" minlength="6" required></label>
          <div class="err" id="e"></div>
          <button class="btn block" type="submit">${mode === 'in' ? 'Войти' : 'Создать аккаунт'}</button>
        </form>
        <p class="center small" style="margin:14px 0 0">${mode === 'in' ? '<a href="#" id="sw" class="mute">Нет аккаунта? Зарегистрироваться</a> · <a href="#" id="rs" class="mute">Забыли пароль?</a>' : '<a href="#" id="sw" class="mute">Уже есть аккаунт? Войти</a>'}</p>`;
      $('#g', m).onclick = async () => { try { await loginGoogle(); } catch (e) { $('#e', m).textContent = authError(e); } };
      $('#sw', m).onclick = (e) => { e.preventDefault(); mode = mode === 'in' ? 'up' : 'in'; draw(); };
      const rs = $('#rs', m); if (rs) rs.onclick = async (e) => {
        e.preventDefault(); const em = $('[name=email]', m).value.trim();
        if (!em) { $('#e', m).textContent = 'Введите email'; return; }
        try { await resetPassword(em); toast('Письмо для сброса пароля отправлено'); } catch (er) { $('#e', m).textContent = authError(er); }
      };
      $('#f', m).onsubmit = async (e) => {
        e.preventDefault(); const f = e.target, btn = $('button[type=submit]', f); $('#e', m).textContent = ''; btn.disabled = true;
        try {
          if (mode === 'in') await loginEmail(f.email.value.trim(), f.pass.value);
          else { await registerEmail(f.name.value.trim(), f.email.value.trim(), f.pass.value); toast('Аккаунт создан. Проверьте почту для подтверждения email'); }
        } catch (er) { $('#e', m).textContent = authError(er); btn.disabled = false; }
      };
    };
    draw();
  });
}
