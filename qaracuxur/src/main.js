import * as THREE from 'three';
import { EffectComposer } from 'three/addons/postprocessing/EffectComposer.js';
import { RenderPass } from 'three/addons/postprocessing/RenderPass.js';
import { UnrealBloomPass } from 'three/addons/postprocessing/UnrealBloomPass.js';
import { OutputPass } from 'three/addons/postprocessing/OutputPass.js';
import { ShaderPass } from 'three/addons/postprocessing/ShaderPass.js';
import data from '../data/world.json';
import hUrl from '../data/height.bin?url';
import { Terrain } from './terrain.js';
import { Sky, Rain, PRESETS } from './sky.js';
import { Ground, CX, CZ, SIZE } from './ground.js';
import { buildWorld } from './world.js';
import { buildPeople } from './people.js';
import { Nav } from './nav.js';
import { Car, CAR_COLORS } from './car.js';
import { Sound } from './audio.js';
import { clamp, damp } from './util.js';

const $ = (id) => document.getElementById(id);
const params = new URLSearchParams(location.search);
const isTouch = matchMedia('(pointer:coarse)').matches || 'ontouchstart' in window;
const QUALITY = {
  high: { name: 'high', pr: 2, shadow: 2048, reflect: true, reflectScale: 0.55, bloom: true, lampLights: 6, msaa: 4, aniso: 16, people: 90 },
  med: { name: 'med', pr: 1.5, shadow: 1024, reflect: false, reflectScale: 0.4, bloom: true, lampLights: 3, msaa: 0, aniso: 8, people: 60 },
  low: { name: 'low', pr: 1, shadow: 0, reflect: false, reflectScale: 0.3, bloom: false, lampLights: 0, msaa: 0, aniso: 4, people: 30 },
};
let qName = params.get('q') || localStorage.getItem('qq-quality') || (isTouch ? 'med' : 'high');
if (!QUALITY[qName]) qName = 'med';
const Q = QUALITY[qName];
$('selQ').value = qName;

// ------------------------------------------------------------ renderer
const canvas = $('c');
const renderer = new THREE.WebGLRenderer({ canvas, antialias: Q.msaa === 0 && Q.name !== 'low' ? true : Q.name === 'low', powerPreference: 'high-performance' });
renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, Q.pr));
renderer.setSize(innerWidth, innerHeight, false);
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.shadowMap.enabled = Q.shadow > 0;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;

const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(62, innerWidth / innerHeight, 0.15, 1800);
scene.add(camera);
scene.fog = new THREE.FogExp2('#6e6670', 0.006);

const sky = new Sky();
scene.add(sky.mesh);
const envScene = new THREE.Scene();
envScene.add(new THREE.Mesh(sky.mesh.geometry, sky.mesh.material));
const pmrem = new THREE.PMREMGenerator(renderer);

const hemi = new THREE.HemisphereLight('#fff', '#444', 1);
scene.add(hemi);
const sun = new THREE.DirectionalLight('#fff', 1);
sun.castShadow = Q.shadow > 0;
if (sun.castShadow) {
  sun.shadow.mapSize.set(Q.shadow, Q.shadow);
  const sc = sun.shadow.camera; sc.left = -75; sc.right = 75; sc.top = 75; sc.bottom = -75; sc.near = 1; sc.far = 400;
  sun.shadow.bias = -0.0004; sun.shadow.normalBias = 0.06;
}
scene.add(sun, sun.target);

const rain = new Rain(isTouch ? 3500 : 8000);
scene.add(rain.mesh);

