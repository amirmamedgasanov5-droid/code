// Hand-modelled landmarks, rebuilt from the user's own reference photos (colours, forms, signs).
// Footprints come from real map data; facades are procedural canvases (no third-party imagery is embedded).
import * as THREE from 'three';
import { mulberry32 } from './util.js';

const mk = (w, h) => { const c = document.createElement('canvas'); c.width = w; c.height = h; return c; };
function tex(c, rep = true) {
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8;
  if (rep) { t.wrapS = t.wrapT = THREE.RepeatWrapping; }
  return t;
}
function emTex(c) { const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.wrapS = t.wrapT = THREE.RepeatWrapping; return t; }
const grain = (g, W, H, rnd, n, a = 0.08) => {
  for (let i = 0; i < n; i++) { const v = rnd() * 255 | 0; g.fillStyle = `rgba(${v},${v},${v},${a * rnd()})`; g.fillRect(rnd() * W, rnd() * H, 1 + rnd() * 3, 1 + rnd() * 3); }
};

// ---------- facade tiles (all sizes in metres -> px at 32 px/m) ----------
const PX = 32;
/** OMİD-style tower: vertical stripes teal / white / orange, orange balconies. Tile = 6 columns (3.2 m) x 2 floors */
function omidTile() {
  const rnd = mulberry32(11), cols = ['#3f8f9a', '#f1ede3', '#e9b46a', '#f1ede3', '#3f8f9a', '#e9b46a'];
  const CW = 3.2 * PX, FH = 3.0 * PX, W = cols.length * CW, H = 2 * FH;
  const c = mk(W, H), g = c.getContext('2d'), e = mk(W, H), ge = e.getContext('2d');
  ge.fillStyle = '#000'; ge.fillRect(0, 0, W, H);
  cols.forEach((col, i) => { g.fillStyle = col; g.fillRect(i * CW, 0, CW, H); });
  grain(g, W, H, rnd, 6000, 0.1);
  for (let f = 0; f < 2; f++) for (let i = 0; i < cols.length; i++) {
    const x = i * CW, y = f * FH;
    const wx = x + CW * 0.28, wy = y + FH * 0.2, ww = CW * 0.44, wh = FH * 0.55;
    g.fillStyle = '#6e4a3a'; g.fillRect(wx - 5, wy - 5, ww + 10, wh + 10);
    const gr = g.createLinearGradient(wx, wy, wx + ww, wy + wh); gr.addColorStop(0, '#5a7084'); gr.addColorStop(1, '#2a3846');
    g.fillStyle = gr; g.fillRect(wx, wy, ww, wh);
    g.fillStyle = '#f1ede3'; g.fillRect(wx + ww / 2 - 2, wy, 4, wh); g.fillRect(wx, wy + wh * 0.38, ww, 4);
    if (rnd() < 0.5) { ge.fillStyle = rnd() < 0.5 ? '#ffd98a' : '#cfe4ff'; ge.fillRect(wx, wy, ww, wh); }
    if (cols[i] === '#e9b46a') { // balcony slab
      g.fillStyle = '#d99e52'; g.fillRect(x + 4, y + FH * 0.82, CW - 8, FH * 0.14);
      g.fillStyle = 'rgba(0,0,0,0.25)'; g.fillRect(x + 4, y + FH * 0.96, CW - 8, 3);
    }
  }
  // blue glazed stair strip on the teal columns
  g.fillStyle = 'rgba(40,80,200,0.55)'; g.fillRect(CW * 0.2 + 4 * CW, 0, CW * 0.6, H);
  return { map: tex(c), em: emTex(e), w: W / PX, h: H / PX };
}
/** Soviet panel block (as in the AL Market street photos): grey-beige concrete, patterned balcony parapets, coloured loggias. Tile = 4 bays x 3 floors */
function panelTile() {
  const rnd = mulberry32(23), BW = 3.6 * PX, FH = 3.0 * PX, W = 4 * BW, H = 3 * FH;
  const c = mk(W, H), g = c.getContext('2d'), e = mk(W, H), ge = e.getContext('2d');
  g.fillStyle = '#b9b2a2'; g.fillRect(0, 0, W, H); ge.fillStyle = '#000'; ge.fillRect(0, 0, W, H);
  grain(g, W, H, rnd, 14000, 0.14);
  const loggia = ['#cbbfae', '#d9d3c6', '#9fb8d6', '#b8d4b4', '#e0b6b0', '#c9c2b4', '#8d8a82'];
  for (let f = 0; f < 3; f++) for (let b = 0; b < 4; b++) {
    const x = b * BW, y = f * FH;
    if ((b + f) % 2 === 0) { // loggia / balcony bay
      g.fillStyle = loggia[(rnd() * loggia.length) | 0]; g.fillRect(x + 6, y + 6, BW - 12, FH * 0.78);
      g.fillStyle = 'rgba(20,20,25,0.35)'; g.fillRect(x + 6, y + 6, BW - 12, FH * 0.16);
      // patterned parapet (stone-pattern panels)
      g.fillStyle = '#cfc7b4'; g.fillRect(x + 4, y + FH * 0.72, BW - 8, FH * 0.24);
      g.strokeStyle = 'rgba(90,84,70,0.55)'; g.lineWidth = 1.5;
      for (let k = 0; k < 8; k++) { g.beginPath(); g.moveTo(x + 8 + k * (BW - 16) / 8, y + FH * 0.74); g.lineTo(x + 8 + (k + 0.5) * (BW - 16) / 8, y + FH * 0.94); g.stroke(); }
      if (rnd() < 0.5) { g.fillStyle = 'rgba(255,255,255,0.35)'; g.fillRect(x + BW * 0.3, y + FH * 0.25, BW * 0.4, FH * 0.35); }
    }
    const wx = x + BW * 0.3 + ((b + f) % 2 ? 0 : 0), wy = y + FH * 0.22, ww = BW * 0.4, wh = FH * 0.46;
    if ((b + f) % 2) {
      g.fillStyle = '#e8e4da'; g.fillRect(wx - 4, wy - 4, ww + 8, wh + 8);
      g.fillStyle = rnd() < 0.5 ? '#2b3a4a' : '#4a3a30'; g.fillRect(wx, wy, ww, wh);
      g.fillStyle = '#e8e4da'; g.fillRect(wx + ww / 2 - 1.5, wy, 3, wh);
      if (rnd() < 0.4) { ge.fillStyle = '#ffd98a'; ge.fillRect(wx, wy, ww, wh); }
    }
    if (rnd() < 0.18) { g.fillStyle = '#d8d8d4'; g.fillRect(x + BW * 0.62, y + FH * 0.55, 18, 14); } // AC unit
  }
  g.strokeStyle = 'rgba(60,56,50,0.25)'; g.lineWidth = 1.2;
  for (let y = 0; y <= H; y += FH) { g.beginPath(); g.moveTo(0, y); g.lineTo(W, y); g.stroke(); }
  return { map: tex(c), em: emTex(e), w: W / PX, h: H / PX };
}
/** Bull Gym: beige stone cladding with horizontal grooves, teal tinted glazing band on upper floors, glass shopfront. Tile = 6 m x 3.6 m */
function gymTile(upper) {
  const rnd = mulberry32(31), W = 6 * PX, H = 3.6 * PX;
  const c = mk(W, H), g = c.getContext('2d'), e = mk(W, H), ge = e.getContext('2d');
  ge.fillStyle = '#000'; ge.fillRect(0, 0, W, H);
  g.fillStyle = '#cdb88e'; g.fillRect(0, 0, W, H); grain(g, W, H, rnd, 6000, 0.12);
  g.strokeStyle = 'rgba(110,90,60,0.35)'; g.lineWidth = 1.5;
  for (let y = 6; y < H; y += 14) { g.beginPath(); g.moveTo(0, y); g.lineTo(W, y); g.stroke(); }
  if (upper) {
    g.fillStyle = '#e9e5d8'; g.fillRect(8, 22, W - 16, H - 44);
    for (let i = 0; i < 3; i++) {
      const x = 14 + i * ((W - 28) / 3), w = (W - 28) / 3 - 6;
      const gr = g.createLinearGradient(x, 0, x + w, H); gr.addColorStop(0, '#3d8a86'); gr.addColorStop(1, '#245a60');
      g.fillStyle = gr; g.fillRect(x, 30, w, H - 60);
      g.fillStyle = 'rgba(255,255,255,0.18)'; g.fillRect(x + 6, 34, 8, H - 68);
      ge.fillStyle = '#9fd8d0'; ge.fillRect(x, 30, w, H - 60);
    }
  } else {
    for (let i = 0; i < 3; i++) {
      const x = 10 + i * ((W - 20) / 3), w = (W - 20) / 3 - 8;
      const gr = g.createLinearGradient(x, 0, x + w, H); gr.addColorStop(0, '#6d7f84'); gr.addColorStop(1, '#313b40');
      g.fillStyle = '#f0eee8'; g.fillRect(x - 3, 14, w + 6, H - 14);
      g.fillStyle = gr; g.fillRect(x, 18, w, H - 22);
      g.fillStyle = 'rgba(255,255,255,0.14)'; g.fillRect(x + 8, 20, 10, H - 26);
      ge.fillStyle = '#ffe2b0'; ge.fillRect(x, 18, w, H - 22);
    }
  }
  return { map: tex(c), em: emTex(e), w: 6, h: 3.6 };
}
/** the AL-Market building: two-storey, blue-grey plaster ground floor + cream upper, window surrounds, AC unit */
function alTile() {
  const rnd = mulberry32(41), W = 6 * PX, H = 6.4 * PX;
  const c = mk(W, H), g = c.getContext('2d'), e = mk(W, H), ge = e.getContext('2d');
  ge.fillStyle = '#000'; ge.fillRect(0, 0, W, H);
  g.fillStyle = '#e4d6a8'; g.fillRect(0, 0, W, H);
  g.fillStyle = '#5d6b7d'; g.fillRect(0, H * 0.5, W, H * 0.5);
  grain(g, W, H, rnd, 9000, 0.14);
  for (let i = 0; i < 2; i++) {
    const x = 14 + i * 94, wy = 20, ww = 60, wh = 78;
    g.fillStyle = '#a99d7b'; g.fillRect(x - 8, wy - 8, ww + 16, wh + 16);
    g.fillStyle = '#2c3640'; g.fillRect(x, wy, ww, wh); g.fillStyle = '#d8d2c2'; g.fillRect(x + ww / 2 - 2, wy, 4, wh);
    if (rnd() < 0.5) { ge.fillStyle = '#ffd98a'; ge.fillRect(x, wy, ww, wh); }
    g.fillStyle = '#7d8aa0'; g.fillRect(x - 8, H * 0.5 + 22, ww + 16, wh + 6);
    g.fillStyle = '#242c36'; g.fillRect(x, H * 0.5 + 30, ww, wh - 10);
  }
  return { map: tex(c), em: emTex(e), w: 6, h: 6.4 };
}
/** the user's house: bare grey cement render, brown framed windows */
function domTile() {
  const rnd = mulberry32(53), W = 6 * PX, H = 3.2 * PX;
  const c = mk(W, H), g = c.getContext('2d');
  g.fillStyle = '#8f9390'; g.fillRect(0, 0, W, H);
  for (let i = 0; i < 40; i++) { g.fillStyle = `rgba(${rnd() < 0.5 ? '60,64,62' : '170,172,166'},${0.05 + rnd() * 0.1})`; g.fillRect(rnd() * W, rnd() * H, 20 + rnd() * 60, 10 + rnd() * 50); }
  grain(g, W, H, rnd, 9000, 0.12);
  const x = 40, y = 26, w = 110, h = 62;
  g.fillStyle = '#7a4a2e'; g.fillRect(x - 5, y - 5, w + 10, h + 10);
  g.fillStyle = '#7d8c96'; g.fillRect(x, y, w, h);
  g.fillStyle = '#7a4a2e'; g.fillRect(x + w / 2 - 2, y, 4, h); g.fillRect(x, y + h / 2, w, 4);
  return { map: tex(c), em: null, w: 6, h: 3.2 };
}

