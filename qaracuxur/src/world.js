import * as THREE from 'three';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';
import { mulberry32, polyArea, pointInPoly, Grid, segDist } from './util.js';
import { facadeTexture, glowTexture, signTexture, flagTexture, roofTexture, shopSignTexture } from './textures.js';
import { CX, CZ, SIZE } from './ground.js';
import { Terrain } from './terrain.js';
const H = (x, z) => Terrain.h(x, z);
import { carGeometries, CAR_COLORS } from './car.js';
import { MODELS, pickModel, modelGeometry } from './carmodels.js';
import { LANDMARK_SPECS, buildLandmark, buildSRMarket } from './landmarks.js';

const HALF = SIZE / 2;
const LAMP_ROADS = new Set(['living_street', 'residential', 'tertiary', 'unclassified', 'secondary']);
const TINTS = ['#e9dfc8', '#d8c9a5', '#efe9da', '#cdb88e', '#e4cfae', '#bfc2b8', '#e7d4b8', '#d9bda0', '#f2eee4', '#c8b79a', '#b9a58a', '#e0d0c0'];
// roof colour mix read off the user's satellite screenshots: mostly grey-brown/dark metal tile, ~1/4 orange, some green/blue/teal/red
const ROOFS = ['#5b5650', '#6a6058', '#4f4a47', '#5e5a55', '#3f3c3d', '#6d655c', '#4a4543', '#c0562f', '#bf5a34', '#b84e2c', '#a8452c', '#5f7a63', '#4a72b8', '#6aa8b0', '#8a3a30'];
const CHUNK = 250;
const PANEL = ['#cbbfa6', '#d1c7b0', '#c2b9a6', '#bdb7aa', '#d6c9ae']; // Soviet-era panel blocks, as seen on Mapillary

/** growable typed-array geometry accumulator (21k buildings need to stay lean) */
class Bucket {
  constructor() { this.n = 0; this.cap = 1 << 12; this.alloc(); }
  alloc() {
    this.p = new Float32Array(this.cap * 3); this.nr = new Float32Array(this.cap * 3);
    this.uv = new Float32Array(this.cap * 2); this.c = new Float32Array(this.cap * 3);
  }
  grow() {
    const o = [this.p, this.nr, this.uv, this.c];
    this.cap *= 2; this.alloc();
    this.p.set(o[0]); this.nr.set(o[1]); this.uv.set(o[2]); this.c.set(o[3]);
  }
  vert(a, n, u, col) {
    if (this.n >= this.cap) this.grow();
    const i = this.n++;
    this.p[i * 3] = a[0]; this.p[i * 3 + 1] = a[1]; this.p[i * 3 + 2] = a[2];
    this.nr[i * 3] = n[0]; this.nr[i * 3 + 1] = n[1]; this.nr[i * 3 + 2] = n[2];
    this.uv[i * 2] = u[0]; this.uv[i * 2 + 1] = u[1];
    this.c[i * 3] = col.r; this.c[i * 3 + 1] = col.g; this.c[i * 3 + 2] = col.b;
  }
  tri(a, b, c, n, ua, ub, uc, col) { this.vert(a, n, ua, col); this.vert(b, n, ub, col); this.vert(c, n, uc, col); }
  quad(a, b, c, d, n, ua, ub, uc, ud, col) { this.tri(a, b, c, n, ua, ub, uc, col); this.tri(a, c, d, n, ua, uc, ud, col); }
  build() {
    if (!this.n) return null;
    const g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.BufferAttribute(this.p.slice(0, this.n * 3), 3));
    g.setAttribute('normal', new THREE.BufferAttribute(this.nr.slice(0, this.n * 3), 3));
    g.setAttribute('uv', new THREE.BufferAttribute(this.uv.slice(0, this.n * 2), 2));
    g.setAttribute('color', new THREE.BufferAttribute(this.c.slice(0, this.n * 3), 3));
    g.computeBoundingSphere();
    return g;
  }
}

function jitterCol(hex, rnd, a = 0.06) {
  const c = new THREE.Color(hex);
  c.multiplyScalar(1 + (rnd() - 0.5) * a * 2).convertSRGBToLinear();
  return c;
}

