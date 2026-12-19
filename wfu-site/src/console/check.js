import { db, doc, getDoc, runTransaction, serverTimestamp, auth, audit } from '../fb.js';
import { $, $$, esc, toast, fmtDateTime, tsToMs, KINDS, KIND_COLOR } from '../util.js';
import { CODE_RE } from '../code128.js';
import { store, onStore, eventOptions, evTitle, defaultEvent } from './common.js';

let actx;
function beep(ok) {
  try {
    actx = actx || new (window.AudioContext || window.webkitAudioContext)();
    const o = actx.createOscillator(), g = actx.createGain(); o.connect(g); g.connect(actx.destination);
    o.frequency.value = ok ? 880 : 180; o.type = ok ? 'sine' : 'sawtooth'; g.gain.value = 0.15;
    o.start(); o.stop(actx.currentTime + (ok ? 0.12 : 0.45));
    if (ok === true) setTimeout(() => { const o2 = actx.createOscillator(); o2.connect(g); o2.frequency.value = 1320; o2.start(); o2.stop(actx.currentTime + 0.12); }, 140);
  } catch (e) {}
  if (navigator.vibrate) navigator.vibrate(ok ? 80 : [200, 80, 200]);
}

export default function check(root) {
  let evFilter = '', auto = true, hist = [], n = { ok: 0, bad: 0 }, last = { code: '', t: 0 }, camOn = false, stream = null, loop = null, reader = null, pending = null;
  root.innerHTML = `<header><h1>Проверка билетов</h1><select id="ev" style="width:auto;max-width:100%"></select></header>
    <div class="stats" style="grid-template-columns:repeat(3,1fr)"><div class="stat"><b id="n-ok">0</b><span>пропущено</span></div><div class="stat red"><b id="n-bad">0</b><span>отказов</span></div><div class="stat"><b id="n-all">0</b><span>сканов за сессию</span></div></div>
    <div class="scan-wrap"><div class="stack">
      <div class="cam hide" id="cam"><video id="cv" playsinline muted></video></div>
      <button class="btn block lg" id="camBtn">📷 Включить камеру</button>
      <form id="mf"><label class="field"><span>Код билета (сканер-«пистолет» или вручную)</span><input class="scan-input" type="text" id="code" autocomplete="off" autocapitalize="characters" spellcheck="false" placeholder="WFU…" autofocus></label></form>
      <label class="check"><input type="checkbox" id="auto" checked> Автоматически отмечать вход</label>
      <div class="list" id="hist"></div></div>
      <div><div class="result" id="res"><div class="big mute">Ожидание</div><p class="mute">Наведите камеру на штрихкод или введите код</p></div></div></div>`;
  const codeInput = $('#code', root);

  const showResult = (cls, big, t, extra = '', canAdmit = false) => {
    const col = t ? KIND_COLOR[t.kind] || '#888' : '';
    $('#res', root).className = 'result ' + cls;
    $('#res', root).innerHTML = `<div class="big">${big}</div>${t ? `<div class="who">${esc(t.holder)}</div><div><span class="kind" style="background:${col}">${esc(KINDS[t.kind] || t.kind)}</span></div>
      <p class="mute" style="margin:0">${esc(t.tierName || '')}${t.note ? ' · ' + esc(t.note) : ''}</p><p class="mute small" style="margin:4px 0 0">${esc(t.eventTitle || evTitle(t.eventId))}</p><p class="mono small dim" style="margin:6px 0 0">${esc(t.code)}</p>` : ''}
      ${extra ? `<p style="margin:10px 0 0;font-size:18px">${extra}</p>` : ''}${canAdmit ? '<button class="btn green lg" id="admit" style="margin-top:14px">Впустить</button>' : ''}`;
    const ad = $('#admit', root); if (ad) ad.onclick = () => handle(t.code, true);
  };
  const addHist = (cls, code, name, label) => {
    hist.unshift({ cls, code, name, label, at: Date.now() }); hist = hist.slice(0, 12);
    $('#hist', root).innerHTML = '<h3 style="margin-top:6px">Последние сканы</h3>' + hist.map((h) => `<div class="item"><span class="badge ${h.cls}">${esc(h.label)}</span><div class="grow"><b>${esc(h.name || h.code)}</b><span class="mono small mute">${esc(h.code)}</span></div><span class="mute small">${new Date(h.at).toLocaleTimeString('ru-RU')}</span></div>`).join('');
    $('#n-ok', root).textContent = n.ok; $('#n-bad', root).textContent = n.bad; $('#n-all', root).textContent = n.ok + n.bad;
  };

  async function handle(raw, force = false) {
    const code = String(raw || '').trim().toUpperCase().replace(/\s+/g, '');
    if (!code) return;
    if (!force && code === last.code && Date.now() - last.t < 2500) return;
    last = { code, t: Date.now() };
    if (!CODE_RE.test(code)) { beep(false); n.bad++; showResult('bad', 'Не билет WFU', null, `«${esc(code)}» — неверный формат кода`); addHist('bad', code, '', 'не билет'); return; }
    const ref = doc(db, 'tickets', code);
    try {
      let out;
      const doIt = auto || force;
      out = await runTransaction(db, async (tx) => {
        const s = await tx.get(ref);
        if (!s.exists()) return { r: 'nf' };
        const t = { id: s.id, ...s.data() };
        if (evFilter && t.eventId !== evFilter) return { r: 'wrongev', t };
        if (t.status === 'valid' && doIt) { tx.update(ref, { status: 'used', usedAt: serverTimestamp(), usedBy: auth.currentUser?.email || '' }); return { r: 'ok', t }; }
        return { r: t.status, t };
      });
      const { r, t } = out;
      if (r === 'ok') { beep(true); n.ok++; showResult('ok', 'Проход разрешён', t); addHist('ok', code, t.holder, 'вход'); audit('checkin', { code, holder: t.holder }); }
      else if (r === 'valid') { beep(true); showResult('ok', 'Билет действителен', t, 'Автоотметка выключена', true); }
      else if (r === 'used') { beep(false); n.bad++; showResult('bad', 'Уже использован', t, `Вход был ${esc(fmtDateTime(tsToMs(t.usedAt)))}${t.usedBy ? ' · ' + esc(t.usedBy) : ''}`); addHist('bad', code, t.holder, 'повтор'); }
      else if (r === 'void') { beep(false); n.bad++; showResult('bad', 'Аннулирован', t); addHist('bad', code, t.holder, 'аннулирован'); }
      else if (r === 'pending') { beep(false); n.bad++; showResult('warn', 'Не подтверждён', t, 'Билет ожидает подтверждения организатором'); addHist('warn', code, t.holder, 'не подтв.'); }
      else if (r === 'wrongev') { beep(false); n.bad++; showResult('warn', 'Другое событие', t, `Билет на «${esc(t.eventTitle || evTitle(t.eventId))}»`); addHist('warn', code, t.holder, 'др. событие'); }
      else { beep(false); n.bad++; showResult('bad', 'Не найден', null, `Код ${esc(code)} не существует`); addHist('bad', code, '', 'не найден'); }
    } catch (e) { beep(false); showResult('warn', 'Ошибка', null, esc(e.code === 'permission-denied' ? 'Нет прав на проверку билетов' : e.message)); }
    codeInput.value = ''; if (!camOn) codeInput.focus();
  }

  $('#mf', root).onsubmit = (e) => { e.preventDefault(); handle(codeInput.value); };
  $('#auto', root).onchange = (e) => (auto = e.target.checked);
  $('#ev', root).onchange = (e) => { evFilter = e.target.value; };

  async function camStart() {
    const box = $('#cam', root), v = $('#cv', root);
    try {
      if ('BarcodeDetector' in window && (await BarcodeDetector.getSupportedFormats()).includes('code_128')) {
        stream = await navigator.mediaDevices.getUserMedia({ video: { facingMode: { ideal: 'environment' }, width: { ideal: 1280 } }, audio: false });
        v.srcObject = stream; await v.play(); box.classList.remove('hide');
        const det = new BarcodeDetector({ formats: ['code_128'] });
        loop = setInterval(async () => { try { const r = await det.detect(v); if (r.length) handle(r[0].rawValue); } catch (e) {} }, 180);
      } else {
        const z = await import('@zxing/library');
        const hints = new Map([[z.DecodeHintType.POSSIBLE_FORMATS, [z.BarcodeFormat.CODE_128]], [z.DecodeHintType.TRY_HARDER, true]]);
        reader = new z.BrowserMultiFormatReader(hints, 150); box.classList.remove('hide');
        await reader.decodeFromConstraints({ video: { facingMode: { ideal: 'environment' } } }, v, (res) => { if (res) handle(res.getText()); });
      }
      camOn = true; $('#camBtn', root).textContent = '⏹ Выключить камеру';
    } catch (e) { toast(e.name === 'NotAllowedError' ? 'Доступ к камере запрещён' : 'Камера недоступна: ' + e.message, 'err'); camStop(); }
  }
  function camStop() {
    clearInterval(loop); loop = null;
    if (reader) { try { reader.reset(); } catch (e) {} reader = null; }
    if (stream) { stream.getTracks().forEach((t) => t.stop()); stream = null; }
    const v = $('#cv', root); if (v) v.srcObject = null;
    $('#cam', root)?.classList.add('hide'); camOn = false; const b = $('#camBtn', root); if (b) b.textContent = '📷 Включить камеру';
  }
  $('#camBtn', root).onclick = () => (camOn ? camStop() : camStart());
  const off = onStore(() => { if (!evFilter && !pending) { pending = true; evFilter = ''; } $('#ev', root).innerHTML = eventOptions(evFilter, { all: true, allLabel: 'Любое событие' }); });
  setTimeout(() => codeInput.focus(), 50);
  return () => { off(); camStop(); };
}