// post
let composer = null, bloom = null;
const Vignette = {
  uniforms: { tDiffuse: { value: null }, uTime: { value: 0 } },
  vertexShader: 'varying vec2 vUv; void main(){ vUv = uv; gl_Position = projectionMatrix*modelViewMatrix*vec4(position,1.); }',
  fragmentShader: `uniform sampler2D tDiffuse; uniform float uTime; varying vec2 vUv;
    float h(vec2 p){ return fract(sin(dot(p, vec2(12.9898,78.233)))*43758.5453); }
    void main(){ vec4 c = texture2D(tDiffuse, vUv); vec2 d = vUv-0.5; float v = smoothstep(0.85, 0.2, length(d*vec2(1.0,0.9)));
      c.rgb *= mix(0.55, 1.0, v); c.rgb += (h(vUv*1000.0+uTime)-0.5)*0.025; gl_FragColor = c; }`,
};
if (Q.bloom) {
  const rt = new THREE.WebGLRenderTarget(innerWidth, innerHeight, { type: THREE.HalfFloatType, samples: Q.msaa });
  composer = new EffectComposer(renderer, rt);
  composer.setPixelRatio(renderer.getPixelRatio());
  composer.addPass(new RenderPass(scene, camera));
  bloom = new UnrealBloomPass(new THREE.Vector2(innerWidth, innerHeight), 0.7, 0.6, 1.05);
  composer.addPass(bloom);
  composer.addPass(new OutputPass());
  composer.addPass(new ShaderPass(Vignette));
}

// ------------------------------------------------------------ world
Terrain.init(await (await fetch(hUrl)).arrayBuffer());
const ground = new Ground(data, renderer, Q);
scene.add(ground.mesh, ground.far);
ground.initReflector(renderer, Q);
const world = buildWorld(scene, data, { aniso: Q.aniso, lampLights: Q.lampLights });
const crowd = buildPeople(world, data, { people: Q.people, shadows: Q.shadow > 0 });
scene.add(crowd.group);
const nav = new Nav(world, scene);
const car = new Car();
scene.add(car.group);
car.group.traverse((o) => { if (o.isMesh) o.castShadow = Q.shadow > 0; });
const sound = new Sound();
world.checkpoints.forEach(() => {});

// ------------------------------------------------------------ presets
let wxIdx = clamp(parseInt(params.get('wx') ?? '0', 10) || 0, 0, PRESETS.length - 1);
const selWx = $('selWx');
PRESETS.forEach((p, i) => selWx.add(new Option(p.name, i)));
selWx.value = wxIdx;
const selCar = $('selCar');
const CAR_NAMES = ['Чёрный', 'Белый', 'Бордо', 'Синий', 'Серебро', 'Зелёный', 'Золото', 'Графит', 'Красный'];
CAR_NAMES.forEach((n, i) => selCar.add(new Option(n, i)));
selCar.value = '8';
let envTex = null;
function applyPreset(i) {
  wxIdx = (i + PRESETS.length) % PRESETS.length;
  const p = PRESETS[wxIdx];
  selWx.value = wxIdx;
  sky.apply(p);
  scene.fog.color.set(p.fog); scene.fog.density = p.fogD;
  hemi.color.set(p.hemiSky); hemi.groundColor.set(p.hemiGround); hemi.intensity = p.hemi;
  sun.color.set(p.sunCol); sun.intensity = p.sun;
  renderer.toneMappingExposure = p.exposure;
  if (bloom) bloom.strength = p.bloom;
  ground.setWeather(p);
  world.setLook(p);
  const night = p.lamps > 0.5;
  car.setLights(p.lamps > 0 || p.id === 'overcast', night);
  if (envTex) envTex.dispose();
  envTex = pmrem.fromScene(envScene, 0.02).texture;
  scene.environment = envTex; scene.environmentIntensity = p.env;
  rain.uniforms.uAlpha.value = night ? 0.5 : 0.32;
  currentPreset = p;
}
let currentPreset = PRESETS[0];

