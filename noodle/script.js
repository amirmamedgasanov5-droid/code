(function () {
  var root = document.documentElement;
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ---------- WORK ----------
     Add your projects here. They appear in the Work list automatically.
     { name: 'Project name', type: {en:'Website', ru:'Сайт'}, year: '2026',
       url: 'https://...',          // optional link
       img: 'images/project.jpg' }  // optional: preview that follows the cursor */
  var WORK = [];

  /* ---------- i18n ---------- */
  var RU = {
    nav_work: 'Работы', nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты',
    theme_dark: 'Тёмная', theme_light: 'Светлая',
    tag: 'Noodle — студия дизайна и разработки',
    hero: 'Проектируем интерфейсы и *воплощаем* их в коде.',
    intro: 'Noodle — небольшая студия. Делаем продукты, сайты и приложения. Проектируем в Figma и собираем сами, поэтому то, что вы утвердили, то и выходит в релиз.',
    k_do: 'Что делаем', k_say: 'Написать', mail: 'Почта ↗',
    s1: 'Продукты', s2: 'Сайты', s3: 'Приложения', s4: 'Дизайн в Figma',
    s1d: 'Приложения и веб-продукты. Помогаем понять, что строить, затем проектируем и делаем.',
    s2d: 'Сайты для студий, компаний и людей. Быстрые, удобные в редактировании, без шаблонного вида.',
    s3d: 'Интерфейсы для iOS, Android и веба с понятной логикой и аккуратными деталями.',
    s4d: 'Дизайн интерфейсов, дизайн-системы и прототипы, с которыми справится любой разработчик.',
    l_work: '(01) Работы', l_services: '(02) Услуги', l_process: '(03) Процесс', l_contact: '(04) Контакты',
    work_note: 'Кейсы скоро появятся.',
    story: 'Сначала мы <em>обсуждаем<sup>1</sup></em>, что вам нужно и для кого. Затем <em>проектируем<sup>2</sup></em> в Figma и рано показываем всё, что получилось. Затем <em>собираем<sup>3</sup></em> чистым кодом, который совпадает с макетом до пикселя. И <em>запускаем<sup>4</sup></em>, оставаясь рядом после релиза.',
    cta: 'Есть проект? Давайте *поговорим.*',
    btn_copy: 'Копировать', btn_copy2: 'Скопировать почту', btn_start: 'Начать проект', btn_copied: 'Скопировано', time: 'Местное время', top: 'Наверх ↑',
    work_cta: 'Ваш проект', work_cta_d: 'Ближайшее окно свободно ↗'
  };
  var EN = {};
  $$('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.hasAttribute('data-html') ? el.innerHTML : el.textContent; });
  EN.theme_light = 'Light'; EN.work_cta = 'Your project'; EN.work_cta_d = 'Next slot is open ↗';
  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}
  var dict = function () { return lang === 'ru' ? RU : EN; };

  // words wrapped in *asterisks* become italic
  function splitWords(el, text) {
    el.textContent = '';
    var parts = text.split(' ');
    parts.forEach(function (word, i) {
      var it = /^\*.*\*[.,!?]*$/.test(word) || word.charAt(0) === '*';
      var clean = word.replace(/\*/g, '');
      var w = document.createElement('span'); w.className = 'w';
      var s = document.createElement('span'); s.style.setProperty('--i', i);
      if (it) { var e = document.createElement('em'); e.textContent = clean; s.appendChild(e); } else s.textContent = clean;
      w.appendChild(s); el.appendChild(w);
      if (i < parts.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }

  function renderWork() {
    var d = dict(), box = $('#work-rows'); box.innerHTML = '';
    $('#work-note').style.display = WORK.length ? 'none' : '';
    var list = WORK.map(function (w, i) {
      return { n: ('0' + (i + 1)).slice(-2), title: w.name, desc: (w.type ? w.type[lang] + ', ' : '') + w.year, url: w.url, img: w.img };
    });
    if (!WORK.length) list.push({ n: '→', title: d.work_cta, desc: d.work_cta_d, url: 'https://t.me/nuzyt' });
    list.forEach(function (it) {
      var row = document.createElement(it.url ? 'a' : 'div'); row.className = 'row rv';
      if (it.url) { row.href = it.url; row.target = '_blank'; row.rel = 'noopener'; }
      if (it.img) row.dataset.img = it.img;
      row.innerHTML = '<span class="mono n"></span><h3></h3><p></p>';
      row.children[0].textContent = it.n; row.children[1].textContent = it.title; row.children[2].textContent = it.desc;
      box.appendChild(row); io.observe(row);
    });
  }

  function syncTheme() { $('#theme').textContent = dict()[root.dataset.theme === 'dark' ? 'theme_light' : 'theme_dark']; }
  function applyLang() {
    var d = dict();
    $$('[data-i18n]').forEach(function (el) {
      var t = d[el.dataset.i18n]; if (t == null) return;
      if (el.hasAttribute('data-split')) splitWords(el, t);
      else if (el.hasAttribute('data-html')) el.innerHTML = t;
      else el.textContent = t;
    });
    root.lang = lang;
    $('#lang').textContent = lang === 'ru' ? 'EN' : 'RU';
    syncTheme(); renderWork();
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
  }
  $('#lang').addEventListener('click', function () { lang = lang === 'ru' ? 'en' : 'ru'; applyLang(); });
  $('#theme').addEventListener('click', function () {
    root.dataset.theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    try { localStorage.setItem('noodle-theme', root.dataset.theme); } catch (e) {}
    syncTheme();
  });

  /* ---------- copy ---------- */
  $$('[data-copy]').forEach(function (cb) {
    cb.addEventListener('click', function () {
      var done = function () { cb.classList.add('done'); setTimeout(function () { cb.classList.remove('done'); }, 1600); };
      if (navigator.clipboard) navigator.clipboard.writeText(cb.dataset.copy).then(done, done);
      else { var t = document.createElement('textarea'); t.value = cb.dataset.copy; document.body.appendChild(t); t.select(); try { document.execCommand('copy'); } catch (e) {} t.remove(); done(); }
    });
  });

  /* ---------- clock ---------- */
  var clock = $('#clock');
  function tick() { clock.textContent = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }); }
  tick(); setInterval(tick, 10000);

  /* ---------- reveal ---------- */
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { threshold: .15 });
  $$('.rv,.foot h2').forEach(function (el) { io.observe(el); });

  /* ---------- project preview follows the cursor ---------- */
  var peek = $('#peek'), pimg = $('img', peek), px = 0, py = 0, tx = 0, ty = 0, on = false;
  if (matchMedia('(hover:hover)').matches) {
    document.addEventListener('mousemove', function (e) { tx = e.clientX + 24; ty = e.clientY + 24; });
    document.addEventListener('mouseover', function (e) {
      var r = e.target.closest && e.target.closest('[data-img]');
      if (r) { pimg.src = r.dataset.img; peek.classList.add('on'); on = true; } else if (on) { peek.classList.remove('on'); on = false; }
    });
    (function loop() { px += (tx - px) * .15; py += (ty - py) * .15; peek.style.transform = 'translate(' + px + 'px,' + py + 'px)'; requestAnimationFrame(loop); })();
  }

  applyLang();
  requestAnimationFrame(function () { requestAnimationFrame(function () { document.body.classList.add('ready'); }); });
})();
