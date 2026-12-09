(function () {
  var root = document.documentElement;

  /* ---------- i18n ---------- */
  var RU = {
    nav_work: 'Работы', nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты',
    hero: 'Noodle — студия, которая проектирует и создаёт продукты, сайты и приложения.',
    m1: 'Направления', m1v: 'Продукты, веб, мобайл',
    m2: 'Инструменты', m2v: 'Figma, HTML, CSS, JavaScript',
    m3: 'Статус', m3v: 'Открыты для новых проектов',
    m4: 'Местное время',
    s1: 'Продукты', s1d: 'От первой идеи до рабочего продукта.',
    s2: 'Сайты', s2d: 'Лендинги, портфолио и сайты компаний.',
    s3: 'Приложения', s3d: 'Интерфейсы веб и мобильных приложений.',
    s4: 'Дизайн в Figma', s4d: 'Интерфейсы, дизайн-системы и прототипы.',
    p1: 'Бриф', p1d: 'Обсуждаем цель, аудиторию и объём работ.',
    p2: 'Дизайн', p2d: 'Структура и интерфейс в Figma, с правками.',
    p3: 'Разработка', p3d: 'Чистый быстрый код, точно как в макете.',
    p4: 'Запуск', p4d: 'Релиз, передача проекта и поддержка.',
    mail: 'Почта', btn_copy: 'Скопировать почту', btn_copied: 'Скопировано', top: 'Наверх',
    work_empty: 'Кейсы скоро появятся.'
  };
  var EN = {};
  document.querySelectorAll('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.textContent; });
  EN.work_empty = 'Case studies are coming soon.';

  /* WORK: add your projects here, they appear in the list automatically.
     { name: 'Project', type: 'Website', year: '2026', url: 'https://...' } */
  var WORK = [];

  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}

  function renderWork() {
    var ul = document.getElementById('work-list');
    ul.innerHTML = '';
    if (!WORK.length) {
      var li = document.createElement('li'); li.className = 'empty';
      li.textContent = (lang === 'ru' ? RU : EN).work_empty; ul.appendChild(li); return;
    }
    WORK.forEach(function (w, i) {
      var li = document.createElement('li');
      var a = document.createElement(w.url ? 'a' : 'div'); a.className = 'row-link';
      if (w.url) { a.href = w.url; a.target = '_blank'; a.rel = 'noopener'; }
      a.innerHTML = '<span class="title"></span><span class="desc"></span><span class="arrow">↗</span>';
      a.children[0].textContent = w.name; a.children[1].textContent = w.type + ' · ' + w.year;
      li.appendChild(a); ul.appendChild(li);
    });
  }

  function applyLang() {
    var d = lang === 'ru' ? RU : EN;
    document.querySelectorAll('[data-i18n]').forEach(function (el) { el.textContent = d[el.dataset.i18n]; });
    root.lang = lang;
    document.getElementById('lang').textContent = lang === 'ru' ? 'EN' : 'RU';
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
    syncTheme(); renderWork();
  }
  document.getElementById('lang').addEventListener('click', function () { lang = lang === 'ru' ? 'en' : 'ru'; applyLang(); });

  /* ---------- theme ---------- */
  var themeBtn = document.getElementById('theme');
  function syncTheme() {
    var dark = root.dataset.theme === 'dark';
    themeBtn.textContent = lang === 'ru' ? (dark ? 'Светлая' : 'Тёмная') : (dark ? 'Light' : 'Dark');
  }
  themeBtn.addEventListener('click', function () {
    root.dataset.theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    try { localStorage.setItem('noodle-theme', root.dataset.theme); } catch (e) {}
    syncTheme();
  });

  /* ---------- clock ---------- */
  var clock = document.getElementById('clock');
  function tick() {
    var d = new Date();
    clock.textContent = d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
  }
  tick(); setInterval(tick, 10000);

  /* ---------- copy ---------- */
  var btn = document.getElementById('copy');
  btn.addEventListener('click', function () {
    var text = btn.dataset.copy;
    var done = function () { btn.classList.add('done'); setTimeout(function () { btn.classList.remove('done'); }, 1600); };
    if (navigator.clipboard) navigator.clipboard.writeText(text).then(done, done);
    else {
      var t = document.createElement('textarea'); t.value = text; document.body.appendChild(t);
      t.select(); try { document.execCommand('copy'); } catch (e) {} t.remove(); done();
    }
  });

  /* ---------- reveal on scroll ---------- */
  var items = document.querySelectorAll('.hero h1,.meta,.section');
  if ('IntersectionObserver' in window) {
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
    }, { threshold: .1 });
    items.forEach(function (el) { io.observe(el); });
  } else items.forEach(function (el) { el.classList.add('in'); });

  applyLang();
})();
