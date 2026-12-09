(function () {
  var root = document.documentElement;
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var fine = matchMedia('(hover:hover)').matches;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ---------- i18n ---------- */
  var RU = {
    nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты', status: 'Открыты для проектов',
    btn_tg: 'Telegram', btn_start: 'Начать проект', btn_copy: 'Скопировать почту', btn_copied: 'Скопировано',
    hero: 'Студия дизайна и разработки цифровых продуктов',
    lead: 'Создаём <b>продукты, сайты и приложения</b>. Проектируем в <b>Figma</b>, пишем чистый код и запускаем.',
    kicker: 'Что мы делаем',
    s1: 'Продукты', s2: 'Сайты', s3: 'Приложения', s4: 'Дизайн в Figma',
    s2d: 'Лендинги, портфолио и сайты компаний. Подвигайте мышью по карточке.',
    s3d: 'Интерфейсы веб и мобильных приложений. Попробуйте переключатели.',
    s4d: 'Интерфейсы, дизайн-системы и прототипы. Потяните фреймы.',
    app_title: 'Настройки', app_a: 'Уведомления', app_b: 'Тёмная тема', app_c: 'Вибро', app_d: 'Громкость',
    fig_btn: 'Начать',
    process_d: 'Четыре шага от первого сообщения до запуска.',
    p1: 'Бриф', p2: 'Дизайн', p3: 'Разработка', p4: 'Запуск',
    cta_title: 'Обсудим ваш проект', cta_text: 'Расскажите, что вы создаёте. Отвечаем в течение дня.',
    mail: 'Почта', top: 'Наверх'
  };
  var STEPS = {
    en: [
      ['Brief', 'We discuss the goal, audience and scope, then agree on a plan and timeline.', ['Goals', 'Audience', 'Scope', 'Timeline']],
      ['Design', 'Structure and interface in Figma, with review rounds until it feels right.', ['Wireframes', 'UI design', 'Prototype', 'Design system']],
      ['Build', 'Clean, fast code that matches the design to the pixel.', ['HTML & CSS', 'JavaScript', 'Responsive', 'Animations']],
      ['Launch', 'Release, handover and support after the launch.', ['Testing', 'Release', 'Handover', 'Support']]
    ],
    ru: [
      ['Бриф', 'Обсуждаем цель, аудиторию и объём работ, затем согласуем план и сроки.', ['Цели', 'Аудитория', 'Объём', 'Сроки']],
      ['Дизайн', 'Структура и интерфейс в Figma, с правками, пока всё не станет идеально.', ['Прототип', 'UI-дизайн', 'Анимация', 'Дизайн-система']],
      ['Разработка', 'Чистый быстрый код, точно как в макете.', ['HTML и CSS', 'JavaScript', 'Адаптив', 'Анимации']],
      ['Запуск', 'Релиз, передача проекта и поддержка после запуска.', ['Тесты', 'Релиз', 'Передача', 'Поддержка']]
    ]
  };
  var EN = {};
  $$('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.hasAttribute('data-html') ? el.innerHTML : el.textContent; });
  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}

  function splitWords(el, text) {
    el.textContent = '';
    text.split(' ').forEach(function (word, i, arr) {
      var w = document.createElement('span'); w.className = 'w';
      var s = document.createElement('span'); s.style.setProperty('--i', i); s.textContent = word;
      w.appendChild(s); el.appendChild(w);
      if (i < arr.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }
  function applyLang() {
    var d = lang === 'ru' ? RU : EN;
    $$('[data-i18n]').forEach(function (el) {
      var t = d[el.dataset.i18n];
      if (el.hasAttribute('data-split')) splitWords(el, t);
      else if (el.hasAttribute('data-html')) el.innerHTML = t;
      else el.textContent = t;
    });
    root.lang = lang;
    $('#lang').textContent = lang === 'ru' ? 'EN' : 'RU';
    renderStep(false);
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
  }
  $('#lang').addEventListener('click', function () { lang = lang === 'ru' ? 'en' : 'ru'; applyLang(); });

  /* ---------- theme ---------- */
  $('#theme').addEventListener('click', function (e) {
    var next = root.dataset.theme === 'dark' ? 'light' : 'dark';
    var apply = function () { root.dataset.theme = next; try { localStorage.setItem('noodle-theme', next); } catch (er) {} };
    if (!document.startViewTransition || reduce) return apply();
    var x = e.clientX, y = e.clientY, r = Math.hypot(Math.max(x, innerWidth - x), Math.max(y, innerHeight - y));
    document.startViewTransition(apply).ready.then(function () {
      root.animate({ clipPath: ['circle(0px at ' + x + 'px ' + y + 'px)', 'circle(' + r + 'px at ' + x + 'px ' + y + 'px)'] },
        { duration: 800, easing: 'cubic-bezier(.16,1,.3,1)', pseudoElement: '::view-transition-new(root)' });
    });
  });

  /* ---------- copy ---------- */
  $$('[data-copy]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var done = function () { btn.classList.add('done'); setTimeout(function () { btn.classList.remove('done'); }, 1600); };
      if (navigator.clipboard) navigator.clipboard.writeText(btn.dataset.copy).then(done, done);
      else { var t = document.createElement('textarea'); t.value = btn.dataset.copy; document.body.appendChild(t); t.select(); try { document.execCommand('copy'); } catch (e) {} t.remove(); done(); }
    });
  });

  /* ---------- reveal ---------- */
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { threshold: .12 });
  $$('.reveal').forEach(function (el) { io.observe(el); });

  /* ---------- dot grid hero background ---------- */
  var cv = $('#dots'), ctx = cv.getContext('2d'), W = 0, H = 0, dpr = Math.min(devicePixelRatio || 1, 2);
  var mx = -999, my = -999, STEP = 22;
  function sizeCanvas() {
    var r = cv.parentNode.getBoundingClientRect(); W = r.width; H = r.height;
    cv.width = W * dpr; cv.height = H * dpr; ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  }
  function drawDots(t) {
    ctx.clearRect(0, 0, W, H);
    var rgb = getComputedStyle(root).getPropertyValue('--dot').trim() || '0,0,0';
    var cx = W / 2, rect = cv.getBoundingClientRect();
    var px = mx - rect.left, py = my - rect.top;
    for (var x = STEP / 2; x < W; x += STEP) {
      // dots live on the sides, fading toward the centre and the bottom
      var side = Math.min(1, Math.max(0, (Math.abs(x - cx) - W * .18) / (W * .2)));
      if (side <= 0) continue;
      for (var y = STEP / 2; y < H * .8; y += STEP) {
        var fy = 1 - y / (H * .8);
        var d = Math.hypot(x - px, y - py), near = Math.max(0, 1 - d / 140);
        var wave = reduce ? 0 : (Math.sin(x * .02 + y * .02 + t / 1200) + 1) * .5;
        var a = side * fy * (.14 + wave * .1) + near * .5;
        var r = 1 + near * 2.2;
        ctx.fillStyle = 'rgba(' + rgb + ',' + Math.min(a, .8) + ')';
        ctx.beginPath(); ctx.arc(x, y, r, 0, 6.283); ctx.fill();
      }
    }
  }
  sizeCanvas(); addEventListener('resize', sizeCanvas);
  addEventListener('mousemove', function (e) { mx = e.clientX; my = e.clientY; });
  var heroEl = $('.hero'), heroVisible = true;
  new IntersectionObserver(function (e) { heroVisible = e[0].isIntersecting; }).observe(heroEl);
  (function loop(t) { if (heroVisible) drawDots(t); requestAnimationFrame(loop); })(0);

  /* ---------- website demo: page scrolls with the mouse ---------- */
  var web = $('#card-web'), page = $('#page'), view = $('.view', web);
  var wy = 0, wTarget = 0, wHover = false;
  web.addEventListener('mouseenter', function () { wHover = true; });
  web.addEventListener('mouseleave', function () { wHover = false; });
  web.addEventListener('mousemove', function (e) {
    var r = web.getBoundingClientRect(); wTarget = Math.max(0, Math.min(1, (e.clientY - r.top) / (r.height * .7)));
  });
  (function webLoop(t) {
    var max = Math.max(0, page.scrollHeight - view.clientHeight);
    var target = wHover ? wTarget : (reduce ? 0 : (Math.sin(t / 2400) + 1) / 2);
    wy += (target - wy) * .08;
    page.style.transform = 'translateY(' + (-wy * max) + 'px)';
    requestAnimationFrame(webLoop);
  })(0);

  /* ---------- app demo ---------- */
  $$('.sw').forEach(function (s) {
    s.addEventListener('click', function () {
      var on = s.classList.toggle('is-on'); s.setAttribute('aria-checked', on);
      if (s.id === 'sw-dark') $('#phone').classList.toggle('dark', on);
    });
  });
  var vol = $('#vol'), volOut = $('#vol-out');
  function syncVol() { vol.style.setProperty('--v', vol.value + '%'); volOut.textContent = vol.value; }
  vol.addEventListener('input', syncVol); syncVol();

  /* ---------- figma demo: draggable frames ---------- */
  var stage = $('#stage-fig'), frames = $$('.frame', stage);
  var INIT = [[.1, .18], [.52, .62], [.5, .12]];
  function place(f, px, py) {
    var sr = stage.getBoundingClientRect();
    px = Math.max(8, Math.min(sr.width - f.offsetWidth - 8, px));
    py = Math.max(24, Math.min(sr.height - f.offsetHeight - 8, py));
    f._x = px; f._y = py; f.style.transform = 'translate(' + px + 'px,' + py + 'px)';
  }
  function layout() {
    var sr = stage.getBoundingClientRect();
    frames.forEach(function (f, i) {
      if (f._x == null) place(f, sr.width * INIT[i][0], sr.height * INIT[i][1]); else place(f, f._x, f._y);
    });
  }
  frames.forEach(function (f) {
    f.addEventListener('pointerdown', function (e) {
      f.setPointerCapture(e.pointerId); f.classList.add('drag');
      var ox = e.clientX - f._x, oy = e.clientY - f._y;
      frames.forEach(function (o) { o.style.zIndex = 1; }); f.style.zIndex = 5;
      var move = function (ev) { place(f, ev.clientX - ox, ev.clientY - oy); };
      var up = function () { f.classList.remove('drag'); f.removeEventListener('pointermove', move); f.removeEventListener('pointerup', up); f.removeEventListener('pointercancel', up); };
      f.addEventListener('pointermove', move); f.addEventListener('pointerup', up); f.addEventListener('pointercancel', up);
    });
  });
  addEventListener('resize', layout);

  /* ---------- process tabs ---------- */
  var stepBtns = $$('.step'), segs = $$('.prog i'), idx = 0, timer = null, DUR = 4200;
  function renderStep(animate) {
    var s = STEPS[lang][idx], pin = $('#panel-in');
    var fill = function () {
      $('#panel-title').textContent = s[0]; $('#panel-text').textContent = s[1];
      $('#panel-chips').innerHTML = s[2].map(function (c) { return '<span>' + c + '</span>'; }).join('');
      pin.classList.remove('swap-out');
    };
    stepBtns.forEach(function (b, i) { b.classList.toggle('is-active', i === idx); b.setAttribute('aria-selected', i === idx); });
    segs.forEach(function (sg, i) {
      sg.className = i < idx ? 'done' : '';
      sg.style.setProperty('--dur', DUR + 'ms');
    });
    void segs[idx].offsetWidth; segs[idx].classList.add('run');
    if (animate && !reduce) { pin.classList.add('swap-out'); setTimeout(fill, 220); } else fill();
  }
  function go(i, animate) { idx = i; renderStep(animate); schedule(); }
  function schedule() { clearTimeout(timer); timer = setTimeout(function () { go((idx + 1) % 4, true); }, DUR); }
  stepBtns.forEach(function (b, i) { b.addEventListener('click', function () { go(i, true); }); });
  var procCard = $('#process');
  new IntersectionObserver(function (e) { if (e[0].isIntersecting) schedule(); else clearTimeout(timer); }, { threshold: .3 }).observe(procCard);

  /* ---------- start ---------- */
  applyLang();
  layout();
  requestAnimationFrame(function () { requestAnimationFrame(function () { document.body.classList.add('ready'); }); });
})();