export function buildWorld(scene, data, opts) {
  const rnd = mulberry32(2024);
  const aniso = opts.aniso || 8;
  const world = { group: new THREE.Group(), lampPos: [], checkpoints: [], stats: {} };
  scene.add(world.group);

  const inb = (x, z) => Math.abs(x - CX) < HALF - 4 && Math.abs(z - CZ) < HALF - 4;
  const roads = data.roads.filter((r) => r.p.some((q) => inb(q[0], q[1])));
  const solid = new Grid(CX, CZ, HALF, 1.0); // 0 free, 1 building/wall/tree/parked car

  // ---------- road index (names, nearest point) ----------
  const segs = [];
  const CELL = 40, sidx = new Map();
  for (const r of roads) for (let i = 0; i < r.p.length - 1; i++) {
    const s = { ax: r.p[i][0], az: r.p[i][1], bx: r.p[i + 1][0], bz: r.p[i + 1][1], n: r.n, t: r.t, w: r.w, rid: r.id };
    segs.push(s);
    const x0 = Math.floor(Math.min(s.ax, s.bx) / CELL), x1 = Math.floor(Math.max(s.ax, s.bx) / CELL);
    const z0 = Math.floor(Math.min(s.az, s.bz) / CELL), z1 = Math.floor(Math.max(s.az, s.bz) / CELL);
    for (let a = x0; a <= x1; a++) for (let b = z0; b <= z1; b++) {
      const k = a + ',' + b; if (!sidx.has(k)) sidx.set(k, []); sidx.get(k).push(s);
    }
  }
  const TYPE_NAME = { living_street: 'Küçə', service: 'Xidmət yolu', residential: 'Küçə', tertiary: 'Yol', secondary: 'Prospekt', unclassified: 'Yol', track: 'Torpaq yol', footway: 'Piyada yolu', path: 'Cığır' };
  const nearSeg = (x, z, ring = 1, skip) => {
    const cx = Math.floor(x / CELL), cz = Math.floor(z / CELL);
    let best = null, bd = 1e9;
    for (let a = cx - ring; a <= cx + ring; a++) for (let b = cz - ring; b <= cz + ring; b++) {
      const l = sidx.get(a + ',' + b); if (!l) continue;
      for (const s of l) {
        if (skip && skip.has(s.t)) continue;
        const d = segDist(x, z, s.ax, s.az, s.bx, s.bz) - s.w / 2;
        if (d < bd) { bd = d; best = s; }
      }
    }
    return { seg: best, d: bd };
  };
  world.nameAt = (x, z) => {
    const { seg, d } = nearSeg(x, z);
    if (!seg || d > 4) return '';
    return seg.n || TYPE_NAME[seg.t] || '';
  };
  const NOWALK = new Set(['footway', 'path', 'track']);
  world.nearestRoadPoint = (x, z, yaw) => {
    const { seg } = nearSeg(x, z, 3, NOWALK);
    if (!seg) return null;
    const dx = seg.bx - seg.ax, dz = seg.bz - seg.az, l2 = dx * dx + dz * dz || 1;
    const t = Math.max(0, Math.min(1, ((x - seg.ax) * dx + (z - seg.az) * dz) / l2));
    const px = seg.ax + dx * t, pz = seg.az + dz * t;
    let y1 = Math.atan2(-dx, -dz), y2 = y1 + Math.PI;
    const dd = (a) => Math.abs(Math.atan2(Math.sin(a - yaw), Math.cos(a - yaw)));
    return { x: px, z: pz, yaw: dd(y1) < dd(y2) ? y1 : y2 };
  };
  world.solidAt = (x, z) => solid.get(x, z) !== 0;
  world.inBounds = (x, z) => Math.abs(x - CX) < HALF - 2 && Math.abs(z - CZ) < HALF - 2;

  // ---------- materials ----------
  const fac = [0, 1, 2].map((v) => facadeTexture(v, 11, aniso));
  const wallMats = fac.map((f) => new THREE.MeshStandardMaterial({
    map: f.map, emissiveMap: f.emissive, emissive: new THREE.Color('#ffffff'), emissiveIntensity: 0, vertexColors: true, roughness: 0.82, metalness: 0,
  }));
  const roofMat = new THREE.MeshStandardMaterial({ map: roofTexture(5, aniso), vertexColors: true, roughness: 0.75, metalness: 0.1 });
  world.wallMats = wallMats;

  // chunked buckets: key -> {w:[b0,b1,b2], r}
  const chunks = new Map();
  const chunkOf = (x, z) => {
    const k = Math.floor((x - CX + HALF) / CHUNK) + ',' + Math.floor((z - CZ + HALF) / CHUNK);
    let c = chunks.get(k);
    if (!c) { c = { w: [new Bucket(), new Bucket(), new Bucket()], r: new Bucket() }; chunks.set(k, c); }
    return c;
  };
  const V = (x, y, z) => [x, y, z];

  function addWalls(bucket, poly, y0, y1, col, vScale, uOff = 0, uScale = 12, vBase = 0) {
    let u = uOff;
    for (let i = 0; i < poly.length; i++) {
      const a = poly[i], b = poly[(i + 1) % poly.length];
      const dx = b[0] - a[0], dz = b[1] - a[1], len = Math.hypot(dx, dz);
      if (len < 0.01) continue;
      const n = [dz / len, 0, -dx / len];
      const u0 = u / uScale, u1 = (u + len) / uScale, v0 = (y0 - vBase) / vScale, v1 = (y1 - vBase) / vScale;
      bucket.tri(V(a[0], y0, a[1]), V(a[0], y1, a[1]), V(b[0], y1, b[1]), n, [u0, v0], [u0, v1], [u1, v1], col);
      bucket.tri(V(a[0], y0, a[1]), V(b[0], y1, b[1]), V(b[0], y0, b[1]), n, [u0, v0], [u1, v1], [u1, v0], col);
      u += len;
    }
  }
  function addFlatRoof(bucket, poly, y, col) {
    const tri = THREE.ShapeUtils.triangulateShape(poly.map((p) => new THREE.Vector2(p[0], p[1])), []);
    for (const t of tri) {
      const a = poly[t[0]], b = poly[t[1]], c = poly[t[2]];
      const A = V(a[0], y, a[1]); let B = V(b[0], y, b[1]), C = V(c[0], y, c[1]);
      const nn = (B[0] - A[0]) * (C[2] - A[2]) - (B[2] - A[2]) * (C[0] - A[0]);
      if (nn < 0) { const tmp = B; B = C; C = tmp; }
      bucket.tri(A, B, C, [0, 1, 0], [A[0] / 4, A[2] / 4], [B[0] / 4, B[2] / 4], [C[0] / 4, C[2] / 4], col);
    }
  }
  function addBox(bucket, cx, cz, ang, hx, hz, y0, y1, col, uvScale = 4) {
    const c = Math.cos(ang), s = Math.sin(ang);
    const P = [[-hx, -hz], [hx, -hz], [hx, hz], [-hx, hz]].map(([x, z]) => [cx + x * c - z * s, cz + x * s + z * c]);
    const poly = polyArea(P) < 0 ? P.reverse() : P;
    addWalls(bucket, poly, y0, y1, col, uvScale, 0, uvScale);
    addFlatRoof(bucket, poly, y1, col);
  }
  function addHip(bucket, cx, cz, ang, hx, hz, y, rh, col, over = 0.4) {
    const c = Math.cos(ang), s = Math.sin(ang);
    const T = (x, z) => [cx + x * c - z * s, cz + x * s + z * c];
    const ex = hx + over, ez = hz + over;
    const q = [T(-ex, -ez), T(ex, -ez), T(ex, ez), T(-ex, ez)];
    const rl = Math.max(0, ex - ez);
    const r0 = T(-rl, 0), r1 = T(rl, 0);
    const P = (p, h) => V(p[0], h, p[1]);
    const face = (A, B, C, D) => {
      const u = [B[0] - A[0], B[1] - A[1], B[2] - A[2]], v = [C[0] - A[0], C[1] - A[1], C[2] - A[2]];
      let n = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
      const l = Math.hypot(...n) || 1; n = n.map((k) => k / l);
      if (n[1] < 0) { n = n.map((k) => -k); if (D) [B, D] = [D, B]; else [B, C] = [C, B]; }
      if (D) bucket.quad(A, B, C, D, n, [0, 0], [1, 0], [1, 1], [0, 1], col);
      else bucket.tri(A, B, C, n, [0, 0], [1, 0], [0.5, 1], col);
    };
    face(P(q[0], y), P(q[1], y), P(r1, y + rh), P(r0, y + rh));
    face(P(q[2], y), P(q[3], y), P(r0, y + rh), P(r1, y + rh));
    face(P(q[1], y), P(q[2], y), P(r1, y + rh), null);
    face(P(q[3], y), P(q[0], y), P(r0, y + rh), null);
  }

  // ---------- real building footprints (Overture: Microsoft ML + OSM) ----------
  const blds = [];
  let nB = 0;
  // pick which real footprints become hand-modelled landmarks
  const lmPick = new Map(); const lmMats = [];
  {
    const taken = new Set();
    for (const sp of LANDMARK_SPECS) {
      let bi = -1, bd = 1e9;
      data.buildings.forEach((b, i) => {
        if (taken.has(i) || !b.p || b.p.length < 6) return;
        let sx = 0, sz = 0, n = 0; const P = [];
        for (let k = 0; k < b.p.length; k += 2) { sx += b.p[k]; sz += b.p[k + 1]; n++; P.push([b.p[k], b.p[k + 1]]); }
        const d = Math.hypot(sx / n - sp.x, sz / n - sp.z); if (d > sp.r || d >= bd) return;
        const a = Math.abs(polyArea(P)); if (a < sp.min || a > sp.max) return;
        bi = i; bd = d;
      });
      if (bi >= 0) { taken.add(bi); lmPick.set(bi, sp); }
    }
  }
  const obb = (poly) => {
    let li = 0, lm = 0;
    for (let i = 0; i < poly.length; i++) { const a = poly[i], bb = poly[(i + 1) % poly.length]; const l = Math.hypot(bb[0] - a[0], bb[1] - a[1]); if (l > lm) { lm = l; li = i; } }
    const a0 = poly[li], a1 = poly[(li + 1) % poly.length];
    const ang = Math.atan2(a1[1] - a0[1], a1[0] - a0[0]), c = Math.cos(ang), s = Math.sin(ang);
    const cx = poly.reduce((q, p) => q + p[0], 0) / poly.length, cz = poly.reduce((q, p) => q + p[1], 0) / poly.length;
    let mnx = 1e9, mxx = -1e9, mnz = 1e9, mxz = -1e9;
    for (const p of poly) { const u = (p[0] - cx) * c + (p[1] - cz) * s, v = -(p[0] - cx) * s + (p[1] - cz) * c; mnx = Math.min(mnx, u); mxx = Math.max(mxx, u); mnz = Math.min(mnz, v); mxz = Math.max(mxz, v); }
    const ou = (mxx + mnx) / 2, ov = (mxz + mnz) / 2;
    return { cx: cx + ou * c - ov * s, cz: cz + ou * s + ov * c, ang, hx: (mxx - mnx) / 2, hz: (mxz - mnz) / 2 };
  };
  const roadFacing = (cx, cz, ang, hx, hz) => {
    const c = Math.cos(ang), s = Math.sin(ang);
    const q = (v) => nearSeg(cx - v * s, cz + v * c, 1, NOWALK).d;
    return { side: q(hz + 6) <= q(-(hz + 6)) ? 1 : -1 };
  };
  for (const [bi, b] of data.buildings.entries()) {
    const f = b.p; const pts = [];
    for (let i = 0; i < f.length; i += 2) {
      const x = f[i], z = f[i + 1];
      const l = pts[pts.length - 1];
      if (!l || Math.hypot(l[0] - x, l[1] - z) > 0.35) pts.push([x, z]);
    }
    if (pts.length > 3 && Math.hypot(pts[0][0] - pts[pts.length - 1][0], pts[0][1] - pts[pts.length - 1][1]) < 0.35) pts.pop();
    if (pts.length < 3 || !inb(pts[0][0], pts[0][1])) continue;
    let poly = pts;
    let area = polyArea(poly);
    if (area < 0) { poly = poly.slice().reverse(); area = -area; }
    if (area < 5) continue;
    const cx = poly.reduce((s, p) => s + p[0], 0) / poly.length, cz = poly.reduce((s, p) => s + p[1], 0) / poly.length;
    { const { seg, d } = nearSeg(cx, cz, 1, NOWALK); if (seg && d < 1.2) continue; } // footprint sits on a road: bad source data
    const lmSp = lmPick.get(bi);
    if (lmSp) {
      let base0 = 1e9; for (const q of poly) base0 = Math.min(base0, H(q[0], q[1]));
      const grp = buildLandmark(lmSp, poly, base0, 0, H, { obb, roadFacing });
      world.group.add(grp); lmMats.push(...grp.userData.mats);
      solid.stampPoly(poly, 1, 0.15);
      blds.push({ poly, cx, cz, h: lmSp.kind === 'omid' ? 49 : lmSp.kind === 'panel' ? 27 : 8, floors: 3, area, base: base0 });
      nB++; world.landmarks = (world.landmarks || []).concat([{ kind: lmSp.kind, x: cx, z: cz }]);
      continue;
    }
    const r = rnd();
    let floors = b.f || 0;
    if (!floors && b.h) floors = Math.max(1, Math.round(b.h / 3.1));
    if (!floors) {
      if (b.c === 'apartments') floors = 5;
      else if (area < 45) floors = 1;
      else if (area < 130) floors = r < 0.55 ? 1 : r < 0.92 ? 2 : 3;
      else if (area < 320) floors = r < 0.25 ? 2 : r < 0.75 ? 3 : 4;
      else floors = r < 0.25 ? 3 : r < 0.7 ? 5 : area > 600 && r < 0.9 ? 9 : 5;
    }
    const ind = ['industrial', 'manufacture', 'garages', 'warehouse', 'commercial', 'retail', 'service'].includes(b.c) || area > 900;
    const fh = ind ? 4.2 : 3.1;
    const h = b.h || floors * fh;
    const variant = ind ? 2 : (floors >= 4 || b.c === 'apartments') ? 0 : 1;
    const col = jitterCol(variant === 0 ? PANEL[Math.floor(rnd() * PANEL.length)] : TINTS[Math.floor(rnd() * TINTS.length)], rnd, 0.05);
    const ch = chunkOf(cx, cz);
    let base = 1e9; for (const q of poly) base = Math.min(base, H(q[0], q[1]));
    addWalls(ch.w[variant], poly, base - 1.2, base + h, col, variant === 2 ? 12.6 : 9.3, rnd() * 12, 12, base);
    // roof: hip for small near-rectangular houses, parapet roof otherwise
    let done = false;
    if (area < 260 && floors <= 2 && rnd() < 0.93 && poly.length <= 8) {
      let li = 0, lm = 0;
      for (let i = 0; i < poly.length; i++) { const a = poly[i], bb = poly[(i + 1) % poly.length]; const l = Math.hypot(bb[0] - a[0], bb[1] - a[1]); if (l > lm) { lm = l; li = i; } }
      const a0 = poly[li], a1 = poly[(li + 1) % poly.length];
      const ang = Math.atan2(a1[1] - a0[1], a1[0] - a0[0]), c = Math.cos(ang), s = Math.sin(ang);
      let mnx = 1e9, mxx = -1e9, mnz = 1e9, mxz = -1e9;
      for (const p of poly) { const u = (p[0] - cx) * c + (p[1] - cz) * s, v = -(p[0] - cx) * s + (p[1] - cz) * c; mnx = Math.min(mnx, u); mxx = Math.max(mxx, u); mnz = Math.min(mnz, v); mxz = Math.max(mxz, v); }
      const rw = mxx - mnx, rd = mxz - mnz;
      if (rw * rd > 0 && area / (rw * rd) > 0.86 && rw >= rd) {
        const ox = (mxx + mnx) / 2, oz = (mxz + mnz) / 2;
        addHip(ch.r, cx + ox * c - oz * s, cz + ox * s + oz * c, ang, rw / 2, rd / 2, base + h, 1.2 + rnd() * 1.4, jitterCol(ROOFS[Math.floor(rnd() * ROOFS.length)], rnd), 0.35);
        done = true;
      }
    }
    if (!done) {
      const rc = jitterCol(['#7d7f80', '#6f7274', '#8a8780', '#5f6366'][Math.floor(rnd() * 4)], rnd);
      addFlatRoof(ch.r, poly, base + h + 0.05, rc);
      addWalls(ch.r, poly, base + h, base + h + 0.55, rc, 4);
    }
    solid.stampPoly(poly, 1, 0.15);
    blds.push({ poly, cx, cz, h, floors, area, base });
    nB++;
  }
  // keep every real road drivable: carve the corridor out of the collision grid
  for (const r of roads) {
    if (NOWALK.has(r.t)) continue;
    for (let i = 0; i < r.p.length - 1; i++) solid.stampSeg(r.p[i][0], r.p[i][1], r.p[i + 1][0], r.p[i + 1][1], Math.max(2.3, r.w / 2 - 0.3), 0);
  }
  world.stats.buildings = nB;

  // building edge index for shop signs
  const bidx = new Map();
  blds.forEach((b, i) => {
    const k = Math.floor(b.cx / 30) + ',' + Math.floor(b.cz / 30);
    if (!bidx.has(k)) bidx.set(k, []); bidx.get(k).push(i);
  });

  // ---------- trees (few: dry Absheron suburb), lamps, parked cars ----------
  const pathLen = (pl) => { const c = [0]; for (let i = 1; i < pl.length; i++) c.push(c[i - 1] + Math.hypot(pl[i][0] - pl[i - 1][0], pl[i][1] - pl[i - 1][1])); return c; };
  const pointAt = (pl, cum, s) => {
    let i = 1; while (i < pl.length - 1 && cum[i] < s) i++;
    const seg = cum[i] - cum[i - 1] || 1, t = (s - cum[i - 1]) / seg;
    const ax = pl[i - 1][0], az = pl[i - 1][1], bx = pl[i][0], bz = pl[i][1];
    const l = Math.hypot(bx - ax, bz - az) || 1;
    return { x: ax + (bx - ax) * t, z: az + (bz - az) * t, tx: (bx - ax) / l, tz: (bz - az) / l };
  };
  const trees = [], cypress = [], lamps = [];
  for (const a of data.areas) {
    if (!['cemetery', 'forest', 'wood', 'park', 'grass'].includes(a.k)) continue;
    const p = a.p;
    let minx = 1e9, maxx = -1e9, minz = 1e9, maxz = -1e9;
    for (const q of p) { minx = Math.min(minx, q[0]); maxx = Math.max(maxx, q[0]); minz = Math.min(minz, q[1]); maxz = Math.max(maxz, q[1]); }
    const dens = a.k === 'forest' || a.k === 'wood' ? 0.01 : a.k === 'cemetery' ? 0.003 : 0.002;
    const n = Math.min(500, Math.floor(Math.abs(polyArea(p)) * dens));
    for (let i = 0, tries = 0; i < n && tries < n * 6; tries++) {
      const x = minx + rnd() * (maxx - minx), z = minz + rnd() * (maxz - minz);
      if (!inb(x, z) || !pointInPoly(x, z, p) || solid.get(x, z) || nearSeg(x, z, 1, NOWALK).d < 1.6) continue; // never on a carriageway
      (rnd() < (a.k === 'cemetery' ? 0.7 : 0.25) ? cypress : trees).push([x, z, 0.8 + rnd() * 0.9]); i++;
    }
  }
  for (const r of roads) {
    if (!['tertiary', 'secondary', 'unclassified', 'residential'].includes(r.t)) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    for (let s = 6 + rnd() * 6; s < L - 3; s += 20 + rnd() * 20) {
      const m = pointAt(r.p, cum, s), side = rnd() < 0.5 ? -1 : 1;
      const x = m.x - m.tz * side * (r.w / 2 + 1.0), z = m.z + m.tx * side * (r.w / 2 + 1.0);
      if (!inb(x, z) || solid.get(x, z)) continue;
      trees.push([x, z, 0.7 + rnd() * 0.6]);
    }
  }
  for (const r of roads) {
    if (!LAMP_ROADS.has(r.t)) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    let flip = rnd() < 0.5 ? 1 : -1;
    const step = r.t === 'secondary' || r.t === 'tertiary' ? 32 : 42;
    for (let s = 8 + rnd() * 10; s < L - 4; s += step) {
      const m = pointAt(r.p, cum, s); flip = -flip;
      const off = r.w / 2 + 0.8;
      const x = m.x - m.tz * flip * off, z = m.z + m.tx * flip * off;
      if (!inb(x, z) || solid.get(x, z)) continue;
      lamps.push({ x, z, dx: m.tz * flip, dz: -m.tx * flip });
    }
  }
  // Mapillary: real street lights replace generated ones wherever street-level coverage exists
  {
    const mly = data.mly || [], cov = data.cov || [];
    const covIdx = new Map();
    for (const c of cov) { const k = Math.round(c[0] / 60) + ',' + Math.round(c[1] / 60); (covIdx.get(k) || covIdx.set(k, []).get(k)).push(c); }
    const near = (x, z, list, r) => { for (const c of list) if ((c[0] - x) ** 2 + (c[1] - z) ** 2 < r * r) return true; return false; };
    const inCov = (x, z) => { for (let a = -1; a <= 1; a++) for (let b = -1; b <= 1; b++) { const l = covIdx.get((Math.round(x / 60) + a) + ',' + (Math.round(z / 60) + b)); if (l && near(x, z, l, 70)) return true; } return false; };
    const real = mly.filter((f) => f.k === 'light' && inb(f.p[0], f.p[1]));
    const kept = lamps.filter((l) => !inCov(l.x, l.z));
    lamps.length = 0; lamps.push(...kept);
    for (const f of real) {
      const [x, z] = f.p; let dx = 0, dz = 1;
      const { seg } = nearSeg(x, z, 1, NOWALK);
      if (seg) {
        const sx = seg.bx - seg.ax, sz = seg.bz - seg.az, l2 = sx * sx + sz * sz || 1;
        const t = Math.max(0, Math.min(1, ((x - seg.ax) * sx + (z - seg.az) * sz) / l2));
        const qx = seg.ax + sx * t - x, qz = seg.az + sz * t - z, ql = Math.hypot(qx, qz) || 1; dx = qx / ql; dz = qz / ql;
      }
      lamps.push({ x, z, dx, dz, real: true });
    }
    world.stats.realLights = real.length;
  }
  world.lampPos = lamps;
  world.roadList = roads;
  const parked = [];
  for (const r of roads) {
    if (!['living_street', 'residential', 'tertiary', 'service', 'unclassified'].includes(r.t) || r.w < 7.2) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    for (let s = 6; s < L - 6; s += 7) {
      if (rnd() > 0.07) continue;
      const m = pointAt(r.p, cum, s), side = rnd() < 0.5 ? -1 : 1;
      const off = r.w / 2 - 0.95;
      const x = m.x - m.tz * side * off, z = m.z + m.tx * side * off;
      const yaw = Math.atan2(-m.tx, -m.tz) + (rnd() < 0.5 ? Math.PI : 0) + (rnd() - 0.5) * 0.05;
      if (!inb(x, z) || solid.get(x, z)) continue;
      { // keep junctions and bends clear: no other road nearby, and no nearer stretch of its own road
        let bad = false; const cx0 = Math.floor(x / CELL), cz0 = Math.floor(z / CELL);
        for (let a = cx0 - 1; a <= cx0 + 1 && !bad; a++) for (let b = cz0 - 1; b <= cz0 + 1 && !bad; b++) {
          const l = sidx.get(a + ',' + b); if (!l) continue;
          for (const sg of l) {
            if (NOWALK.has(sg.t)) continue;
            const dd = segDist(x, z, sg.ax, sg.az, sg.bx, sg.bz);
            if (sg.rid !== r.id ? dd < sg.w / 2 + 3.2 : dd < off - 0.35) { bad = true; break; }
          }
        }
        if (bad) continue;
      }
      parked.push({ x, z, yaw, c: Math.floor(rnd() * CAR_COLORS.length) });
    }
  }
  world.parked = parked;

  // ---------- junction name plates ----------
  const plates = [];
  {
    const jm = new Map();
    for (const r of roads) for (const q of r.p) {
      const k = Math.round(q[0] * 2) + ',' + Math.round(q[1] * 2);
      if (!jm.has(k)) jm.set(k, { x: q[0], z: q[1], rs: new Set() });
      jm.get(k).rs.add(r);
    }
    const seen = [];
    for (const j of jm.values()) {
      if (j.rs.size < 2 || !inb(j.x, j.z)) continue;
      const named = [...j.rs].filter((r) => r.n);
      if (!named.length) continue;
      const main = named.sort((a, b) => b.w - a.w)[0];
      if (seen.some((s) => Math.hypot(s[0] - j.x, s[1] - j.z) < 60)) continue;
      const w = Math.max(...[...j.rs].map((r) => r.w));
      for (const [ox, oz] of [[1, 1], [-1, 1], [1, -1], [-1, -1]]) {
        const x = j.x + ox * (w / 2 + 1.1), z = j.z + oz * (w / 2 + 1.1);
        if (solid.get(x, z)) continue;
        plates.push({ x, z, name: main.n, ang: Math.atan2(oz, ox) });
        seen.push([j.x, j.z]);
        break;
      }
    }
  }

  // ---------- spawn & checkpoints from main street ----------
  const main = roads.find((r) => r.id === data.mainStreet);
  {
    const cum = pathLen(main.p), L = cum[cum.length - 1];
    const a = pointAt(main.p, cum, 20);
    world.spawn = { x: a.x, z: a.z, yaw: Math.atan2(-a.tx, -a.tz) };
    world.mainStreet = main; world.mainLength = L;
    for (let s = 130; s < L - 20; s += 130) {
      const m = pointAt(main.p, cum, s);
      world.checkpoints.push({ x: m.x, z: m.z, ang: Math.atan2(m.tx, m.tz) });
    }
    const m = pointAt(main.p, cum, L - 8);
    world.checkpoints.push({ x: m.x, z: m.z, ang: Math.atan2(m.tx, m.tz), finish: true });
  }

  // SR Market kiosk (user's photo); position estimated from the user's map screenshot, snapped to the nearest road edge
  {
    const ex = 12, ez = 145; const { seg } = nearSeg(ex, ez, 1, NOWALK);
    if (seg) {
      const sx = seg.bx - seg.ax, sz = seg.bz - seg.az, l2 = sx * sx + sz * sz || 1;
      const t = Math.max(0, Math.min(1, ((ex - seg.ax) * sx + (ez - seg.az) * sz) / l2));
      const qx = seg.ax + sx * t, qz = seg.az + sz * t; let dx = ex - qx, dz = ez - qz; const dl = Math.hypot(dx, dz) || 1; dx /= dl; dz /= dl;
      const px = qx + dx * 4.6, pz = qz + dz * 4.6;
      const k = buildSRMarket(px, pz, Math.atan2(-dx, -dz), H(px, pz)); world.group.add(k);
      solid.stampPoly([[px - 2.5, pz - 1], [px + 2.5, pz - 1], [px + 2.5, pz + 1], [px - 2.5, pz + 1]], 1, 0);
      world.landmarks = (world.landmarks || []).concat([{ kind: 'sr', x: px, z: pz }]);
    }
  }

  // ---------- meshes: chunked buildings ----------
  for (const c of chunks.values()) {
    c.w.forEach((b, i) => {
      const g = b.build(); if (!g) return;
      const m = new THREE.Mesh(g, wallMats[i]); m.castShadow = true; m.receiveShadow = true; world.group.add(m);
    });
    const rg = c.r.build();
    if (rg) { const m = new THREE.Mesh(rg, roofMat); m.castShadow = true; m.receiveShadow = true; world.group.add(m); }
  }
  chunks.clear();

  // trees (instanced)
  const trunkG = new THREE.CylinderGeometry(0.12, 0.2, 2.6, 6).translate(0, 1.3, 0);
  const crownG = new THREE.IcosahedronGeometry(1.7, 1).translate(0, 3.6, 0).scale(1, 0.85, 1);
  const cypG = new THREE.ConeGeometry(0.8, 6.5, 8).translate(0, 3.25, 0);
  const mkInst = (g, mat, list, colFn, stamp = true) => {
    if (!list.length) return null;
    const im = new THREE.InstancedMesh(g, mat, list.length);
    const m4 = new THREE.Matrix4(), q = new THREE.Quaternion(), c = new THREE.Color();
    list.forEach((t, i) => {
      q.setFromEuler(new THREE.Euler(0, rnd() * 6.28, 0));
      m4.compose(new THREE.Vector3(t[0], H(t[0], t[1]), t[1]), q, new THREE.Vector3(t[2], t[2] * (0.9 + rnd() * 0.3), t[2]));
      im.setMatrixAt(i, m4); im.setColorAt(i, colFn(c, i));
      if (stamp) solid.set(t[0], t[1], 1);
    });
    im.castShadow = true; im.receiveShadow = true; im.frustumCulled = false;
    world.group.add(im); return im;
  };
  const leafCols = ['#7d8240', '#8a8c3c', '#5f7a3a', '#a08a3a', '#6d7a45', '#b09040'];
  mkInst(trunkG, new THREE.MeshStandardMaterial({ color: '#4a3b2c', roughness: 1 }), trees, (c) => c.set('#ffffff'));
  mkInst(crownG, new THREE.MeshStandardMaterial({ color: '#fff', roughness: 0.9 }), trees, (c) => c.set(leafCols[Math.floor(rnd() * leafCols.length)]).convertSRGBToLinear(), false);
  mkInst(cypG, new THREE.MeshStandardMaterial({ color: '#fff', roughness: 0.95 }), cypress, (c) => c.set('#2f4a30').multiplyScalar(0.8 + rnd() * 0.5).convertSRGBToLinear());

  // lamps
  {
    const poleG = new THREE.CylinderGeometry(0.07, 0.11, 7.2, 8).translate(0, 3.6, 0);
    const armG = new THREE.BoxGeometry(0.08, 0.08, 1.6).translate(0, 7.2, 0.8);
    const poleMat = new THREE.MeshStandardMaterial({ color: '#6e7076', roughness: 0.6, metalness: 0.6 });
    const headG = new THREE.BoxGeometry(0.4, 0.12, 0.8).translate(0, 7.15, 1.55);
    const lampMat = new THREE.MeshStandardMaterial({ color: '#ffd9a0', emissive: '#ffb25a', emissiveIntensity: 0 });
    world.lampMat = lampMat;
    const pm = new THREE.InstancedMesh(mergeGeometries([poleG, armG]), poleMat, lamps.length);
    const hm = new THREE.InstancedMesh(headG, lampMat, lamps.length);
    const m4 = new THREE.Matrix4(), q = new THREE.Quaternion(), up = new THREE.Vector3(0, 1, 0);
    lamps.forEach((l, i) => {
      q.setFromAxisAngle(up, Math.atan2(l.dx, l.dz));
      l.gy = H(l.x, l.z);
      m4.compose(new THREE.Vector3(l.x, l.gy, l.z), q, new THREE.Vector3(1, 1, 1));
      pm.setMatrixAt(i, m4); hm.setMatrixAt(i, m4);
      l.hx = l.x + l.dx * 1.55; l.hz = l.z + l.dz * 1.55;
    });
    pm.castShadow = true; pm.frustumCulled = false; hm.frustumCulled = false;
    world.group.add(pm, hm);
    const gt = glowTexture();
    const gp = new Float32Array(lamps.length * 3);
    lamps.forEach((l, i) => gp.set([l.hx, l.gy + 7.1, l.hz], i * 3));
    const gg = new THREE.BufferGeometry(); gg.setAttribute('position', new THREE.BufferAttribute(gp, 3));
    world.lampGlow = new THREE.Points(gg, new THREE.PointsMaterial({ map: gt, size: 3.2, sizeAttenuation: true, color: '#ffb766', transparent: true, depthWrite: false, blending: THREE.AdditiveBlending, opacity: 0 }));
    world.lampGlow.frustumCulled = false; world.lampGlow.renderOrder = 20;
    world.group.add(world.lampGlow);
    const poolM = new THREE.MeshBasicMaterial({ map: gt, color: '#ff9f4a', transparent: true, depthWrite: false, blending: THREE.AdditiveBlending, opacity: 0 });
    const pool = new THREE.InstancedMesh(new THREE.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), poolM, lamps.length);
    lamps.forEach((l, i) => {
      m4.compose(new THREE.Vector3(l.hx - l.dx * 0.4, H(l.hx - l.dx * 0.4, l.hz - l.dz * 0.4) + 0.06, l.hz - l.dz * 0.4), new THREE.Quaternion(), new THREE.Vector3(17, 1, 17));
      pool.setMatrixAt(i, m4);
    });
    pool.frustumCulled = false; pool.renderOrder = 3;
    world.lampPool = pool; world.group.add(pool);
    world.lampLights = [];
    for (let i = 0; i < opts.lampLights; i++) {
      const L = new THREE.PointLight('#ffb25f', 0, 30, 1.6);
      world.group.add(L); world.lampLights.push(L);
    }
  }

  // parked cars: six real models (VAZ-2107, Accent, Astra, E-class, Sorento, X5), instanced per model, solid
  if (parked.length) {
    const PAL = ['#d9d9dc', '#1a1d22', '#c8c9cc', '#d9d9dc', '#1a1d22', '#3a3d44', '#7a1620', '#1e3a66', '#2d4a3a', '#9a7d3c', '#b21f2a', '#c8c9cc'];
    const groups = MODELS.map(() => []);
    parked.forEach((p) => { p.m = pickModel(rnd()); groups[p.m].push(p); });
    const m4 = new THREE.Matrix4(), q = new THREE.Quaternion(), c = new THREE.Color();
    MODELS.forEach((M, mi) => {
      const list = groups[mi]; if (!list.length) return;
      const g = modelGeometry(M), n = list.length;
      const bm = new THREE.InstancedMesh(g.body, new THREE.MeshPhysicalMaterial({ color: '#fff', metalness: 0.6, roughness: 0.3, clearcoat: 1, clearcoatRoughness: 0.08 }), n);
      const cm = new THREE.InstancedMesh(g.glass, new THREE.MeshPhysicalMaterial({ color: '#0b1218', metalness: 0.9, roughness: 0.08 }), n);
      const wm = new THREE.InstancedMesh(g.wheels, new THREE.MeshStandardMaterial({ color: '#121212', roughness: 0.9 }), n);
      const hl = new THREE.InstancedMesh(g.lights, new THREE.MeshStandardMaterial({ color: '#f4f2e6', emissive: '#fff4c8', emissiveIntensity: 0.15 }), n);
      const tl = new THREE.InstancedMesh(g.tails, new THREE.MeshStandardMaterial({ color: '#8a1118', emissive: '#a01018', emissiveIntensity: 0.2 }), n);
      list.forEach((p, i) => {
        const fx = -Math.sin(p.yaw), fz = -Math.cos(p.yaw); const hf = H(p.x + fx * 2, p.z + fz * 2), hb = H(p.x - fx * 2, p.z - fz * 2);
        q.setFromEuler(new THREE.Euler(Math.atan2(hf - hb, 4), p.yaw, 0, 'YXZ'));
        m4.compose(new THREE.Vector3(p.x, (hf + hb) / 2, p.z), q, new THREE.Vector3(1, 1, 1));
        for (const mm of [bm, cm, wm, hl, tl]) mm.setMatrixAt(i, m4);
        bm.setColorAt(i, c.set(PAL[(p.c + mi * 5 + i) % PAL.length]));
        solid.stampRect(p.x, p.z, M.L / 2, M.W / 2, Math.atan2(-Math.cos(p.yaw), -Math.sin(p.yaw)), 1);
      });
      for (const mm of [bm, cm, wm, hl, tl]) { mm.castShadow = mm === bm || mm === cm; mm.frustumCulled = false; world.group.add(mm); }
    });
  }

  // street name plates
  {
    const poleG = new THREE.CylinderGeometry(0.04, 0.04, 2.9, 6).translate(0, 1.45, 0);
    const poleMat = new THREE.MeshStandardMaterial({ color: '#8c8f94', metalness: 0.7, roughness: 0.5 });
    const cache = new Map();
    const plateG = new THREE.PlaneGeometry(1.5, 0.47);
    for (const p of plates) {
      const gh = H(p.x, p.z);
      const pole = new THREE.Mesh(poleG, poleMat); pole.position.set(p.x, gh, p.z); world.group.add(pole);
      if (!cache.has(p.name)) cache.set(p.name, new THREE.MeshStandardMaterial({ map: signTexture(p.name, 'Bakı · Qaraçuxur'), roughness: 0.5, side: THREE.DoubleSide }));
      const m = new THREE.Mesh(plateG, cache.get(p.name));
      m.position.set(p.x, gh + 2.65, p.z); m.rotation.y = p.ang + Math.PI / 2;
      world.group.add(m);
    }
    const cum = pathLen(main.p), L = cum[cum.length - 1];
    const mat16 = new THREE.MeshStandardMaterial({ map: signTexture('16-cı Qaraçuxur küç.', 'Bakı · Qaraçuxur qəs.'), roughness: 0.5, side: THREE.DoubleSide });
    for (let s = 30; s < L - 10; s += 85) {
      const m = pointAt(main.p, cum, s);
      const x = m.x - m.tz * (main.w / 2 + 1.0), z = m.z + m.tx * (main.w / 2 + 1.0);
      if (solid.get(x, z)) continue;
      const gh = H(x, z);
      const pole = new THREE.Mesh(poleG, poleMat); pole.position.set(x, gh, z); world.group.add(pole);
      const pl = new THREE.Mesh(plateG, mat16);
      pl.position.set(x, gh + 2.65, z); pl.rotation.y = Math.atan2(m.tx, m.tz) + Math.PI;
      world.group.add(pl);
    }
  }

  // ---------- shops / places: real names on facades ----------
  const SHOP_ICON = {
    supermarket: ['#1b7f3b', '🛒'], convenience: ['#1b7f3b', '🛒'], grocery_store: ['#1b7f3b', '🛒'], greengrocer: ['#3d8f2a', '🥬'], bakery: ['#b8741a', '🥖'], confectionery: ['#c2457a', '🍰'],
    restaurant: ['#a8261e', '🍽'], cafe: ['#6b3f1d', '☕'], fast_food: ['#d4731a', '🍔'], pub: ['#5a2a6b', '🍺'], pharmacy: ['#0a8f5a', '✚'],
    school: ['#1e4fa3', '🎓'], kindergarten: ['#2b7fb8', '🧸'], hospital: ['#c62828', '✚'], doctors_office: ['#0a8f8f', '✚'], dentist: ['#0a8f8f', '🦷'],
    car_repair: ['#c96a12', '🔧'], automotive_repair: ['#c96a12', '🔧'], fuel: ['#d6a100', '⛽'], car_wash: ['#2a7fc4', '🚿'], post_office: ['#2a5bd7', '✉'],
    townhall: ['#6a4a2a', '🏛'], atm: ['#333', '$'], marketplace: ['#8a5a1a', '🧺'], furniture: ['#7a5a3a', '🪑'], electronics_store: ['#2a4a8a', '📱'],
  };
  const pois = [];
  const poiSigns = [];
  const signGeo = new THREE.PlaneGeometry(1, 1);
  const standPole = new THREE.CylinderGeometry(0.05, 0.05, 3, 6).translate(0, 1.5, 0);
  const poleM2 = new THREE.MeshStandardMaterial({ color: '#777', metalness: 0.7, roughness: 0.4 });
  for (const p of data.pois) {
    if (!inb(p.p[0], p.p[1])) continue;
    const [bg, ic] = SHOP_ICON[p.k] || ['#2b3a55', '●'];
    const poi = { n: p.n, k: p.k, x: p.p[0], z: p.p[1], bg, ic };
    // find best facade
    const cx = Math.floor(poi.x / 30), cz = Math.floor(poi.z / 30);
    let best = null, bs = 1e9;
    for (let a = cx - 1; a <= cx + 1; a++) for (let b = cz - 1; b <= cz + 1; b++) {
      const l = bidx.get(a + ',' + b); if (!l) continue;
      for (const bi of l) {
        const B = blds[bi], poly = B.poly;
        const inside = pointInPoly(poi.x, poi.z, poly);
        for (let i = 0; i < poly.length; i++) {
          const A = poly[i], C = poly[(i + 1) % poly.length];
          const len = Math.hypot(C[0] - A[0], C[1] - A[1]);
          if (len < 3) continue;
          const d = segDist(poi.x, poi.z, A[0], A[1], C[0], C[1]);
          if (!inside && d > 22) continue;
          const mx = (A[0] + C[0]) / 2, mz = (A[1] + C[1]) / 2;
          const nx = (C[1] - A[1]) / len, nz = -(C[0] - A[0]) / len;
          const road = nearSeg(mx + nx * 3, mz + nz * 3, 1, NOWALK).d;
          const score = d * 0.6 + Math.max(0, road) * 1.0 + (inside ? 0 : 4);
          if (score < bs) { bs = score; best = { A, C, len, nx, nz, B }; }
        }
      }
    }
    if (best) {
      const { A, C, len, nx, nz, B } = best;
      let t = ((poi.x - A[0]) * (C[0] - A[0]) + (poi.z - A[1]) * (C[1] - A[1])) / (len * len);
      const margin = Math.min(0.45, 1.8 / len);
      t = Math.max(margin, Math.min(1 - margin, t));
      const w = Math.max(2.4, Math.min(len - 0.4, Math.min(6.5, 0.34 * p.n.length + 1.2)));
      const px = A[0] + (C[0] - A[0]) * t + nx * 0.07, pz = A[1] + (C[1] - A[1]) * t + nz * 0.07;
      poi.mount = { x: px, z: pz, nx, nz, w, y: H(px, pz) + Math.min(3.3, B.h * 0.62 + 0.9) };
    } else {
      poi.mount = { x: poi.x, z: poi.z, nx: 0, nz: 1, w: Math.max(2.2, Math.min(5, 0.3 * p.n.length + 1)), y: H(poi.x, poi.z) + 3.0, stand: true };
    }
    pois.push(poi);
  }
  for (const poi of pois) {
    const m = poi.mount;
    const mat = new THREE.MeshStandardMaterial({ color: poi.bg, roughness: 0.5, emissive: '#ffffff', emissiveIntensity: 0, side: THREE.DoubleSide });
    const mesh = new THREE.Mesh(signGeo, mat);
    mesh.scale.set(m.w, m.w * 0.27 < 0.8 ? 0.8 : Math.min(1.2, m.w * 0.27), 1);
    mesh.position.set(m.x, m.y, m.z);
    mesh.rotation.y = Math.atan2(m.nx, m.nz);
    if (m.stand) { const pole = new THREE.Mesh(standPole, poleM2); pole.position.set(m.x, m.y - 3.0, m.z); world.group.add(pole); }
    mesh.userData.poi = poi; mesh.userData.hasTex = false;
    world.group.add(mesh);
    poiSigns.push(mesh);
    poi.mesh = mesh;
  }
  world.pois = pois;
  world.nearPoi = (x, z, r = 30) => {
    let best = null, bd = r * r;
    for (const p of pois) { const d = (p.x - x) ** 2 + (p.z - z) ** 2; if (d < bd) { bd = d; best = p; } }
    return best;
  };
  const texLife = new Map();
  function signStreaming(carPos) {
    for (const m of poiSigns) {
      const d2 = (m.position.x - carPos.x) ** 2 + (m.position.z - carPos.z) ** 2;
      if (d2 < 140 * 140 && !m.userData.hasTex) {
        const t = shopSignTexture(m.userData.poi.n, m.userData.poi.ic, m.userData.poi.bg, m.userData.poi.k);
        m.material.map = t; m.material.emissiveMap = t; m.material.color.set('#ffffff'); m.material.needsUpdate = true; m.userData.hasTex = true;
      } else if (d2 > 320 * 320 && m.userData.hasTex) {
        m.material.map?.dispose(); m.material.map = null; m.material.emissiveMap = null; m.material.color.set(m.userData.poi.bg); m.material.needsUpdate = true; m.userData.hasTex = false;
      }
    }
  }

  // OSM signs: zebra crossings, stop signs, bus stops
  {
    const zebra = [], stops = [], buses = [];
    for (const s of data.signs) {
      if (!inb(s.p[0], s.p[1])) continue;
      const { seg: best, d: bd } = nearSeg(s.p[0], s.p[1], 1, NOWALK);
      if (!best) continue;
      const tx = best.bx - best.ax, tz = best.bz - best.az, l = Math.hypot(tx, tz) || 1;
      const ang = Math.atan2(tz, tx);
      if (s.k === 'crossing' && bd < 5) zebra.push({ x: s.p[0], z: s.p[1], ang, w: best.w });
      else if ((s.k === 'stop' || s.k === 'give_way') && bd < 5) stops.push({ x: s.p[0] - tz / l * (best.w / 2 + 0.7), z: s.p[1] + tx / l * (best.w / 2 + 0.7), ang });
      else if (s.k === 'bus_stop' && bd < 15) buses.push({ x: s.p[0] - tz / l * (best.w / 2 + 2.4), z: s.p[1] + tx / l * (best.w / 2 + 2.4), ang });
    }
    const stripeG = new THREE.PlaneGeometry(0.5, 3).rotateX(-Math.PI / 2);
    const stripeM = new THREE.MeshStandardMaterial({ color: '#d9d9d4', roughness: 0.6, polygonOffset: true, polygonOffsetFactor: -2 });
    for (const z of zebra) {
      const n = Math.max(4, Math.floor((z.w - 0.6) / 0.9));
      const c = Math.cos(z.ang), s = Math.sin(z.ang);
      for (let i = 0; i < n; i++) {
        const m = new THREE.Mesh(stripeG, stripeM);
        const off = (i - (n - 1) / 2) * 0.9;
        m.position.set(z.x + (-s) * off, H(z.x + (-s) * off, z.z + c * off) + 0.05, z.z + c * off);
        m.rotation.y = -z.ang + Math.PI / 2;
        world.group.add(m);
      }
    }
    const stopG = new THREE.CircleGeometry(0.4, 8).rotateZ(Math.PI / 8);
    const stopM = new THREE.MeshStandardMaterial({ color: '#c8211f', roughness: 0.4, side: THREE.DoubleSide, emissive: '#400', emissiveIntensity: 0.2 });
    for (const s of stops) {
      const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 2.6, 6).translate(0, 1.3, 0), new THREE.MeshStandardMaterial({ color: '#888', metalness: 0.7 }));
      const gh = H(s.x, s.z);
      pole.position.set(s.x, gh, s.z); world.group.add(pole);
      const m = new THREE.Mesh(stopG, stopM); m.position.set(s.x, gh + 2.5, s.z); m.rotation.y = s.ang; world.group.add(m);
    }
    for (const b of buses) {
      const gr = new THREE.Group();
      const frame = new THREE.MeshStandardMaterial({ color: '#2a5a8a', metalness: 0.6, roughness: 0.4 });
      gr.add(new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.1, 1.5).translate(0, 2.5, 0), frame));
      gr.add(new THREE.Mesh(new THREE.BoxGeometry(3.3, 2.2, 0.05).translate(0, 1.2, -0.7), new THREE.MeshPhysicalMaterial({ color: '#9ec3d6', transparent: true, opacity: 0.35, roughness: 0.1 })));
      for (const sx of [-1.6, 1.6]) gr.add(new THREE.Mesh(new THREE.BoxGeometry(0.08, 2.5, 0.08).translate(sx, 1.25, -0.7), frame));
      gr.position.set(b.x, H(b.x, b.z), b.z); gr.rotation.y = -b.ang;
      gr.traverse((o) => { o.castShadow = true; });
      world.group.add(gr);
    }
  }

  // road markings on the bigger roads
  {
    const dashG = new THREE.PlaneGeometry(0.14, 2.4).rotateX(-Math.PI / 2);
    const dashM = new THREE.MeshStandardMaterial({ color: '#d8d8cc', roughness: 0.55, polygonOffset: true, polygonOffsetFactor: -2 });
    const list = [];
    for (const r of roads) {
      if (!['tertiary', 'secondary'].includes(r.t) && !(r.t === 'unclassified' && r.w >= 7)) continue;
      const cum = pathLen(r.p), L = cum[cum.length - 1];
      for (let s = 2; s < L - 2; s += 7) {
        const m = pointAt(r.p, cum, s);
        if (!inb(m.x, m.z)) continue;
        list.push([m.x, m.z, Math.atan2(m.tx, m.tz)]);
      }
    }
    if (list.length) {
      const im = new THREE.InstancedMesh(dashG, dashM, list.length);
      const m4 = new THREE.Matrix4(), q = new THREE.Quaternion();
      list.forEach((d, i) => {
        { const tx = Math.sin(d[2]), tz = Math.cos(d[2]); const dh = H(d[0] + tx * 1.2, d[1] + tz * 1.2) - H(d[0] - tx * 1.2, d[1] - tz * 1.2);
          q.setFromEuler(new THREE.Euler(-Math.atan2(dh, 2.4), d[2], 0, 'YXZ'));
          m4.compose(new THREE.Vector3(d[0], H(d[0], d[1]) + 0.05, d[1]), q, new THREE.Vector3(1, 1, 1)); }
        im.setMatrixAt(i, m4);
      });
      im.frustumCulled = false; im.receiveShadow = true;
      world.group.add(im);
    }
  }

  // flag at the start line
  {
    const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.07, 9, 8).translate(0, 4.5, 0), new THREE.MeshStandardMaterial({ color: '#bbb', metalness: 0.8, roughness: 0.3 }));
    const s = world.spawn;
    const px = s.x - Math.cos(s.yaw) * 3.4, pz = s.z + Math.sin(s.yaw) * 3.4;
    const fgh = H(px, pz);
    pole.position.set(px, fgh, pz); pole.castShadow = true;
    world.group.add(pole);
    const uni = { uT: { value: 0 } };
    const fm = new THREE.MeshStandardMaterial({ map: flagTexture(), side: THREE.DoubleSide, roughness: 0.7 });
    fm.onBeforeCompile = (sh) => {
      sh.uniforms.uT = uni.uT;
      sh.vertexShader = sh.vertexShader.replace('#include <common>', '#include <common>\nuniform float uT;')
        .replace('#include <begin_vertex>', '#include <begin_vertex>\nfloat w = (position.x + 1.5)/3.0; transformed.z += sin(position.x*3.2 - uT*4.0 + position.y*2.0) * 0.18 * w; transformed.y += sin(position.x*2.0 - uT*3.0)*0.05*w;');
    };
    const flag = new THREE.Mesh(new THREE.PlaneGeometry(3, 1.5, 24, 6), fm);
    flag.position.set(px + 1.55, fgh + 8.0, pz); flag.castShadow = true;
    world.group.add(flag);
    world.flagUni = uni;
  }

  // checkpoint gates
  {
    world.gates = [];
    const torus = new THREE.TorusGeometry(3.8, 0.09, 8, 48);
    world.checkpoints.forEach((c) => {
      const m = new THREE.Mesh(torus, new THREE.MeshBasicMaterial({ color: '#22d3ee' }));
      m.position.set(c.x, H(c.x, c.z) + 4.0, c.z); m.rotation.y = c.ang;
      world.group.add(m); world.gates.push(m);
    });
  }

  // ---------- real Mapillary objects: utility poles + wires, signs, bins, traffic lights ----------
  {
    const mly = (data.mly || []).filter((f) => inb(f.p[0], f.p[1]));
    const yawToRoad = (x, z) => {
      const { seg } = nearSeg(x, z, 1, NOWALK); if (!seg) return 0;
      const sx = seg.bx - seg.ax, sz = seg.bz - seg.az, l2 = sx * sx + sz * sz || 1;
      const t = Math.max(0, Math.min(1, ((x - seg.ax) * sx + (z - seg.az) * sz) / l2));
      return Math.atan2(seg.ax + sx * t - x, seg.az + sz * t - z);
    };
    const metal = new THREE.MeshStandardMaterial({ color: '#7d8086', metalness: 0.7, roughness: 0.5 });
    const wood = new THREE.MeshStandardMaterial({ color: '#6b5a48', roughness: 0.95 });
    const ups = mly.filter((f) => f.k === 'upole');
    const poleG = new THREE.CylinderGeometry(0.1, 0.15, 9.4, 6).translate(0, 4.7, 0);
    const armG = new THREE.BoxGeometry(2.2, 0.1, 0.1).translate(0, 8.7, 0);
    const poles = ups.concat(mly.filter((f) => f.k === 'pole'));
    const pm = new THREE.InstancedMesh(mergeGeometries([poleG, armG]), wood, Math.max(1, ups.length));
    const wires = [], seen = new Set(), m4 = new THREE.Matrix4(), q = new THREE.Quaternion();
    ups.forEach((f, i) => {
      let best = [], arm = 0;
      ups.forEach((g, j) => { if (j !== i) { const d = Math.hypot(g.p[0] - f.p[0], g.p[1] - f.p[1]); if (d < 60) best.push([d, j]); } });
      best.sort((a, b) => a[0] - b[0]);
      arm = best.length ? Math.atan2(ups[best[0][1]].p[0] - f.p[0], ups[best[0][1]].p[1] - f.p[1]) : yawToRoad(f.p[0], f.p[1]);
      f.arm = arm;
      q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), arm + Math.PI / 2);
      m4.compose(new THREE.Vector3(f.p[0], H(f.p[0], f.p[1]), f.p[1]), q, new THREE.Vector3(1, 1, 1));
      pm.setMatrixAt(i, m4);
      for (const [d, j] of best.slice(0, 2)) {
        const key = i < j ? i + '-' + j : j + '-' + i; if (seen.has(key)) continue; seen.add(key);
        const g = ups[j], a = [f.p[0], H(f.p[0], f.p[1]) + 8.6, f.p[1]], b = [g.p[0], H(g.p[0], g.p[1]) + 8.6, g.p[1]];
        const px = Math.cos(arm), pz = -Math.sin(arm);
        for (const off of [-0.9, 0, 0.9]) {
          let prev = null;
          for (let k = 0; k <= 6; k++) {
            const t = k / 6, sag = (0.004 * d * d) * 4 * t * (1 - t);
            const pt = [a[0] + (b[0] - a[0]) * t + px * off, a[1] + (b[1] - a[1]) * t - sag, a[2] + (b[2] - a[2]) * t + pz * off];
            if (prev) wires.push(...prev, ...pt); prev = pt;
          }
        }
      }
    });
    if (ups.length) { pm.castShadow = true; pm.frustumCulled = false; world.group.add(pm); }
    if (wires.length) {
      const wg = new THREE.BufferGeometry(); wg.setAttribute('position', new THREE.Float32BufferAttribute(wires, 3));
      const wl = new THREE.LineSegments(wg, new THREE.LineBasicMaterial({ color: '#1a1a1c' })); wl.frustumCulled = false; world.group.add(wl);
    }
    // plain steel poles
    const sp = mly.filter((f) => f.k === 'pole');
    if (sp.length) {
      const g = new THREE.CylinderGeometry(0.06, 0.09, 6, 6).translate(0, 3, 0);
      const im = new THREE.InstancedMesh(g, metal, sp.length);
      sp.forEach((f, i) => { m4.compose(new THREE.Vector3(f.p[0], H(f.p[0], f.p[1]), f.p[1]), new THREE.Quaternion(), new THREE.Vector3(1, 1, 1)); im.setMatrixAt(i, m4); });
      im.frustumCulled = false; world.group.add(im);
    }
    const hashCol = (a, b) => ['#c0392b', '#2471a3', '#1e8449', '#d68910', '#7d3c98', '#117a65', '#a93226'][Math.abs(Math.floor(a * 7 + b * 13)) % 7];
    const pole3 = new THREE.CylinderGeometry(0.04, 0.04, 3.4, 6).translate(0, 1.7, 0);
    const plateG2 = new THREE.PlaneGeometry(1, 1);
    for (const f of mly) {
      const [x, z] = f.p, gh = H(x, z);
      if (f.k === 'store' || f.k === 'ad' || f.k.startsWith('sign:')) {
        const ad = f.k === 'ad', sg = f.k.startsWith('sign:');
        const kind = sg ? f.k.split(':')[1] : '';
        const col = sg ? { regulatory: '#d62c2c', warning: '#f2c200', information: '#1b5fb4', general: '#e8e8e8', complementary: '#f4f4f4' }[kind] || '#cccccc' : hashCol(x, z);
        const w = ad ? 3.2 : sg ? 0.7 : 1.8, h = ad ? 1.6 : sg ? 0.7 : 0.55, y = ad ? gh + 4.4 : sg ? gh + 2.3 : gh + 3.1;
        const pole = new THREE.Mesh(ad ? new THREE.CylinderGeometry(0.06, 0.06, 4.4, 6).translate(0, 2.2, 0) : pole3, metal);
        pole.position.set(x, gh, z); world.group.add(pole);
        const pl = new THREE.Mesh(plateG2, new THREE.MeshStandardMaterial({ color: col, roughness: 0.5, side: THREE.DoubleSide, emissive: col, emissiveIntensity: 0.12 }));
        pl.scale.set(w, h, 1); pl.position.set(x, y, z); pl.rotation.y = yawToRoad(x, z) + Math.PI; world.group.add(pl);
      } else if (f.k === 'bin') {
        const b = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.24, 0.9, 8).translate(0, 0.45, 0), new THREE.MeshStandardMaterial({ color: '#2f6b3a', roughness: 0.7 }));
        b.position.set(x, gh, z); world.group.add(b);
      } else if (f.k === 'tlight') {
        const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 4.5, 6).translate(0, 2.25, 0), metal); pole.position.set(x, gh, z);
        const box = new THREE.Mesh(new THREE.BoxGeometry(0.35, 1.0, 0.3).translate(0, 4.2, 0.2), new THREE.MeshStandardMaterial({ color: '#222', roughness: 0.6 }));
        box.position.set(x, gh, z); box.rotation.y = yawToRoad(x, z) + Math.PI;
        world.group.add(pole, box);
      }
    }
    world.stats.mlyObjects = mly.length;
  }

  // ---------- edge lines on wide roads (visible on Mapillary photos of the main roads) ----------
  {
    const g = new THREE.PlaneGeometry(0.14, 3.3).rotateX(-Math.PI / 2);
    const mat = new THREE.MeshStandardMaterial({ color: '#dcdcd2', roughness: 0.55, polygonOffset: true, polygonOffsetFactor: -2 });
    const list = [];
    for (const r of roads) {
      if (!['secondary', 'tertiary'].includes(r.t) && !(r.t === 'unclassified' && r.w >= 7)) continue;
      const cum = pathLen(r.p), L = cum[cum.length - 1];
      for (let sd = 1.5; sd < L - 1.5; sd += 3.2) {
        const m = pointAt(r.p, cum, sd);
        for (const side of [-1, 1]) {
          const ox = -m.tz * side * (r.w / 2 - 0.35), oz = m.tx * side * (r.w / 2 - 0.35);
          if (inb(m.x + ox, m.z + oz)) list.push([m.x + ox, m.z + oz, Math.atan2(m.tx, m.tz)]);
        }
      }
    }
    if (list.length) {
      const im = new THREE.InstancedMesh(g, mat, list.length);
      const m4 = new THREE.Matrix4(), q = new THREE.Quaternion();
      list.forEach((d, i) => {
        const tx = Math.sin(d[2]), tz = Math.cos(d[2]); const dh = H(d[0] + tx * 1.6, d[1] + tz * 1.6) - H(d[0] - tx * 1.6, d[1] - tz * 1.6);
        q.setFromEuler(new THREE.Euler(-Math.atan2(dh, 3.2), d[2], 0, 'YXZ'));
        m4.compose(new THREE.Vector3(d[0], H(d[0], d[1]) + 0.05, d[1]), q, new THREE.Vector3(1, 1, 1));
        im.setMatrixAt(i, m4);
      });
      im.frustumCulled = false; im.receiveShadow = true; world.group.add(im);
    }
  }

  // per-frame
  let lampT = 0, signT = 0;
  world.update = (dt, t, carPos) => {
    if (world.flagUni) world.flagUni.uT.value = t;
    signT -= dt;
    if (signT <= 0) { signT = 0.6; signStreaming(carPos); }
    lampT -= dt;
    if (lampT <= 0 && world.lampLights.length) {
      lampT = 0.12;
      const cand = [];
      for (const l of lamps) {
        const d = (l.hx - carPos.x) ** 2 + (l.hz - carPos.z) ** 2;
        if (d < 2500) cand.push([d, l]);
      }
      cand.sort((a, b) => a[0] - b[0]);
      world.lampLights.forEach((L, i) => {
        const c = cand[i];
        if (c) L.position.set(c[1].hx, c[1].gy + 6.8, c[1].hz);
        L.userData.on = !!c;
      });
    }
    for (const L of world.lampLights) L.intensity = L.userData.on ? world.lampIntensity : 0;
  };
  world.lampIntensity = 0;
  world.setLook = (p) => {
    for (const m of wallMats) m.emissiveIntensity = p.windows * 1.6;
    for (const m of lmMats) if (!m.userData.sign) m.emissiveIntensity = p.windows * 1.6;
    world.lampMat.emissiveIntensity = p.lamps * 3.5;
    world.lampGlow.material.opacity = p.lamps * 0.7;
    world.lampPool.material.opacity = p.lamps * 0.22;
    world.lampIntensity = p.lamps * 70;
    for (const m of poiSigns) m.material.emissiveIntensity = 0.25 + p.lamps * 0.9;
  };
  world.stats.lamps = lamps.length; world.stats.trees = trees.length + cypress.length; world.stats.parked = parked.length;
  world.stats.plates = plates.length; world.stats.pois = pois.length;
  return world;
}
