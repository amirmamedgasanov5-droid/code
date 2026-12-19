import { db, collection, doc, setDoc, updateDoc, watch, watchDoc, serverTimestamp, audit, auth } from '../fb.js';
import { $, $$, esc, toast, confirmBox, unsubAll } from '../util.js';
import { Broadcaster, embedFor, ROOT_CAP } from '../p2p.js';
import { store, onStore, eventOptions, defaultEvent, evById } from './common.js';

const QUALITY = {
  '480': { w: 854, h: 480, fps: 30, bitrate: 900_000, label: '480p · 0.9 Мбит/с (слабый интернет)' },
  '720': { w: 1280, h: 720, fps: 30, bitrate: 1_800_000, label: '720p · 1.8 Мбит/с (рекомендуется)' },
  '1080': { w: 1920, h: 1080, fps: 30, bitrate: 3_500_000, label: '1080p · 3.5 Мбит/с (нужен быстрый аплоад)' },
};
// module-level: broadcast survives switching tabs inside the console
let B = null, localStream = null, liveEid = null;

export default function broadcast(root) {
  let eid = liveEid || defaultEvent(), sdoc = null, nodes = [], devs = { v: [], a: [] };
  const subs = [];
  root.innerHTML = `<header><h1>Трансляция (P2P)</h1><select id="ev" style="width:auto"></select></header>
    <div class="split"><div class="stack"><div class="preview"><video id="pv" playsinline muted autoplay></video></div><div id="stat"></div></div>
    <div class="card"><div id="form"></div></div></div>`;
  const pv = $('#pv', root);
  if (localStream) pv.srcObject = localStream;

  const listDevices = async () => {
    try { const d = await navigator.mediaDevices.enumerateDevices(); devs = { v: d.filter((x) => x.kind === 'videoinput'), a: d.filter((x) => x.kind === 'audioinput') }; } catch (e) {}
  };
  const opt = (l, sel, kind) => `<option value="">${kind === 'v' ? 'Камера по умолчанию' : 'Микрофон по умолчанию'}</option>` + l.map((d, i) => `<option value="${esc(d.deviceId)}" ${d.deviceId === sel ? 'selected' : ''}>${esc(d.label || (kind === 'v' ? 'Камера ' : 'Микрофон ') + (i + 1))}</option>`).join('');
  let ui = { cam: '', mic: '', q: '720', source: 'camera' };

  const drawForm = () => {
    const isLive = !!B;
    $('#form', root).innerHTML = `<div class="stack">
      <label class="field"><span>Источник</span><div class="pills"><button type="button" data-src="camera" class="${ui.source === 'camera' ? 'on' : ''}">Камера</button><button type="button" data-src="screen" class="${ui.source === 'screen' ? 'on' : ''}">Экран / окно</button></div></label>
      <div class="${ui.source === 'camera' ? '' : 'hide'}"><label class="field"><span>Камера</span><select id="cam">${opt(devs.v, ui.cam, 'v')}</select></label></div>
      <label class="field"><span>Микрофон</span><select id="mic">${opt(devs.a, ui.mic, 'a')}</select></label>
      <label class="field"><span>Качество</span><select id="q">${Object.entries(QUALITY).map(([k, v]) => `<option value="${k}" ${k === ui.q ? 'selected' : ''}>${v.label}</option>`).join('')}</select></label>
      <label class="field"><span>Название эфира</span><input type="text" id="title" maxlength="100" value="${esc(sdoc?.title || evById(eid)?.title || '')}"></label>
      <label class="field"><span>Резервный канал (YouTube / Twitch / VK / прямая ссылка), необязательно</span><input type="url" id="fb" placeholder="https://www.youtube.com/watch?v=…" value="${esc(sdoc?.fallbackUrl || '')}"></label>
      <details><summary class="mute small" style="cursor:pointer">Дополнительно: TURN-серверы (JSON)</summary><textarea id="ice" placeholder='[{"urls":"turn:turn.example.com:3478","username":"u","credential":"p"}]' style="margin-top:8px;font-family:monospace;font-size:12px">${esc(sdoc?.iceServers ? JSON.stringify(sdoc.iceServers) : '')}</textarea></details>
      <div class="row">${isLive ? '<button class="btn danger lg" id="stop">■ Закончить эфир</button><button class="btn dark" id="sw">Сменить источник</button>' : '<button class="btn lg" id="go">● Начать эфир</button>'}</div>
      ${sdoc?.live && !isLive ? '<div class="card" style="border-color:var(--amber)"><p class="small" style="margin:0 0 8px">В базе эфир помечен как идущий, но трансляция не запущена на этом устройстве (возможно, оператор закрыл вкладку).</p><button class="btn sm dark" id="force">Принудительно завершить</button></div>' : ''}
      <p class="mute small">Держите эту вкладку открытой в течение всего эфира. Зрители получают видео напрямую от вас и друг от друга; если зрителей много, добавьте резервный канал.</p></div>`;
    $$('[data-src]', root).forEach((b) => (b.onclick = () => { readUi(); ui.source = b.dataset.src; drawForm(); }));
    const go = $('#go', root); if (go) go.onclick = start;
    const stop = $('#stop', root); if (stop) stop.onclick = stopLive;
    const sw = $('#sw', root); if (sw) sw.onclick = switchSource;
    const fo = $('#force', root); if (fo) fo.onclick = () => updateDoc(doc(db, 'streams', eid), { live: false }).then(() => toast('Эфир завершён'));
  };
  const readUi = () => { const c = $('#cam', root), m = $('#mic', root), q = $('#q', root); if (c) ui.cam = c.value; if (m) ui.mic = m.value; if (q) ui.q = q.value; };

  async function capture() {
    readUi(); const Q = QUALITY[ui.q];
    if (ui.source === 'screen') {
      const s = await navigator.mediaDevices.getDisplayMedia({ video: { frameRate: Q.fps, width: { ideal: Q.w }, height: { ideal: Q.h } }, audio: true });
      if (!s.getAudioTracks().length) { try { const a = await navigator.mediaDevices.getUserMedia({ audio: ui.mic ? { deviceId: { exact: ui.mic } } : true }); a.getAudioTracks().forEach((t) => s.addTrack(t)); } catch (e) {} }
      return s;
    }
    const video = { width: { ideal: Q.w }, height: { ideal: Q.h }, frameRate: { ideal: Q.fps } }; if (ui.cam) video.deviceId = { exact: ui.cam };
    const audio = ui.mic ? { deviceId: { exact: ui.mic }, echoCancellation: true, noiseSuppression: true } : { echoCancellation: true, noiseSuppression: true };
    try { return await navigator.mediaDevices.getUserMedia({ video, audio }); }
    catch (e) { if (e.name === 'NotFoundError' || e.name === 'OverconstrainedError') return navigator.mediaDevices.getUserMedia({ video, audio: false }); throw e; }
  }

  async function start() {
    if (!eid) return toast('Выберите событие', 'err');
    let ice = null; const raw = $('#ice', root).value.trim();
    if (raw) { try { ice = JSON.parse(raw); if (!Array.isArray(ice)) throw 0; } catch (e) { return toast('TURN: некорректный JSON', 'err'); } }
    try {
      localStream = await capture(); pv.srcObject = localStream; await listDevices();
      B = new Broadcaster(eid, { iceServers: ice, bitrate: QUALITY[ui.q].bitrate, onChange: () => drawStat() });
      await B.start(localStream); liveEid = eid;
      localStream.getVideoTracks()[0]?.addEventListener('ended', () => { if (B) toast('Источник видео остановлен', 'err'); });
      await setDoc(doc(db, 'streams', eid), { live: true, title: $('#title', root).value.trim(), fallbackUrl: $('#fb', root).value.trim(), iceServers: ice || [], startedAt: serverTimestamp(), startedBy: auth.currentUser?.email || '' });
      audit('stream_start', { eid }); toast('Вы в эфире'); drawForm(); drawStat();
    } catch (e) {
      if (B) { await B.stop().catch(() => {}); B = null; } localStream && localStream.getTracks().forEach((t) => t.stop()); localStream = null; pv.srcObject = null;
      toast(e.name === 'NotAllowedError' ? 'Доступ к камере/экрану запрещён' : e.message, 'err');
    }
  }
  async function stopLive() {
    if (!(await confirmBox('Закончить эфир? Зрители потеряют сигнал.', 'Закончить'))) return;
    try { await updateDoc(doc(db, 'streams', liveEid || eid), { live: false }); } catch (e) {}
    if (B) await B.stop(); B = null; localStream = null; liveEid = null; pv.srcObject = null; audit('stream_stop', { eid }); drawForm(); drawStat();
  }
  async function switchSource() {
    try { const s = await capture(); localStream.getTracks().forEach((t) => t.stop()); localStream = s; pv.srcObject = s; B.setStream(s); toast('Источник переключён'); } catch (e) { toast(e.message, 'err'); }
  }
  const drawStat = () => {
    const el = $('#stat', root); if (!el) return;
    const relays = nodes.filter((n) => n.id !== 'root' && n.ready).length;
    el.innerHTML = B ? `<div class="stats"><div class="stat red"><b>● LIVE</b><span>вы в эфире</span></div><div class="stat"><b>${B.direct}/${ROOT_CAP}</b><span>прямых зрителей</span></div><div class="stat"><b>${relays}</b><span>ретрансляторов</span></div></div>`
      : `<div class="empty">${sdoc?.live ? 'Эфир идёт (не с этого устройства)' : 'Эфир выключен'}</div>`;
  };

  listDevices().then(drawForm); drawForm(); drawStat();
  const subscribe = () => {
    unsubAll(subs);
    subs.push(watchDoc(doc(db, 'streams', eid), (s) => { sdoc = s; if (!B) drawForm(); drawStat(); }));
    subs.push(watch(collection(db, 'streams', eid, 'nodes'), (l) => { nodes = l; drawStat(); }));
  };
  const off = onStore(() => { if (!eid) eid = defaultEvent(); $('#ev', root).innerHTML = eventOptions(eid); if (eid && !subs.length) subscribe(); });
  $('#ev', root).onchange = (e) => { if (B) { $('#ev', root).value = liveEid; return toast('Сначала завершите текущий эфир', 'err'); } eid = e.target.value; subscribe(); };
  const bu = (e) => { if (B) { e.preventDefault(); e.returnValue = ''; } };
  addEventListener('beforeunload', bu);
  return () => { off(); unsubAll(subs); removeEventListener('beforeunload', bu); /* broadcast keeps running */ };
}