// ---------- signs ----------
function signCanvas(kind) {
  const W = 1024, H = 256, c = mk(W, H), g = c.getContext('2d');
  g.textBaseline = 'middle'; g.textAlign = 'center';
  if (kind === 'bull') {
    g.fillStyle = '#6b5a43'; g.fillRect(0, 0, W, H);
    g.fillStyle = '#e8b72a'; g.font = '900 150px Impact, "Arial Black", sans-serif'; g.fillText('BULL GYM', W / 2 + 40, H / 2 + 6);
    g.fillStyle = '#16140f'; g.beginPath(); g.arc(120, 128, 58, 0, 7); g.fill();
    g.strokeStyle = '#e8b72a'; g.lineWidth = 16; g.lineCap = 'round'; g.beginPath(); g.moveTo(80, 160); g.quadraticCurveTo(90, 70, 150, 90); g.stroke();
    g.fillStyle = '#e8b72a'; g.beginPath(); g.arc(150, 90, 14, 0, 7); g.fill();
  } else if (kind === 'omid') {
    g.fillStyle = '#fff'; g.fillRect(0, 0, W, H); g.fillStyle = '#d3161b'; g.fillRect(0, 0, W, 26); g.fillRect(0, H - 26, W, 26);
    g.font = '900 170px Arial, sans-serif'; g.fillText('OMİD', W / 2, H / 2 + 6);
  } else if (kind === 'al') {
    g.fillStyle = '#fff'; g.fillRect(0, 0, W, H); g.strokeStyle = '#d3161b'; g.lineWidth = 18; g.strokeRect(10, 10, W - 20, H - 20);
    g.fillStyle = '#d3161b'; g.font = '900 200px Arial, sans-serif'; g.fillText('AL', W / 2, H / 2 + 6);
  } else if (kind === 'sr') {
    const gr = g.createLinearGradient(0, 0, W, 0); gr.addColorStop(0, '#d8262c'); gr.addColorStop(0.55, '#d8262c'); gr.addColorStop(0.56, '#e9962a'); gr.addColorStop(1, '#e9962a');
    g.fillStyle = gr; g.fillRect(0, 0, W, H);
    g.fillStyle = '#ffd23a'; g.font = '900 64px Arial, sans-serif'; g.fillText('SƏBUHİ RAUL', 300, 70);
    g.fillStyle = '#fff'; g.font = '900 120px Arial, sans-serif'; g.fillText('MARKET', 300, 180);
    g.fillStyle = '#fff'; g.font = '900 90px Arial, sans-serif'; g.fillText('SR', 880, 100);
  }
  const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8; return t;
}

