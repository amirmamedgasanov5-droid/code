(function () {
  var root = document.documentElement;
  var pages = ['home', 'services', 'contact'];

  /* ---------- i18n ---------- */
  var RU = {
    nav_home: 'главная', nav_services: 'услуги', nav_contact: 'контакты',
    h1a: 'noodle — студия продуктов, сайтов и приложений.',
    h1b: 'проектируем в figma. собираем в коде.',
    h2a: 'мы берём несколько проектов одновременно,',
    h2b: 'чтобы каждый получил полное внимание.',
    h3: 'открыты для новых проектов.',
    btn_tg: 'написать в telegram', btn_copy: 'скопировать почту', btn_copied: 'скопировано',
    s1: 'продукты', s1d: 'от идеи до рабочего продукта',
    s2: 'сайты', s2d: 'лендинги, портфолио, сайты компаний',
    s3: 'приложения', s3d: 'веб и мобильные интерфейсы',
    s4: 'дизайн в figma', s4d: 'интерфейсы, дизайн-системы, прототипы',
    s_note: 'каждый пиксель. каждое взаимодействие. каждая деталь.',
    c1: 'расскажите, что вы создаёте.', c2: 'отвечаем в течение дня.', mail: 'почта'
  };
  var EN = {};
  document.querySelectorAll('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.textContent; });

  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}

  function applyLang() {
    var d = lang === 'ru' ? RU : EN;
    document.querySelectorAll('[data-i18n]').forEach(function (el) { el.textContent = d[el.dataset.i18n]; });
    root.lang = lang;
    document.getElementById('lang').textContent = lang === 'ru' ? 'en' : 'ru';
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
  }
  document.getElementById('lang').addEventListener('click', function () {
    lang = lang === 'ru' ? 'en' : 'ru'; applyLang();
  });

  /* ---------- theme ---------- */
  var themeBtn = document.getElementById('theme');
  function syncTheme() { themeBtn.textContent = root.dataset.theme === 'dark' ? 'light' : 'dark'; }
  themeBtn.addEventListener('click', function () {
    root.dataset.theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    try { localStorage.setItem('noodle-theme', root.dataset.theme); } catch (e) {}
    syncTheme();
  });

  /* ---------- pages ---------- */
  function show(id) {
    if (pages.indexOf(id) < 0) id = 'home';
    pages.forEach(function (p) { document.getElementById(p).classList.toggle('is-active', p === id); });
    document.querySelectorAll('.nav-link').forEach(function (b) { b.classList.toggle('is-active', b.dataset.page === id); });
    window.scrollTo(0, 0);
  }
  document.querySelectorAll('.nav-link').forEach(function (b) {
    b.addEventListener('click', function () { location.hash = b.dataset.page === 'home' ? '' : b.dataset.page; });
  });
  window.addEventListener('hashchange', function () { show(location.hash.slice(1)); });

  /* ---------- copy ---------- */
  document.querySelectorAll('[data-copy]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var text = btn.dataset.copy;
      var done = function () {
        btn.classList.add('is-copied');
        setTimeout(function () { btn.classList.remove('is-copied'); }, 1600);
      };
      if (navigator.clipboard) navigator.clipboard.writeText(text).then(done, done);
      else {
        var t = document.createElement('textarea'); t.value = text; document.body.appendChild(t);
        t.select(); try { document.execCommand('copy'); } catch (e) {} t.remove(); done();
      }
    });
  });

  syncTheme(); applyLang(); show(location.hash.slice(1));
})();