// ------------------------------------------------------------ input
const keys = {};
const touch = { l: false, r: false, g: false, b: false, h: false };
addEventListener('keydown', (e) => {
  if (e.repeat) return;
  keys[e.code] = true;
  if (menuOpen) return;
  switch (e.code) {
    case 'KeyV': camMode = (camMode + 1) % 3; break;
    case 'KeyT': applyPreset(wxIdx + 1); toast(PRESETS[wxIdx].name); break;
    case 'KeyH': car.setLights(!car.lightsOn, currentPreset.lamps > 0.5); break;
    case 'KeyC': car.setColor(car.colorIdx + 1); selCar.value = car.colorIdx; break;
    case 'KeyR': resetRun(); break;
    case 'KeyF': unstick(); break;
    case 'KeyM': sound.setMuted(!sound.muted); toast(sound.muted ? 'Звук выкл.' : 'Звук вкл.'); break;
    case 'Escape': openMenu(); break;
  }
});
addEventListener('keyup', (e) => { keys[e.code] = false; });
const bindBtn = (id, key) => {
  const el = $(id);
  const on = (v) => (e) => { e.preventDefault(); touch[key] = v; el.classList.toggle('on', v); };
  el.addEventListener('pointerdown', (e) => { el.setPointerCapture(e.pointerId); on(true)(e); });
  el.addEventListener('pointerup', on(false)); el.addEventListener('pointercancel', on(false)); el.addEventListener('lostpointercapture', on(false));
};
bindBtn('tl', 'l'); bindBtn('tr', 'r'); bindBtn('tg', 'g'); bindBtn('tb', 'b'); bindBtn('th', 'h');
const tap = (id, fn) => $(id).addEventListener('click', fn);
tap('bCam', () => { camMode = (camMode + 1) % 3; });
tap('bWx', () => { applyPreset(wxIdx + 1); toast(PRESETS[wxIdx].name); });
tap('bLight', () => car.setLights(!car.lightsOn, currentPreset.lamps > 0.5));
tap('bReset', () => resetRun());
tap('bUnstick', () => unstick());
tap('bMenu', () => openMenu());
const auto = { throttle: null, steer: null };
function readInput() {
  const k = (...c) => c.some((x) => keys[x]);
  let throttle = (k('KeyW', 'ArrowUp') || touch.g) ? 1 : 0;
  let brake = (k('KeyS', 'ArrowDown') || touch.b) ? 1 : 0;
  let steer = ((k('KeyD', 'ArrowRight') || touch.r) ? 1 : 0) - ((k('KeyA', 'ArrowLeft') || touch.l) ? 1 : 0);
  if (auto.throttle !== null) throttle = auto.throttle;
  if (auto.steer !== null) steer = auto.steer;
  return { throttle, brake, steer, hand: k('Space') || touch.h };
}

// ------------------------------------------------------------ UI / run state
let menuOpen = true, camMode = 0, started = false;
let toastT = 0;
function toast(msg, ms = 1800) { const t = $('toast'); t.textContent = msg; t.style.opacity = 1; toastT = ms / 1000; }
function openMenu() { menuOpen = true; $('menu').style.display = 'flex'; $('go').textContent = 'Продолжить'; }
function closeMenu() { menuOpen = false; $('menu').style.display = 'none'; }
$('go').addEventListener('click', () => {
  sound.start();
  if (!started) { started = true; $('hud').style.display = 'block'; if (isTouch) $('touch').style.display = 'block'; }
  applyPreset(parseInt(selWx.value, 10));
  car.setColor(parseInt(selCar.value, 10));
  const q = $('selQ').value;
  if (q !== qName) { localStorage.setItem('qq-quality', q); location.search = '?q=' + q + '&wx=' + selWx.value; return; }
  closeMenu();
});
selQ_note();
function selQ_note() { $('selQ').addEventListener('change', () => { /* applied on start (reload) */ }); }


// ------------------------------------------------------------ navigator
const LM = (k) => (world.landmarks || []).find((l) => l.kind === k);
const DEST = [
  ['OMİD · Əhmədli (оранжево-бирюзовый дом)', () => LM('omid'), 'ahm'],
  ['Əhmədli · кольцо у Avtoyuma (въезд в Əhmədli)', () => ({ x: -833, z: 1700 })],
  ['Bull Gym · Bakıxanov', () => LM('bull')],
  ['Наш дом · 17-ci Qaraçuxur küç.', () => LM('dom')],
  ['AL Market · Yusif Eyvazov', () => LM('al')],
  ['SR Market (Səbuhi Raul)', () => LM('sr')],
  ['Старт · 16-cı Qaraçuxur küç.', () => world.spawn],
];
function yawToward(x, z) { const s = nav.snap(x, z); if (!s) return 0; const A = nav.nodes[s.a], B = nav.nodes[s.b]; return Math.atan2(-(B[0] - A[0]), -(B[1] - A[1])); }
function startAt(x, z) { const s = nav.snap(x, z); if (!s) return; car.place(s.x, s.z, yawToward(s.x, s.z)); camHeading = car.yaw; nav.cancel(); closeNav(); closeMenu(); toast('Вы на месте'); }
function goTo(name, p, via) { const ok = nav.go(name, p.x, p.z, via); closeNav(); closeMenu(); toast(ok ? 'Маршрут построен: ' + name : 'Маршрут не найден', 2200); }
function openNav() { $('navMenu').style.display = 'flex'; }
function closeNav() { $('navMenu').style.display = 'none'; }
{
  const L = $('navList');
  DEST.forEach(([name, get, flag], i) => {
    const row = document.createElement('div'); row.className = 'nd';
    row.innerHTML = `<span>${name}</span><button class="t">Старт тут</button><button>Ехать</button>`;
    const [bt, bg] = row.querySelectorAll('button');
    bt.onclick = () => { const p = get(); if (p) startAt(p.x, p.z); };
    bg.onclick = () => { const p = get(); if (!p) return; goTo(name.split(' ·')[0], p, flag === 'ahm' ? [-833, 1700] : null); };
    L.appendChild(row);
  });
  tap('bNav', () => openNav()); tap('navClose', () => closeNav()); tap('navCancel', () => { nav.cancel(); closeNav(); toast('Маршрут отменён'); });
}
addEventListener('keydown', (e) => { if (e.code === 'KeyN') { if ($('navMenu').style.display === 'flex') closeNav(); else openNav(); } });