/** which footprint becomes which landmark: [x, z, radius, minArea, maxArea, kind] — positions from public place data + the user's map screenshots */
export const LANDMARK_SPECS = [
  { kind: 'bull', x: -2716, z: -2526, r: 70, min: 120, max: 4000 },
  { kind: 'omid', x: -1676, z: 1284, r: 90, min: 700, max: 20000 },
  { kind: 'al', x: -233, z: 160, r: 40, min: 40, max: 600 },
  { kind: 'panel', x: -233, z: 160, r: 110, min: 450, max: 4000, skipKind: 'al' },
  { kind: 'dom', x: -24, z: 36, r: 45, min: 60, max: 400 },
];

/** Build one landmark mesh group from a footprint polygon. Returns Group (added by caller). */
export function buildLandmark(spec, poly, base, hBld, H, helpers) {
  const kind = spec.kind, grp = new THREE.Group();
  const { cx, cz, ang, hx, hz } = helpers.obb(poly);
  const T = (u, v) => [cx + u * Math.cos(ang) - v * Math.sin(ang), cz + u * Math.sin(ang) + v * Math.cos(ang)];
  const mat = (t, rough = 0.88) => new THREE.MeshStandardMaterial({ map: t.map, emissiveMap: t.em || null, emissive: t.em ? '#ffffff' : '#000000', emissiveIntensity: 0, roughness: rough });
  const mats = [];
  const wallsFor = (p, y0, y1, t, extraRepeat = 1) => {
    const pos = [], uv = [], nor = [];
    let u = 0;
    for (let i = 0; i < p.length; i++) {
      const a = p[i], b = p[(i + 1) % p.length], dx = b[0] - a[0], dz = b[1] - a[1], len = Math.hypot(dx, dz);
      if (len < 0.01) continue;
      const n = [dz / len, 0, -dx / len];
      const u0 = u / t.w, u1 = (u + len) / t.w, v0 = 0, v1 = (y1 - y0) / t.h;
      const q = [[a[0], y0, a[1], u0, v0], [a[0], y1, a[1], u0, v1], [b[0], y1, b[1], u1, v1], [b[0], y0, b[1], u1, v0]];
      for (const k of [0, 1, 2, 0, 2, 3]) { pos.push(q[k][0], q[k][1], q[k][2]); uv.push(q[k][3], q[k][4]); nor.push(...n); }
      u += len;
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3));
    g.setAttribute('uv', new THREE.Float32BufferAttribute(uv, 2));
    g.setAttribute('normal', new THREE.Float32BufferAttribute(nor, 3));
    const m = mat(t); mats.push(m);
    const me = new THREE.Mesh(g, m); me.castShadow = me.receiveShadow = true; grp.add(me); return me;
  };
  const flat = (p, y, col) => {
    const tri = THREE.ShapeUtils.triangulateShape(p.map((q) => new THREE.Vector2(q[0], q[1])), []);
    const pos = [];
    for (const t of tri) for (const k of [t[0], t[2], t[1]]) pos.push(p[k][0], y, p[k][1]);
    const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3)); g.computeVertexNormals();
    const me = new THREE.Mesh(g, new THREE.MeshStandardMaterial({ color: col, roughness: 0.9 })); me.receiveShadow = true; grp.add(me);
  };
  const box = (u, v, w, d, y0, y1, col, rough = 0.8, metal = 0) => {
    const m = new THREE.Mesh(new THREE.BoxGeometry(w, y1 - y0, d), new THREE.MeshStandardMaterial({ color: col, roughness: rough, metalness: metal }));
    const [x, z] = T(u, v); m.position.set(x, y0 + (y1 - y0) / 2, z); m.rotation.y = -ang; m.castShadow = m.receiveShadow = true; grp.add(m); return m;
  };
  const sign = (kind2, u, v, w, h, y, rotY) => {
    const m = new THREE.Mesh(new THREE.PlaneGeometry(w, h), new THREE.MeshStandardMaterial({ map: signCanvas(kind2), emissive: '#ffffff', emissiveMap: signCanvas(kind2), emissiveIntensity: 0.4, roughness: 0.5 }));
    const [x, z] = T(u, v); m.position.set(x, y, z); m.rotation.y = rotY; grp.add(m); mats.push(m.material); m.material.userData.sign = true; return m;
  };
  const faceDir = helpers.roadFacing(cx, cz, ang, hx, hz); // {side: +1/-1 on local z axis}
  const sd = faceDir.side, rotSign = sd > 0 ? 0 : Math.PI;
  const yaw = -ang + rotSign;
  const roofHip = (rw, rd, y, rh, col, over = 0.5) => {
    const g = new THREE.BufferGeometry();
    const ex = rw / 2 + over, ez = rd / 2 + over, rl = Math.max(0, ex - ez);
    const P = (u, v, h) => { const [x, z] = T(u, v); return [x, h, z]; };
    const A = P(-ex, -ez, y), B = P(ex, -ez, y), C = P(ex, ez, y), D = P(-ex, ez, y), R0 = P(-rl, 0, y + rh), R1 = P(rl, 0, y + rh);
    const pos = [];
    const push = (...v) => v.forEach((p) => pos.push(...p));
    push(A, B, R1, A, R1, R0, D, R0, R1, D, R1, C, B, C, R1, A, R0, D);
    g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3)); g.computeVertexNormals();
    const m = new THREE.Mesh(g, new THREE.MeshStandardMaterial({ color: col, roughness: 0.55, metalness: 0.25, side: THREE.DoubleSide }));
    m.castShadow = m.receiveShadow = true; grp.add(m);
  };

  if (kind === 'omid') {
    const t = omidTile(), floors = 16, h = floors * 3.0 + 0.6, y0 = base, g0 = 4.4;
    wallsFor(poly, y0 - 1, y0 + g0, gymTile(false)); // shopfront podium
    wallsFor(poly, y0 + g0, y0 + h, t);
    flat(poly, y0 + h, '#7d7f80');
    sign('omid', 0, sd * (hz + 0.15), Math.min(9, hx), 1.6, y0 + 4.9, yaw);
  } else if (kind === 'panel') {
    const t = panelTile(), floors = 9, h = floors * 3.0, g0 = 3.2;
    const plinth = { ...stoneTile(), w: 4, h: 3.2 };
    wallsFor(poly, base - 1, base + g0, plinth);
    wallsFor(poly, base + g0, base + h, t);
    flat(poly, base + h, '#77787a');
  } else if (kind === 'al') {
    const t = alTile(), h = 6.4;
    wallsFor(poly, base - 0.8, base + h, t);
    roofHip(hx * 2, hz * 2, base + h, 1.8, '#3f6a4a', 0.5);
    sign('al', hx * 0.2, sd * (hz + 0.25), 1.5, 1.5, base + 3.5, yaw);
    const box2 = box(hx * 0.6, sd * (hz + 0.3), 0.9, 0.35, base + 4.6, base + 5.4, '#dcdcd8'); box2.castShadow = false; // AC unit
  } else if (kind === 'bull') {
    const t0 = gymTile(false), t1 = gymTile(true), h = 11.4, g0 = 4.0;
    wallsFor(poly, base - 0.6, base + g0, t0);
    wallsFor(poly, base + g0, base + h, t1);
    flat(poly, base + h, '#6a6a68');
    // projecting soffit + cornice over the shopfront (as in the photo)
    box(0, sd * (hz + 0.5), hx * 2, 1.0, base + g0 - 0.25, base + g0 + 0.15, '#7b5a3a', 0.7);
    sign('bull', 0, sd * (hz + 1.05), Math.min(hx * 1.6, 11), Math.min(hx * 1.6, 11) / 4, base + g0 + 1.2, yaw);
  } else if (kind === 'dom') {
    const t = domTile(), h = 3.3;
    wallsFor(poly, base - 0.4, base + h, t);
    roofHip(hx * 2, hz * 2, base + h, 1.7, '#5b3030', 0.45);
    // porch + white railing stair on the street-side, dormer with triangular window
    const dm = new THREE.Mesh(new THREE.ConeGeometry(1.2, 1.2, 4), new THREE.MeshStandardMaterial({ color: '#6a3a2e', roughness: 0.6 }));
    const [dx, dz] = T(0, sd * hz * 0.55); dm.position.set(dx, base + h + 1.4, dz); dm.rotation.y = -ang + Math.PI / 4; grp.add(dm);
    box(hx * 0.2, sd * (hz + 1.0), hx * 1.1, 2.0, base + 1.1, base + 1.25, '#9a9d9a');
    for (let i = 0; i <= 8; i++) box(-hx * 0.35 + i * hx * 1.1 / 8 * 0.9, sd * (hz + 1.95), 0.05, 0.05, base + 1.25, base + 2.1, '#f4f4f4');
    box(hx * 0.2, sd * (hz + 1.95), hx * 1.0, 0.07, base + 2.05, base + 2.12, '#f4f4f4');
    // courtyard gate: dark metal, in the plot wall
    box(0, sd * (hz + 9), 3.2, 0.12, base, base + 2.1, '#2a2a2c', 0.6, 0.5);
    box(-3.2, sd * (hz + 9), 3.2, 0.3, base, base + 2.0, '#7c807c'); box(3.2, sd * (hz + 9), 3.2, 0.3, base, base + 2.0, '#7c807c');
  }
  grp.userData.mats = mats;
  return grp;
}

