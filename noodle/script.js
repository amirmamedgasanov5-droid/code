(function () {
  var root = document.documentElement;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ---------- i18n ---------- */
  var RU = {
    nav_work: 'Работы', nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты',
    hero: 'Студия дизайна и разработки',
    lead: 'Проектируем интерфейсы в Figma и собираем их в коде. Продукты, сайты и приложения.',
    btn_start: 'Начать проект', btn_copy: 'Скопировать почту', btn_copied: 'Скопировано',
    more_x: 'Больше работ в X ↗', work_title: 'Избранные работы', work_sub: 'Концепты из нашей собственной практики.',
    concept: 'Концепт', w1: 'Банковское приложение', w2: 'Сайт', w3: 'Сайт-портфолио',
    srv_title: 'Что мы делаем', srv_sub: 'Четыре направления, сделанные аккуратно.',
    s1: 'Продукты', s2: 'Сайты', s3: 'Приложения', s4: 'Дизайн в Figma',
    s1d: 'Приложения и веб-продукты. Помогаем понять, что строить, затем проектируем и делаем.',
    s2d: 'Сайты для студий, компаний и людей. Быстрые, удобные в редактировании, без шаблонного вида.',
    s3d: 'Интерфейсы для iOS, Android и веба с понятной логикой и аккуратными деталями.',
    s4d: 'Дизайн интерфейсов, дизайн-системы и прототипы, с которыми справится любой разработчик.',
    pr_title: 'Как мы работаем', pr_sub: 'Четыре шага от первого сообщения до запуска.',
    p1: 'Бриф', p1d: 'Обсуждаем, что вам нужно и для кого, и согласуем план.',
    p2: 'Дизайн', p2d: 'Структура и интерфейс в Figma. Вы видите всё на раннем этапе.',
    p3: 'Разработка', p3d: 'Чистый код, который совпадает с макетом до пикселя.',
    p4: 'Запуск', p4d: 'Релиз, передача проекта и поддержка после запуска.',
    cta_title: 'Есть проект? Давайте поговорим.', cta_text: 'Расскажите, что вы создаёте. Обычно отвечаем в течение дня.',
    top: 'Наверх'
  };
  var EN = {};
  $$('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.textContent; });
  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}

  function splitWords(el, text) {
    el.textContent = '';
    var parts = text.split(' ');
    parts.forEach(function (word, i) {
      var w = document.createElement('span'); w.className = 'w';
      var s = document.createElement('span'); s.style.setProperty('--i', i); s.textContent = word;
      w.appendChild(s); el.appendChild(w);
      if (i < parts.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }
  function applyLang() {
    var d = lang === 'ru' ? RU : EN;
    $$('[data-i18n]').forEach(function (el) {
      var t = d[el.dataset.i18n]; if (t == null) return;
      if (el.hasAttribute('data-split')) splitWords(el, t); else el.textContent = t;
    });
    root.lang = lang;
    $('#lang').textContent = lang === 'ru' ? 'EN' : 'RU';
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
  }
  $('#lang').addEventListener('click', function () { lang = lang === 'ru' ? 'en' : 'ru'; applyLang(); });

  $('#theme').addEventListener('click', function () {
    root.dataset.theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    try { localStorage.setItem('noodle-theme', root.dataset.theme); } catch (e) {}
  });

  /* ---------- copy ---------- */
  $$('[data-copy]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var done = function () { btn.classList.add('done'); setTimeout(function () { btn.classList.remove('done'); }, 1600); };
      if (navigator.clipboard) navigator.clipboard.writeText(btn.dataset.copy).then(done, done);
      else { var t = document.createElement('textarea'); t.value = btn.dataset.copy; document.body.appendChild(t); t.select(); try { document.execCommand('copy'); } catch (e) {} t.remove(); done(); }
    });
  });

  /* ---------- nav border on scroll ---------- */
  var nav = $('.nav');
  addEventListener('scroll', function () { nav.classList.toggle('scrolled', scrollY > 8); }, { passive: true });

  /* ---------- reveal ---------- */
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { threshold: .12 });
  $$('.rv').forEach(function (el) { io.observe(el); });

  applyLang();
  requestAnimationFrame(function () { requestAnimationFrame(function () { document.body.classList.add('ready'); }); });
})();