let run = { idx: 0, t: 0, going: false, done: false, best: parseFloat(localStorage.getItem('qq-best') || '0') || 0 };
const fmt = (t) => `${Math.floor(t / 60)}:${(t % 60).toFixed(1).padStart(4, '0')}`;
function resetRun() {
  const s = world.spawn;
  car.place(s.x, s.z, s.yaw); car.setColor(car.colorIdx);
  camHeading = car.yaw;
  run = { idx: 0, t: 0, going: false, done: false, best: run.best };
  updateGates(); toast('Старт: 16-cı Qaraçuxur küç.');
}
function unstick() {
  const r = world.nearestRoadPoint(car.x, car.z, car.yaw);
  if (!r) return resetRun();
  car.place(r.x, r.z, r.yaw); camHeading = r.yaw; car.stuckT = 0; car.needUnstick = false;
  toast('Поставил на дорогу');
}
function updateGates() {
  world.gates.forEach((g, i) => {
    g.visible = !run.done && (i === run.idx || i === run.idx + 1);
    g.material.color.set(i === run.idx ? '#ffb020' : '#22d3ee');
    g.scale.setScalar(i === run.idx ? 1 : 0.85);
  });
}

// ------------------------------------------------------------ minimap
const mini = $('mini'), mg = mini.getContext('2d');
const MMS = 0.4, MMW = Math.round(SIZE * MMS);
const mmBase = document.createElement('canvas'); mmBase.width = mmBase.height = MMW;
{
  const g = mmBase.getContext('2d');
  g.scale(MMS, MMS);
  const X = (x) => x - CX + SIZE / 2, Z = (z) => z - CZ + SIZE / 2;
  g.fillStyle = 'rgba(20,26,36,0.92)'; g.fillRect(0, 0, SIZE, SIZE);
  g.fillStyle = 'rgba(150,150,150,0.5)';
  for (const b of data.buildings) {
    g.beginPath();
    for (let i = 0; i < b.p.length; i += 2) (i ? g.lineTo(X(b.p[i]), Z(b.p[i + 1])) : g.moveTo(X(b.p[i]), Z(b.p[i + 1])));
    g.fill();
  }
  g.lineCap = g.lineJoin = 'round';
  for (const r of data.roads) {
    if (r.t === 'footway' || r.t === 'path') continue;
    g.strokeStyle = r.id === data.mainStreet ? '#3fb6ff' : r.t === 'secondary' ? '#e8d27a' : r.t === 'tertiary' ? '#cfcfc4' : '#7c8594';
    g.lineWidth = r.id === data.mainStreet ? 9 : Math.max(3, r.w * 0.8);
    g.beginPath();
    r.p.forEach((q, i) => (i ? g.lineTo(X(q[0]), Z(q[1])) : g.moveTo(X(q[0]), Z(q[1]))));
    g.stroke();
  }
  g.fillStyle = '#ff7a59';
  for (const p of data.pois) { g.beginPath(); g.arc(X(p.p[0]), Z(p.p[1]), 5, 0, 7); g.fill(); }
}
function drawMini() {
  mg.clearRect(0, 0, 300, 300);
  mg.save();
  mg.translate(150, 150); mg.rotate(car.yaw); mg.scale(1.7, 1.7);
  mg.translate(-(car.x - CX + SIZE / 2), -(car.z - CZ + SIZE / 2));
  mg.drawImage(mmBase, 0, 0, SIZE, SIZE);
  world.checkpoints.forEach((c, i) => {
    if (run.done || i < run.idx) return;
    mg.fillStyle = i === run.idx ? '#ffb020' : '#22d3ee';
    mg.beginPath(); mg.arc(c.x - CX + SIZE / 2, c.z - CZ + SIZE / 2, i === run.idx ? 6 : 4, 0, 7); mg.fill();
  });
  nav.drawMini(mg, CX, CZ, SIZE);
  mg.restore();
  mg.fillStyle = '#fff'; mg.strokeStyle = '#000'; mg.lineWidth = 2;
  mg.beginPath(); mg.moveTo(150, 136); mg.lineTo(158, 160); mg.lineTo(150, 155); mg.lineTo(142, 160); mg.closePath(); mg.fill(); mg.stroke();
}