const stoneTile = () => {
  const rnd = mulberry32(7), W = 128, H = 96, c = mk(W, H), g = c.getContext('2d');
  g.fillStyle = '#d6cfc0'; g.fillRect(0, 0, W, H); grain(g, W, H, rnd, 2500, 0.15);
  g.strokeStyle = 'rgba(90,84,70,0.5)'; g.lineWidth = 1;
  for (let y = 0; y < H; y += 24) for (let x = (y / 24) % 2 ? 0 : 16; x < W; x += 32) g.strokeRect(x, y, 32, 24);
  return { map: tex(c), em: null };
};

/** standalone kiosk: SR Market (green corrugated fence, orange-red box sign, yellow barred gate with balls) */
export function buildSRMarket(x, z, yaw, gy) {
  const g = new THREE.Group();
  const fence = new THREE.Mesh(new THREE.BoxGeometry(3.4, 2.6, 0.12), new THREE.MeshStandardMaterial({ color: '#1e5a44', roughness: 0.6, metalness: 0.4 }));
  fence.position.set(-1.8, 1.3, 0); g.add(fence);
  const gate = new THREE.Mesh(new THREE.BoxGeometry(2.4, 2.4, 0.08), new THREE.MeshStandardMaterial({ color: '#f0a62a', roughness: 0.6 }));
  gate.position.set(1.3, 1.2, 0.05); g.add(gate);
  const doorway = new THREE.Mesh(new THREE.BoxGeometry(1.1, 2.1, 0.14), new THREE.MeshStandardMaterial({ color: '#0b0b0c', roughness: 0.4 }));
  doorway.position.set(-0.2, 1.05, 0); g.add(doorway);
  const t = signCanvas('sr');
  const sg = new THREE.Mesh(new THREE.BoxGeometry(4.4, 1.2, 0.25), new THREE.MeshStandardMaterial({ map: t, emissive: '#ffffff', emissiveMap: t, emissiveIntensity: 0.35 }));
  sg.position.set(-0.4, 3.2, 0.1); g.add(sg);
  for (let i = 0; i < 4; i++) { const b = new THREE.Mesh(new THREE.SphereGeometry(0.2, 10, 8), new THREE.MeshStandardMaterial({ color: i % 2 ? '#f2f2f2' : '#e6e6e6', roughness: 0.7 })); b.position.set(1.0 + (i % 2) * 0.35, 0.8 + i * 0.35, 0.22); g.add(b); }
  g.position.set(x, gy, z); g.rotation.y = yaw;
  g.traverse((o) => { if (o.isMesh) { o.castShadow = true; o.receiveShadow = true; } });
  return g;
}
