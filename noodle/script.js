(function () {
  var root = document.documentElement;
  var reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var $ = function (s, c) { return (c || document).querySelector(s); };
  var $$ = function (s, c) { return Array.prototype.slice.call((c || document).querySelectorAll(s)); };

  /* ---------- text helpers ---------- */
  function rollify(el, text) {
    el.textContent = '';
    var wrap = document.createElement('span'); wrap.className = 'roll';
    wrap.setAttribute('aria-label', text);
    text.split('').forEach(function (c, i) {
      var ch = document.createElement('span'); ch.className = 'ch'; ch.style.setProperty('--i', i);
      var ch1 = c === ' ' ? ' ' : c;
      ch.innerHTML = '<span></span><span></span>';
      ch.children[0].textContent = ch1; ch.children[1].textContent = ch1;
      wrap.appendChild(ch);
    });
    el.appendChild(wrap);
  }
  function splitWords(el, text) {
    el.textContent = '';
    text.split(' ').forEach(function (word, i, arr) {
      var w = document.createElement('span'); w.className = 'w';
      var s = document.createElement('span'); s.style.setProperty('--i', i); s.textContent = word;
      w.appendChild(s); el.appendChild(w);
      if (i < arr.length - 1) el.appendChild(document.createTextNode(' '));
    });
  }
  function setText(el, text) {
    if (el.hasAttribute('data-roll')) rollify(el, text);
    else if (el.hasAttribute('data-split')) splitWords(el, text);
    else el.textContent = text;
  }

  /* ---------- i18n ---------- */
  var RU = {
    nav_work: 'Работы', nav_services: 'Услуги', nav_process: 'Процесс', nav_contact: 'Контакты',
    hero: 'Проектируем и создаём продукты, сайты и приложения.',
    m1: 'Направления', m1v: 'Продукты, веб, мобайл',
    m2: 'Инструменты', m2v: 'Figma, HTML, CSS, JavaScript',
    m3: 'Статус', m3v: 'Открыты для новых проектов', m4: 'Местное время',
    s1: 'Продукты', s1d: 'От первой идеи до рабочего продукта.',
    s2: 'Сайты', s2d: 'Лендинги, портфолио и сайты компаний.',
    s3: 'Приложения', s3d: 'Интерфейсы веб и мобильных приложений.',
    s4: 'Дизайн в Figma', s4d: 'Интерфейсы, дизайн-системы и прототипы.',
    p1: 'Бриф', p1d: 'Обсуждаем цель, аудиторию и объём работ.',
    p2: 'Дизайн', p2d: 'Структура и интерфейс в Figma, с правками.',
    p3: 'Разработка', p3d: 'Чистый быстрый код, точно как в макете.',
    p4: 'Запуск', p4d: 'Релиз, передача проекта и поддержка.',
    cta: 'Сделаем что-то хорошее.',
    mail: 'Почта', btn_copy: 'Скопировать почту', btn_copied: 'Скопировано', top: 'Наверх',
    work_empty: 'Кейсы скоро появятся.', work_cta: 'Ваш проект', work_cta_v: 'Давайте обсудим'
  };
  var EN = {};
  $$('[data-i18n]').forEach(function (el) { EN[el.dataset.i18n] = el.textContent; });
  EN.work_empty = 'Case studies are coming soon.'; EN.work_cta = 'Your project'; EN.work_cta_v = 'Let’s talk';
  var MARQUEE = {
    en: ['Products', 'Websites', 'Apps', 'Design in Figma'],
    ru: ['Продукты', 'Сайты', 'Приложения', 'Дизайн в Figma']
  };
  var lang = 'en';
  try { lang = localStorage.getItem('noodle-lang') || (/^ru/i.test(navigator.language) ? 'ru' : 'en'); } catch (e) {}
  var dict = function () { return lang === 'ru' ? RU : EN; };

  /* ---------- work list ----------
     Add projects: { name: 'Project', type: 'Website', year: '2026', url: 'https://...' } */
  var WORK = [];
  function renderWork() {
    var ul = $('#work-list'), d = dict(); ul.innerHTML = '';
    if (!WORK.length) {
      var e = document.createElement('li'); e.className = 'empty'; e.textContent = d.work_empty; ul.appendChild(e);
    }
    WORK.forEach(function (w) {
      var li = document.createElement('li');
      var a = document.createElement(w.url ? 'a' : 'div'); a.className = 'big-link';
      if (w.url) { a.href = w.url; a.target = '_blank'; a.rel = 'noopener'; }
      a.innerHTML = '<span class="label"></span><span class="value"></span><span class="arrow">↗</span>';
      a.children[0].textContent = w.type + ' · ' + w.year; a.children[1].textContent = w.name;
      li.appendChild(a); ul.appendChild(li);
    });
    var cta = document.createElement('li');
    cta.innerHTML = '<a class="big-link" href="https://t.me/nuzyt" target="_blank" rel="noopener"><span class="label"></span><span class="value" data-roll></span><span class="arrow">↗</span></a>';
    $('.label', cta).textContent = d.work_cta;
    rollify($('.value', cta), d.work_cta_v);
    ul.appendChild(cta);
    indexLists();
  }
  function renderMarquee() {
    var t = $('#marquee'); t.innerHTML = '';
    var words = MARQUEE[lang], html = '';
    for (var r = 0; r < 4; r++) words.forEach(function (w) { html += '<span>' + w + '</span><i>/</i>'; });
    t.innerHTML = html + html;
    marqW = 0;
  }
  function indexLists() {
    $$('.list').forEach(function (ul) {
      $$(':scope > li', ul).forEach(function (li, i) { li.style.setProperty('--i', i); });
    });
    $$('[data-stagger]').forEach(function (p) {
      $$(':scope > *', p).forEach(function (c, i) { c.style.setProperty('--i', i); });
    });
  }

  function applyLang() {
    var d = dict();
    $$('[data-i18n]').forEach(function (el) { setText(el, d[el.dataset.i18n]); });
    root.lang = lang;
    setText($('#lang'), lang === 'ru' ? 'EN' : 'RU');
    syncTheme(); renderWork(); renderMarquee();
    // split headings that are already visible must stay revealed
    $$('[data-split]').forEach(function (h) { if (h.classList.contains('in')) h.classList.add('in'); });
    try { localStorage.setItem('noodle-lang', lang); } catch (e) {}
  }
  $('#lang').addEventListener('click', function () { lang = lang === 'ru' ? 'en' : 'ru'; applyLang(); });

  /* logo roll */
  $$('.logo,.wordmark').forEach(function (el) { if (el.classList.contains('logo')) rollify(el, 'Noodle'); });
  $$('.footer [data-roll]').forEach(function (el) { if (!el.dataset.i18n) rollify(el, el.textContent); });

  /* ---------- theme (circular reveal) ---------- */
  var themeBtn = $('#theme');
  function syncTheme() {
    var dark = root.dataset.theme === 'dark';
    setText(themeBtn, lang === 'ru' ? (dark ? 'Светлая' : 'Тёмная') : (dark ? 'Light' : 'Dark'));
  }
  themeBtn.addEventListener('click', function (e) {
    var next = root.dataset.theme === 'dark' ? 'light' : 'dark';
    var apply = function () {
      root.dataset.theme = next;
      try { localStorage.setItem('noodle-theme', next); } catch (er) {}
      syncTheme();
    };
    if (!document.startViewTransition || reduce) return apply();
    var x = e.clientX, y = e.clientY, r = Math.hypot(Math.max(x, innerWidth - x), Math.max(y, innerHeight - y));
    var vt = document.startViewTransition(apply);
    vt.ready.then(function () {
      root.animate({ clipPath: ['circle(0px at ' + x + 'px ' + y + 'px)', 'circle(' + r + 'px at ' + x + 'px ' + y + 'px)'] },
        { duration: 800, easing: 'cubic-bezier(.16,1,.3,1)', pseudoElement: '::view-transition-new(root)' });
    });
  });

  /* ---------- clock ---------- */
  var clock = $('#clock');
  function tick() { clock.textContent = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }); }
  tick(); setInterval(tick, 10000);

  /* ---------- copy ---------- */
  var btn = $('#copy');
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
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { threshold: .15, rootMargin: '0px 0px -5% 0px' });
  function observeAll() {
    $$('.list,.contact .display,.wordmark').forEach(function (el) { io.observe(el); });
  }

  /* ---------- scroll-driven: progress, hero parallax, marquee ---------- */
  var bar = $('#progress'), heroH = $('.hero .display'), track = $('#marquee');
  var lastY = scrollY, vel = 0, marqX = 0, marqW = 0;
  function frame() {
    var y = scrollY, max = document.documentElement.scrollHeight - innerHeight;
    bar.style.transform = 'scaleX(' + (max > 0 ? y / max : 0) + ')';
    vel += ((y - lastY) - vel) * .12; lastY = y;
    if (!reduce) {
      if (y < innerHeight * 1.2) {
        heroH.style.transform = 'translateY(' + (y * -.18) + 'px)';
        heroH.style.opacity = Math.max(0, 1 - y / (innerHeight * .8));
      }
      if (!marqW) marqW = track.scrollWidth / 2;
      marqX -= .6 + Math.abs(vel) * .35;
      if (marqX <= -marqW) marqX += marqW;
      track.style.transform = 'translate3d(' + marqX + 'px,0,0)';
    }
    requestAnimationFrame(frame);
  }

  /* ---------- cursor + magnetic ---------- */
  var cur = $('#cursor'), cx = 0, cy = 0, tx = 0, ty = 0;
  if (matchMedia('(hover:hover)').matches) {
    addEventListener('mousemove', function (e) { tx = e.clientX; ty = e.clientY; cur.classList.add('on'); });
    document.addEventListener('mouseleave', function () { cur.classList.remove('on'); });
    document.addEventListener('mouseover', function (e) {
      cur.classList.toggle('big', !!e.target.closest('.big-link,.list li,.btn,a,button'));
    });
    (function move() { cx += (tx - cx) * .2; cy += (ty - cy) * .2;
      cur.style.transform = 'translate3d(' + cx + 'px,' + cy + 'px,0)'; requestAnimationFrame(move); })();
    $$('[data-magnetic]').forEach(function (el) {
      el.addEventListener('mousemove', function (e) {
        var r = el.getBoundingClientRect();
        el.style.transform = 'translate(' + (e.clientX - r.left - r.width / 2) * .25 + 'px,' + (e.clientY - r.top - r.height / 2) * .35 + 'px)';
      });
      el.addEventListener('mouseleave', function () { el.style.transform = ''; });
    });
  }

  /* ---------- intro ---------- */
  var loader = $('#loader'), count = $('#count');
  function start() {
    document.body.classList.remove('loading');
    $$('.hero [data-split],.hero [data-stagger]').forEach(function (el) {
      if (el.hasAttribute('data-stagger')) el.style.setProperty('--d', '500ms');
      el.classList.add('in');
    });
    observeAll();
    requestAnimationFrame(frame);
  }
  applyLang();
  if (reduce) { loader.classList.add('gone'); start(); }
  else {
    var t0 = performance.now(), dur = 1100;
    (function step(now) {
      var p = Math.min(1, (now - t0) / dur), eased = 1 - Math.pow(1 - p, 3);
      count.textContent = Math.round(eased * 100);
      if (p < 1) return requestAnimationFrame(step);
      loader.classList.add('done');
      setTimeout(start, 250);
      setTimeout(function () { loader.classList.add('gone'); }, 1100);
    })(t0);
  }
})();