// ------------------------------------------------------------ camera
let camHeading = 0;
const camPos = new THREE.Vector3(), camLook = new THREE.Vector3();
const angDiff = (a, b) => { let d = b - a; while (d > Math.PI) d -= Math.PI * 2; while (d < -Math.PI) d += Math.PI * 2; return d; };
function updateCamera(dt, snap) {
  const sp = Math.abs(car.speed);
  const vAng = sp > 3 ? Math.atan2(-car.vx, -car.vz) + (car.speed < 0 ? Math.PI : 0) : car.yaw;
  const target = car.speed >= -0.5 ? car.yaw + angDiff(car.yaw, vAng) * 0.25 : car.yaw;
  camHeading += angDiff(camHeading, target) * (snap ? 1 : 1 - Math.exp(-(3.4 + sp * 0.05) * dt));
  const fx = -Math.sin(camHeading), fz = -Math.cos(camHeading);
  let tp, tl, fov;
  if (camMode === 1) { // hood / driver
    const cy = car.yaw;
    tp = new THREE.Vector3(car.x - Math.sin(cy) * -0.15 + Math.cos(cy) * -0.32, car.gy + 1.22 + car.pitch * 2, car.z - Math.cos(cy) * -0.15 - Math.sin(cy) * -0.32);
    tl = new THREE.Vector3(car.x - Math.sin(cy) * 12, car.gy + 1.1, car.z - Math.cos(cy) * 12);
    camera.position.copy(tp); camera.lookAt(tl); camera.rotateZ(-car.roll * 1.5);
    fov = 70 + sp * 0.25;
    car.group.visible = true;
  } else {
    const dist = (camMode === 2 ? 11.5 : 6.6) + sp * 0.035;
    const h = camMode === 2 ? 4.8 : 2.35 + sp * 0.008;
    tp = new THREE.Vector3(car.x - fx * dist, Math.max(car.gy + h, Terrain.h(car.x - fx * dist, car.z - fz * dist) + 1.2), car.z - fz * dist);
    tl = new THREE.Vector3(car.x + fx * 4.5, car.gy + 1.2, car.z + fz * 4.5);
    camPos.lerp(tp, snap ? 1 : 1 - Math.exp(-14 * dt));
    camLook.lerp(tl, snap ? 1 : 1 - Math.exp(-14 * dt));
    camera.position.copy(camPos);
    camera.lookAt(camLook);
    fov = 62 + Math.min(sp, 45) * 0.35;
    car.group.visible = true;
  }
  if (Math.abs(camera.fov - fov) > 0.05) { camera.fov = damp(camera.fov, fov, 4, dt); camera.updateProjectionMatrix(); }
}

// ------------------------------------------------------------ main loop
const clock = new THREE.Clock();
let t = 0, hudT = 0, lastCrash = 0;
applyPreset(wxIdx);
car.setColor(8);
resetRun();
ground.ensureTiles(car.x, car.z, true);
updateCamera(0.016, true);
$('load').style.display = 'none';
if (params.get('auto')) { $('go').click(); }
if (params.get('cam')) camMode = parseInt(params.get('cam'), 10);
if (params.get('thr')) auto.throttle = parseFloat(params.get('thr'));

