(function () {
  var root = document.documentElement;
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ---------- WORK ----------
     These cards are concept previews. Replace them with real projects:
     { kind: 'web', name: {en:'Project', ru:'Проект'}, tag: {en:'Website', ru:'Сайт'}, year: '2026',
       img: 'images/project.jpg'  // optional screenshot, shown instead of the sketch
       url: 'https://...' }       // optional link
     kinds: web, app, dash, folio, system */
  var WORK = [
    { kind: 'folio',  name: { en: 'Portfolio',     ru: 'Портфолио' },    tag: { en: 'Concept', ru: 'Концепт' }, year: '2026' },
    { kind: 'app',    name: { en: 'Mobile app',    ru: 'Приложение' },   tag: { en: 'Concept', ru: 'Концепт' }, year: '2026' },
    { kind: 'web',    name: { en: 'Landing page',  ru: 'Лендинг' },      tag: { en: 'Concept', ru: 'Концепт' }, year: '2026' },
    { kind: 'dash',   name: { en: 'Dashboard',     ru: 'Дашборд' },      tag: { en: 'Concept', ru: 'Концепт' }, year: '2026' },
    { kind: 'system', name: { en: 'Design system', ru: 'Дизайн-система' }, tag: { en: 'Concept', ru: 'Концепт' }, year: '2026' }
  ];
  var SHOTS = {
    web:   '<b class="l" style="width:70%"></b><b class="l" style="width:46%"></b><b class="l s" style="width:60%"></b><b class="p"></b><b class="big"></b>',
    app:   '<div class="ring"></div><div class="item"><i></i><b></b></div><div class="item"><i></i><b></b></div><div class="item"><i></i><b></b></div>',
    dash:  '<b class="l" style="width:40%"></b><div class="bars"><b style="height:35%"></b><b style="height:60%"></b><b style="height:45%"></b><b style="height:85%"></b><b style="height:55%"></b><b style="height:70%"></b></div><b class="l s" style="width:55%"></b>',
    folio: '<b class="l" style="width:52%"></b><div class="mosaic"><b></b><b></b><b></b></div>',
    system:'<div class="swatches"><i></i><i></i><i></i></div><div class="btns"><i></i><i></i></div><b class="l" style="width:70%"></b><b class="l s" style="width:50%"></b><b class="big"></b>'
  };

  /* ---------- i18n ---------- */
  var RU = {
    nav_work: 'Работы', nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты',
    btn_tg: 'Telegram', btn_start: 'Начать проект', btn_copy: 'Скопировать почту', btn_copied: 'Скопировано',
    hero: 'Делаем то, чем людям приятно пользоваться',
    lead: 'Noodle — небольшая студия. Продукты, сайты и приложения: проектируем в Figma, собираем в коде.',
    statement: 'Мы проектируем интерфейсы в Figma и собираем их в коде. Продукты, сайты и приложения, от первого наброска до дня запуска.',
    s1: 'Продукты', s1d: 'От первой идеи до рабочего продукта, к которому возвращаются.',
    s2: 'Сайты', s2d: 'Лендинги, портфолио и сайты компаний: быстрые и аккуратные.',
    s3: 'Приложения', s3d: 'Понятные и удобные интерфейсы для веб и мобильных приложений.',
    s4: 'Дизайн в Figma', s4d: 'Интерфейсы, дизайн-системы и прототипы, готовые к разработке.',
    p1: 'Бриф', p1d: 'Обсуждаем цель, аудиторию и объём, затем согласуем план.',
    p2: 'Дизайн', p2d: 'Структура и интерфейс в Figma, с правками по ходу работы.',
    p3: 'Разработка', p3d: 'Чистый быстрый код, точно как в макете.',
    p4: 'Запуск', p4d: 'Релиз, передача проекта и поддержка после запуска.',
    cta_title: 'Есть идея? Давайте обсудим.', cta_text: 'Расскажите, что вы создаёте. Обычно отвечаем в течение дня.',
    top: 'Наверх'
  };
  var EN = {};
  $$('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.textContent; });
  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}

  function splitWords(el, text, cls) {
    el.textContent = '';
    text.split(' ').forEach(function (word, i, arr) {
      var w = document.createElement('span');
      if (cls === 'scroll') { w.className = 'sw'; w.textContent = word; el.appendChild(w); }
      else {
        w.className = 'w'; var s = document.createElement('span'); s.style.setProperty('--i', i); s.textContent = word; w.appendChild(s); el.appendChild(w);
      }
      if (i < arr.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }
  var words = [];
  function renderWork() {
    var fan = $('#fan'), n = WORK.length, mid = (n - 1) / 2, narrow = innerWidth < 640;
    var step = narrow ? 96 : Math.min(232, (innerWidth - 80) / n);
    fan.innerHTML = '';
    WORK.forEach(function (w, i) {
      var d = i - mid, el = document.createElement(w.url ? 'a' : 'div');
      el.className = 'work'; if (w.url) { el.href = w.url; el.target = '_blank'; el.rel = 'noopener'; }
      el.style.setProperty('--i', i);
      el.style.setProperty('--x', Math.round(d * step) + 'px');
      el.style.setProperty('--y', Math.round(d * d * 10) + 'px');
      el.style.setProperty('--r', (d * 4) + 'deg');
      el.style.zIndex = n - Math.abs(Math.round(d));
      el.innerHTML = '<div class="work-in"><div class="work-top"><span></span><span></span></div><div class="shot"></div></div>';
      var t = $$('.work-top span', el);
      t[0].textContent = w.name[lang]; t[1].textContent = w.tag[lang] + ' · ' + w.year;
      var shot = $('.shot', el);
      if (w.img) shot.innerHTML = '<img alt="" src="' + w.img + '">';
      else { shot.className = 'shot ' + (w.kind === 'app' ? 'app' : ''); shot.innerHTML = SHOTS[w.kind] || SHOTS.web; }
      fan.appendChild(el);
    });
    setTimeout(function () { $$('.work', fan).forEach(function (e) { e.classList.add('settled'); }); }, 500 + n * 90 + 1500);
  }
  function applyLang() {
    var d = lang === 'ru' ? RU : EN;
    $$('[data-i18n]').forEach(function (el) {
      var t = d[el.dataset.i18n];
      if (el.hasAttribute('data-split')) splitWords(el, t);
      else if (el.id === 'statement') { splitWords(el, t, 'scroll'); words = $$('.sw', el); onScroll(); }
      else el.textContent = t;
    });
    root.lang = lang;
    $('#lang').textContent = lang === 'ru' ? 'EN' : 'RU';
    var wasReady = !!$('.work.settled');
    renderWork();
    if (document.body.classList.contains('ready')) { $$('.work').forEach(function (e) { e.style.transitionDelay = '0s'; }); }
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

  /* ---------- reveal on scroll ---------- */
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { threshold: .12 });
  $$('.reveal').forEach(function (el) { io.observe(el); });

  /* ---------- scroll: statement words light up, fan parallax ---------- */
  var stmt = $('#statement'), fanIn = $('#fan');
  function onScroll() {
    if (!words.length) return;
    var r = stmt.getBoundingClientRect(), vh = innerHeight;
    var p = reduce ? 1 : Math.min(1, Math.max(0, (vh * .85 - r.top) / (vh * .55 + r.height * .6)));
    var n = Math.round(p * words.length);
    words.forEach(function (w, i) { w.classList.toggle('on', i < n); });
  }
  addEventListener('scroll', onScroll, { passive: true });
  addEventListener('resize', function () { renderWork(); $$('.work').forEach(function (e) { e.style.transitionDelay = '0s'; }); onScroll(); });

  // cards lean toward the pointer a little
  var fanEl = $('.fan');
  if (matchMedia('(hover:hover)').matches && !reduce) {
    addEventListener('mousemove', function (e) {
      var k = (e.clientX / innerWidth - .5);
      fanIn.style.transform = 'translateX(' + (k * -24) + 'px)';
    });
    fanIn.style.transition = 'transform .8s cubic-bezier(.16,1,.3,1)';
  }

  /* process rows light up near the middle of the screen */
  $$('.prow').forEach(function (r) {
    new IntersectionObserver(function (es) { r.classList.toggle('on', es[0].isIntersecting); }, { rootMargin: '-42% 0px -42% 0px' }).observe(r);
  });

  /* ---------- start ---------- */
  applyLang();
  requestAnimationFrame(function () { requestAnimationFrame(function () { document.body.classList.add('ready'); }); });
})();