function frame() {
  let dt = Math.min(clock.getDelta(), 0.05);
  if (menuOpen && !params.get('auto')) dt = 0.0001;
  t += dt;
  const inp = readInput();
  if (!menuOpen) {
    car.update(dt, inp, world, currentPreset.wet);
    if (car.crash > 0 && t - lastCrash > 0.3) { sound.thump(car.crash); lastCrash = t; }
    if (car.needUnstick) unstick();
    if (!world.inBounds(car.x, car.z)) { car.place(world.spawn.x, world.spawn.z, world.spawn.yaw); toast('Край карты'); }
    // run logic
    if (!run.done) {
      if (!run.going && Math.abs(car.speed) > 1.5) run.going = true;
      if (run.going) run.t += dt;
      const c = world.checkpoints[run.idx];
      if (c && Math.hypot(c.x - car.x, c.z - car.z) < 6.5) {
        run.idx++;
        if (c.finish) {
          run.done = true;
          if (!run.best || run.t < run.best) { run.best = run.t; localStorage.setItem('qq-best', String(run.t)); toast(`Финиш! ${fmt(run.t)} — новый рекорд!`, 4500); }
          else toast(`Финиш! ${fmt(run.t)}`, 4000);
        } else toast(`Чекпоинт ${run.idx}/${world.checkpoints.length} · ${fmt(run.t)}`);
        updateGates();
      }
    }
  }
  updateCamera(dt, false);
  world.update(dt, t, car, currentPreset.lamps > 0.3);
  crowd.update(dt, car);
  nav.update(dt, car);
  sky.update(t, camera.position);
  rain.update(t, camera.position, !!currentPreset.rain);
  ground.update(t, camera.position, car.x, car.z);
  // sun follows car
  const sd = sky.uniforms.uSunDir.value;
  sun.position.set(car.x + sd.x * 150, car.gy + sd.y * 150 + 20, car.z + sd.z * 150);
  sun.target.position.set(car.x, car.gy, car.z);
  if (!menuOpen || params.get('auto')) sound.update(car, currentPreset.rain, currentPreset.wet);
  Vignette.uniforms.uTime.value = t;
  world.gates.forEach((g) => { if (g.visible) g.rotation.z += dt * 0.8; });
  if (toastT > 0) { toastT -= dt; if (toastT <= 0) $('toast').style.opacity = 0; }
  hudT -= dt;
  if (hudT <= 0 && started) {
    hudT = 0.1;
    $('kmh').textContent = Math.round(Math.abs(car.speed) * 3.6);
    $('gear').textContent = car.speed < -0.5 ? 'R' : Math.abs(car.speed) < 0.4 ? 'N' : car.gear;
    const nm = world.nameAt(car.x, car.z);
    const poi = world.nearPoi(car.x, car.z, 28);
    $('street').textContent = nm || '—';
    const mi = world.matchInfo ? world.matchInfo(car.x, car.z) : null;
    $('poi').textContent = mi || (poi ? `${poi.ic} ${poi.n}` : '');
    $('poi').style.display = (mi || poi) ? 'block' : 'none';
    $('run').innerHTML = run.done ? `🏁 ${fmt(run.t)}` + (run.best ? `<br>Рекорд ${fmt(run.best)}` : '')
      : `⏱ ${fmt(run.t)}<br>Чекпоинт ${Math.min(run.idx + 1, world.checkpoints.length)}/${world.checkpoints.length}` + (run.best ? `<br>Рекорд ${fmt(run.best)}` : '');
    drawMini();
  }
  if (composer) composer.render(); else renderer.render(scene, camera);
}
renderer.setAnimationLoop(frame);

addEventListener('resize', () => {
  renderer.setSize(innerWidth, innerHeight, false);
  camera.aspect = innerWidth / innerHeight; camera.updateProjectionMatrix();
  if (composer) { composer.setSize(innerWidth, innerHeight); }
  ground.resize(Q);
});
document.addEventListener('visibilitychange', () => { if (document.hidden && !menuOpen) openMenu(); });

window.__nav = nav;
window.__g = { car, world, camera, scene, renderer, auto, applyPreset, get t() { return t; }, stats: world.stats, setCam: (m) => { camMode = m; } };
console.log('world', JSON.stringify(world.stats));
