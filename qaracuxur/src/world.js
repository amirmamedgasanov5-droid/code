import * as THREE from 'three';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';
import { mulberry32, polyArea, pointInPoly, Grid, segDist, clamp } from './util.js';
import { facadeTexture, stoneTexture, roofTexture, glowTexture, signTexture, flagTexture } from './textures.js';
import { CX, CZ, SIZE } from './ground.js';
import { carGeometries, CAR_COLORS } from './car.js';

const HALF = SIZE / 2;
const HOUSE_ROADS = new Set(['living_street', 'service', 'residential', 'tertiary', 'unclassified', 'secondary']);
const LAMP_ROADS = new Set(['living_street', 'residential', 'tertiary', 'unclassified', 'secondary']);
const TINTS = ['#e9dfc8', '#d8c9a5', '#efe9da', '#cdb88e', '#e4cfae', '#bfc2b8', '#e7d4b8', '#d9bda0', '#f2eee4', '#c8b79a', '#b9a58a', '#e0d0c0'];
const ROOFS = ['#8e3b30', '#70747a', '#44614a', '#7a4f3a', '#5a6068', '#9a4a36'];
const GATES = ['#2f5f3b', '#5b3a26', '#27415f', '#4c4f55', '#7a2a24', '#3b3b3b', '#6c5a2a'];

class Bucket {
  constructor() { this.p = []; this.n = []; this.uv = []; this.c = []; }
  tri(a, b, c, n, ua, ub, uc, col) {
    this.p.push(...a, ...b, ...c);
    this.n.push(...n, ...n, ...n);
    this.uv.push(...ua, ...ub, ...uc);
    for (let i = 0; i < 3; i++) this.c.push(col.r, col.g, col.b);
  }
  quad(a, b, c, d, n, ua, ub, uc, ud, col) { this.tri(a, b, c, n, ua, ub, uc, col); this.tri(a, c, d, n, ua, uc, ud, col); }
  build() {
    if (!this.p.length) return null;
    const g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.Float32BufferAttribute(this.p, 3));
    g.setAttribute('normal', new THREE.Float32BufferAttribute(this.n, 3));
    g.setAttribute('uv', new THREE.Float32BufferAttribute(this.uv, 2));
    g.setAttribute('color', new THREE.Float32BufferAttribute(this.c, 3));
    g.computeBoundingSphere();
    return g;
  }
}

function jitterCol(hex, rnd, a = 0.06) {
  const c = new THREE.Color(hex);
  const k = 1 + (rnd() - 0.5) * a * 2;
  c.multiplyScalar(k).convertSRGBToLinear();
  return c;
}

export function buildWorld(scene, data, opts) {
  const rnd = mulberry32(2024);
  const aniso = opts.aniso || 8;
  const world = { group: new THREE.Group(), lampPos: [], checkpoints: [], stats: {} };
  scene.add(world.group);

  // ---------- roads: clip & index ----------
  const inb = (x, z) => Math.abs(x - CX) < HALF && Math.abs(z - CZ) < HALF;
  const roads = data.roads.filter((r) => r.p.some((q) => inb(q[0], q[1])));
  const occ = new Grid(CX, CZ, HALF, 1.5);   // 1 road, 2 forbidden area, 3 osm building, 4 lot
  const solid = new Grid(CX, CZ, HALF, 1.0); // collisions
  for (const a of data.areas) {
    if (['cemetery', 'forest', 'wood', 'water', 'industrial', 'parking', 'school', 'allotments', 'grass', 'park', 'playground', 'pitch'].includes(a.k))
      occ.stampPoly(a.p, 2);
  }
  for (const r of roads) {
    if (r.t === 'footway' || r.t === 'path') continue;
    for (let i = 0; i < r.p.length - 1; i++) occ.stampSeg(r.p[i][0], r.p[i][1], r.p[i + 1][0], r.p[i + 1][1], r.w / 2 + 0.35, 1);
  }
  // road segment index for names
  const segs = [];
  const CELL = 40, sidx = new Map();
  for (const r of roads) for (let i = 0; i < r.p.length - 1; i++) {
    const s = { ax: r.p[i][0], az: r.p[i][1], bx: r.p[i + 1][0], bz: r.p[i + 1][1], n: r.n, t: r.t, w: r.w };
    segs.push(s);
    const x0 = Math.floor(Math.min(s.ax, s.bx) / CELL), x1 = Math.floor(Math.max(s.ax, s.bx) / CELL);
    const z0 = Math.floor(Math.min(s.az, s.bz) / CELL), z1 = Math.floor(Math.max(s.az, s.bz) / CELL);
    for (let a = x0; a <= x1; a++) for (let b = z0; b <= z1; b++) {
      const k = a + ',' + b; if (!sidx.has(k)) sidx.set(k, []); sidx.get(k).push(s);
    }
  }
  const TYPE_NAME = { living_street: 'Küçə', service: 'Xidmət yolu', residential: 'Küçə', tertiary: 'Yol', secondary: 'Prospekt', unclassified: 'Yol', track: 'Torpaq yol', footway: 'Piyada yolu', path: 'Cığır' };
  world.nameAt = (x, z) => {
    const cx = Math.floor(x / CELL), cz = Math.floor(z / CELL);
    let best = null, bd = 1e9;
    for (let a = cx - 1; a <= cx + 1; a++) for (let b = cz - 1; b <= cz + 1; b++) {
      const l = sidx.get(a + ',' + b); if (!l) continue;
      for (const s of l) {
        const d = segDist(x, z, s.ax, s.az, s.bx, s.bz) - s.w / 2;
        if (d < bd) { bd = d; best = s; }
      }
    }
    if (!best || bd > 4) return '';
    return best.n || TYPE_NAME[best.t] || '';
  };
  world.solidAt = (x, z) => solid.get(x, z) !== 0;
  world.inBounds = inb;

  // ---------- materials ----------
  const fac = [0, 1, 2].map((v) => facadeTexture(v, 11, aniso));
  const wallMats = fac.map((f) => new THREE.MeshStandardMaterial({
    map: f.map, emissiveMap: f.emissive, emissive: new THREE.Color('#ffffff'), emissiveIntensity: 0, vertexColors: true, roughness: 0.82, metalness: 0,
  }));
  const roofMat = new THREE.MeshStandardMaterial({ map: roofTexture(5, aniso), vertexColors: true, roughness: 0.75, metalness: 0.1 });
  const stoneMat = new THREE.MeshStandardMaterial({ map: stoneTexture(3, aniso), vertexColors: true, roughness: 0.9 });
  const gateMat = new THREE.MeshStandardMaterial({ vertexColors: true, roughness: 0.45, metalness: 0.6 });
  world.wallMats = wallMats;

  const wallB = [new Bucket(), new Bucket(), new Bucket()];
  const roofB = new Bucket(), stoneB = new Bucket(), gateB = new Bucket();
  const V = (x, y, z) => [x, y, z];

  function addWalls(bucket, poly, y0, y1, col, vScale, uOff = 0, uScale = 12) {
    let u = uOff;
    for (let i = 0; i < poly.length; i++) {
      const a = poly[i], b = poly[(i + 1) % poly.length];
      const dx = b[0] - a[0], dz = b[1] - a[1], len = Math.hypot(dx, dz);
      if (len < 0.01) continue;
      const n = [dz / len, 0, -dx / len];
      const u0 = u / uScale, u1 = (u + len) / uScale;
      const v0 = y0 / vScale, v1 = y1 / vScale;
      bucket.tri(V(a[0], y0, a[1]), V(a[0], y1, a[1]), V(b[0], y1, b[1]), n, [u0, v0], [u0, v1], [u1, v1], col);
      bucket.tri(V(a[0], y0, a[1]), V(b[0], y1, b[1]), V(b[0], y0, b[1]), n, [u0, v0], [u1, v1], [u1, v0], col);
      u += len;
    }
  }
  function addFlatRoof(bucket, poly, y, col) {
    const tri = THREE.ShapeUtils.triangulateShape(poly.map((p) => new THREE.Vector2(p[0], p[1])), []);
    for (const t of tri) {
      const a = poly[t[0]], b = poly[t[1]], c = poly[t[2]];
      let A = V(a[0], y, a[1]), B = V(b[0], y, b[1]), C = V(c[0], y, c[1]);
      const cr = (B[2] - A[2]) * (C[0] - A[0]) - (B[0] - A[0]) * (C[2] - A[2]); // y of (B-A)x(C-A)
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
  function addHip(bucket, cx, cz, ang, hx, hz, y, rh, col, over = 0.45) {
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

  // ---------- OSM buildings ----------
  let nOsm = 0;
  for (const b of data.buildings) {
    let poly = b.p.slice(0, -1);
    if (poly.length < 3 || !poly.some((q) => inb(q[0], q[1]))) continue;
    if (polyArea(poly) < 0) poly = poly.slice().reverse();
    const area = Math.abs(polyArea(poly));
    if (area < 6) continue;
    let h = b.h;
    if (!h) h = b.k === 'apartments' ? 15.5 : (b.k === 'industrial' || b.k === 'manufacture') ? 8 : b.k === 'garages' ? 3 : 3.2 * (1 + Math.floor(rnd() * 2));
    const variant = b.k === 'apartments' ? 0 : (b.k === 'industrial' || b.k === 'manufacture' || b.k === 'garages') ? 2 : 1;
    const col = jitterCol(TINTS[Math.floor(rnd() * TINTS.length)], rnd);
    addWalls(wallB[variant], poly, 0, h, col, 9.3, rnd() * 12);
    const rc = jitterCol('#777a7c', rnd);
    addFlatRoof(roofB, poly, h, rc);
    addWalls(roofB, poly, h, h + 0.5, rc, 4);
    occ.stampPoly(poly, 3, 1.2); solid.stampPoly(poly, 1, 0.3);
    nOsm++;
  }

  // ---------- procedural houses & walls along streets ----------
  const trees = [], cypress = [];
  const lamps = [];
  const pathLen = (pl) => { const c = [0]; for (let i = 1; i < pl.length; i++) c.push(c[i - 1] + Math.hypot(pl[i][0] - pl[i - 1][0], pl[i][1] - pl[i - 1][1])); return c; };
  const pointAt = (pl, cum, s) => {
    let i = 1; while (i < pl.length - 1 && cum[i] < s) i++;
    const seg = cum[i] - cum[i - 1] || 1, t = (s - cum[i - 1]) / seg;
    const ax = pl[i - 1][0], az = pl[i - 1][1], bx = pl[i][0], bz = pl[i][1];
    const l = Math.hypot(bx - ax, bz - az) || 1;
    return { x: ax + (bx - ax) * t, z: az + (bz - az) * t, tx: (bx - ax) / l, tz: (bz - az) / l };
  };
  let nHouse = 0;
  const orderRoads = roads.filter((r) => HOUSE_ROADS.has(r.t));
  for (const r of orderRoads) {
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    if (L < 12) continue;
    for (const side of [-1, 1]) {
      let s = 2 + rnd() * 8;
      while (s < L - 4) {
        const roll = rnd();
        const kind = roll < 0.62 ? 'house' : roll < 0.8 ? 'apt' : roll < 0.9 ? 'shop' : 'yard';
        const lw = kind === 'apt' ? 17 + rnd() * 6 : kind === 'shop' ? 10 + rnd() * 4 : 9 + rnd() * 7;
        const mid = pointAt(r.p, cum, Math.min(L, s + lw / 2));
        const nx = -mid.tz * side, nz = mid.tx * side;
        const ang = Math.atan2(mid.tz, mid.tx);
        const d0 = r.w / 2 + 1.5;
        const sb = kind === 'apt' ? 3 + rnd() * 3 : 2.2 + rnd() * 3;
        const hd = kind === 'apt' ? 10 + rnd() * 2 : kind === 'shop' ? 8 : 7 + rnd() * 3.5;
        const hw = Math.min(lw - 1.2, kind === 'apt' ? lw - 2 : 6 + rnd() * 4.5);
        const lotD = sb + hd + 0.8;
        const cxl = mid.x + nx * (d0 + lotD / 2), czl = mid.z + nz * (d0 + lotD / 2);
        // lot frame: local x along road tangent (flip so facing road)
        const lang = Math.atan2(nz, nx) + Math.PI / 2; // local x axis direction (tangent-ish)
        if (!inb(cxl, czl) || occ.rectBlocked(cxl, czl, lw / 2, lotD / 2, lang)) { s += 3.5; continue; }
        occ.stampRect(cxl, czl, lw / 2, lotD / 2, lang, 4);
        // house
        const hxc = mid.x + nx * (d0 + sb + hd / 2), hzc = mid.z + nz * (d0 + sb + hd / 2);
        const col = jitterCol(TINTS[Math.floor(rnd() * TINTS.length)], rnd, 0.05);
        const floors = kind === 'apt' ? 4 + Math.floor(rnd() * 2) : kind === 'shop' ? 1 : 1 + (rnd() < 0.55 ? 1 : 0) + (rnd() < 0.1 ? 1 : 0);
        const fh = kind === 'shop' ? 3.8 : 3.1, h = floors * fh;
        if (kind !== 'yard') {
          const c = Math.cos(lang), sn = Math.sin(lang);
          const T = (x, z) => [hxc + x * c - z * sn, hzc + x * sn + z * c];
          let poly = [T(-hw / 2, -hd / 2), T(hw / 2, -hd / 2), T(hw / 2, hd / 2), T(-hw / 2, hd / 2)];
          if (polyArea(poly) < 0) poly = poly.reverse();
          const variant = kind === 'apt' ? 0 : kind === 'shop' ? 2 : 1;
          addWalls(wallB[variant], poly, 0, h, col, 9.3, rnd() * 12);
          const hip = kind === 'house' && rnd() < 0.5;
          const rcol = jitterCol(hip ? ROOFS[Math.floor(rnd() * ROOFS.length)] : '#7d7f80', rnd);
          if (hip) addHip(roofB, hxc, hzc, lang, hw / 2, hd / 2, h, 1.3 + rnd() * 1.2, rcol);
          else {
            addFlatRoof(roofB, poly, h, rcol);
            addWalls(roofB, poly, h, h + 0.55, rcol, 4);
            if (rnd() < 0.5) addBox(roofB, hxc + (rnd() - 0.5) * hw * 0.5, hzc + (rnd() - 0.5) * hd * 0.5, lang, 0.5, 0.5, h, h + 1.1, jitterCol('#9a9a9a', rnd), 3); // tank/stairwell
          }
          solid.stampRect(hxc, hzc, hw / 2 + 0.2, hd / 2 + 0.2, lang, 1);
        }
        // front wall + gate
        const fh2 = 1.7 + rnd() * 0.8;
        const fcx = mid.x + nx * d0, fcz = mid.z + nz * d0;
        const stCol = jitterCol(TINTS[Math.floor(rnd() * TINTS.length)], rnd, 0.08).multiplyScalar(0.92);
        const gateW = 3.1, gOff = (rnd() - 0.5) * (lw - gateW - 3);
        const tcx = Math.cos(lang), tcz = Math.sin(lang);
        const wallSeg = (a0, a1) => {
          const l = a1 - a0; if (l < 0.3) return;
          const cc = (a0 + a1) / 2;
          const x = fcx + tcx * cc, z = fcz + tcz * cc;
          addBox(stoneB, x, z, lang, l / 2, 0.14, 0, fh2, stCol, 3);
          solid.stampRect(x, z, l / 2, 0.3, lang, 1);
        };
        const gx0 = gOff - gateW / 2, gx1 = gOff + gateW / 2;
        wallSeg(-lw / 2, gx0); wallSeg(gx1, lw / 2);
        // gate leaf & pillars
        const gcol = jitterCol(GATES[Math.floor(rnd() * GATES.length)], rnd, 0.1);
        addBox(gateB, fcx + tcx * gOff, fcz + tcz * gOff, lang, gateW / 2 - 0.1, 0.05, 0, fh2 + 0.35, gcol, 2);
        for (const sgn of [-1, 1]) addBox(stoneB, fcx + tcx * (gOff + sgn * (gateW / 2 + 0.2)), fcz + tcz * (gOff + sgn * (gateW / 2 + 0.2)), lang, 0.22, 0.22, 0, fh2 + 0.6, stCol, 2);
        // side walls (short return) to give street canyon look
        if (rnd() < 0.7) for (const sgn of [-1, 1]) {
          const x = fcx + tcx * sgn * (lw / 2) - nx * 0, z = fcz + tcz * sgn * (lw / 2);
          const cxs = x + nx * (lotD / 2), czs = z + nz * (lotD / 2);
          addBox(stoneB, cxs, czs, lang + Math.PI / 2, lotD / 2, 0.13, 0, fh2 * 0.95, stCol, 3);
        }
        nHouse++;
        // yard tree
        if (rnd() < 0.5) {
          const tx2 = mid.x + nx * (d0 + 1.4 + rnd() * 1.2) + tcx * (rnd() - 0.5) * lw * 0.7, tz2 = mid.z + nz * (d0 + 1.4 + rnd() * 1.2) + tcz * (rnd() - 0.5) * lw * 0.7;
          (rnd() < 0.3 ? cypress : trees).push([tx2, tz2, 0.8 + rnd() * 0.7]);
        }
        s += lw + 0.3 + rnd() * 1.5;
      }
    }
  }
  world.stats.houses = nHouse; world.stats.osmBuildings = nOsm;

  // ---------- trees in cemeteries / forests / along roads ----------
  for (const a of data.areas) {
    if (!['cemetery', 'forest', 'wood', 'park', 'grass', 'allotments', 'residential'].includes(a.k)) continue;
    const p = a.p;
    let minx = 1e9, maxx = -1e9, minz = 1e9, maxz = -1e9;
    for (const q of p) { minx = Math.min(minx, q[0]); maxx = Math.max(maxx, q[0]); minz = Math.min(minz, q[1]); maxz = Math.max(maxz, q[1]); }
    const dens = a.k === 'forest' || a.k === 'wood' ? 0.012 : a.k === 'cemetery' ? 0.004 : a.k === 'residential' ? 0.0007 : 0.003;
    const n = Math.min(900, Math.floor(Math.abs(polyArea(p)) * dens));
    for (let i = 0, tries = 0; i < n && tries < n * 6; tries++) {
      const x = minx + rnd() * (maxx - minx), z = minz + rnd() * (maxz - minz);
      if (!inb(x, z) || !pointInPoly(x, z, p)) continue;
      if (occ.get(x, z) === 1 || occ.get(x, z) === 3 || occ.get(x, z) === 4) continue;
      (rnd() < (a.k === 'cemetery' ? 0.7 : 0.25) ? cypress : trees).push([x, z, 0.8 + rnd() * 0.9]); i++;
    }
  }
  // street trees on main roads
  for (const r of roads) {
    if (!['tertiary', 'secondary', 'unclassified', 'residential'].includes(r.t)) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    for (let s = 6 + rnd() * 6; s < L - 3; s += 14 + rnd() * 10) {
      const m = pointAt(r.p, cum, s), side = rnd() < 0.5 ? -1 : 1;
      const x = m.x - m.tz * side * (r.w / 2 + 1.0), z = m.z + m.tx * side * (r.w / 2 + 1.0);
      if (!inb(x, z) || occ.get(x, z) === 3 || occ.get(x, z) === 4) continue;
      trees.push([x, z, 0.7 + rnd() * 0.6]);
    }
  }
  // lamps
  for (const r of roads) {
    if (!LAMP_ROADS.has(r.t)) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    let flip = rnd() < 0.5 ? 1 : -1;
    const step = r.t === 'secondary' || r.t === 'tertiary' ? 30 : 38;
    for (let s = 8 + rnd() * 10; s < L - 4; s += step) {
      const m = pointAt(r.p, cum, s); flip = -flip;
      const off = r.w / 2 + 0.8;
      const x = m.x - m.tz * flip * off, z = m.z + m.tx * flip * off;
      if (!inb(x, z)) continue;
      const o = occ.get(x, z);
      if (o === 3 || o === 4) continue;
      lamps.push({ x, z, dx: m.tz * flip, dz: -m.tx * flip }); // arm points toward the road
      solid.stampRect(x, z, 0.25, 0.25, 0, 1);
    }
  }
  world.lampPos = lamps;

  // ---------- junction name plates, OSM signs ----------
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
      if (seen.some((s) => Math.hypot(s[0] - j.x, s[1] - j.z) < 45)) continue;
      // candidate offsets at corners
      const w = Math.max(...[...j.rs].map((r) => r.w));
      for (const [ox, oz] of [[1, 1], [-1, 1], [1, -1], [-1, -1]]) {
        const x = j.x + ox * (w / 2 + 1.1), z = j.z + oz * (w / 2 + 1.1);
        const o = occ.get(x, z);
        if (o === 3 || o === 4 || o === 1) continue;
        plates.push({ x, z, name: main.n, ang: Math.atan2(oz, ox) });
        seen.push([j.x, j.z]);
        solid.stampRect(x, z, 0.2, 0.2, 0, 1);
        break;
      }
    }
  }
  const signSpecs = data.signs.filter((s) => inb(s.p[0], s.p[1]));

  // ---------- parked cars ----------
  const parked = [];
  for (const r of roads) {
    if (!['living_street', 'residential', 'tertiary', 'service', 'unclassified'].includes(r.t) || r.w < 4.4) continue;
    const cum = pathLen(r.p), L = cum[cum.length - 1];
    for (let s = 5; s < L - 5; s += 6.5) {
      if (rnd() > 0.12) continue;
      const m = pointAt(r.p, cum, s), side = rnd() < 0.5 ? -1 : 1;
      const off = r.w / 2 - 1.0;
      const x = m.x - m.tz * side * off, z = m.z + m.tx * side * off;
      const yaw = Math.atan2(-m.tx, -m.tz) + (rnd() < 0.5 ? Math.PI : 0) + (rnd() - 0.5) * 0.06;
      if (!inb(x, z) || solid.get(x, z)) continue;
      if (Math.hypot(x - 0, z - 0) < 0) continue;
      parked.push({ x, z, yaw, c: Math.floor(rnd() * CAR_COLORS.length) });
      solid.stampRect(x, z, 2.3, 0.95, Math.atan2(-Math.cos(yaw), -Math.sin(yaw)), 1);
    }
  }
  world.parked = parked;

  // ---------- spawn & checkpoints from main street ----------
  const main = roads.find((r) => r.id === data.mainStreet);
  {
    const cum = pathLen(main.p), L = cum[cum.length - 1];
    const a = pointAt(main.p, cum, 14);
    world.spawn = { x: a.x, z: a.z, yaw: Math.atan2(a.tx, a.tz) + Math.PI };
    world.mainStreet = main;
    for (let s = 130; s < L - 20; s += 130) {
      const m = pointAt(main.p, cum, s);
      world.checkpoints.push({ x: m.x, z: m.z, ang: Math.atan2(m.tx, m.tz) });
    }
    const m = pointAt(main.p, cum, L - 8);
    world.checkpoints.push({ x: m.x, z: m.z, ang: Math.atan2(m.tx, m.tz), finish: true });
    world.mainLength = L;
  }
  // keep the spawn clear
  for (let i = 0; i < 12; i++) {
    // nothing to do: roads are free of solids
  }

  // ---------- build meshes ----------
  const addMesh = (g, mat, cast = true, recv = true) => {
    if (!g) return;
    const m = new THREE.Mesh(g, mat); m.castShadow = cast; m.receiveShadow = recv;
    world.group.add(m); return m;
  };
  wallB.forEach((b, i) => addMesh(b.build(), wallMats[i]));
  addMesh(roofB.build(), roofMat); addMesh(stoneB.build(), stoneMat); addMesh(gateB.build(), gateMat);

  // trees (instanced)
  const trunkG = new THREE.CylinderGeometry(0.12, 0.2, 2.6, 6).translate(0, 1.3, 0);
  const crownG = new THREE.IcosahedronGeometry(1.7, 1); crownG.translate(0, 3.6, 0);
  crownG.scale(1, 0.85, 1);
  const cypG = new THREE.ConeGeometry(0.8, 6.5, 8).translate(0, 3.25, 0);
  const mkInst = (g, mat, list, colFn, cast = true, stamp = true) => {
    if (!list.length) return null;
    const im = new THREE.InstancedMesh(g, mat, list.length);
    const m4 = new THREE.Matrix4(), q = new THREE.Quaternion(), c = new THREE.Color();
    list.forEach((t, i) => {
      q.setFromEuler(new THREE.Euler(0, rnd() * 6.28, 0));
      m4.compose(new THREE.Vector3(t[0], 0, t[1]), q, new THREE.Vector3(t[2], t[2] * (0.9 + rnd() * 0.3), t[2]));
      im.setMatrixAt(i, m4);
      im.setColorAt(i, colFn(c, i));
      if (stamp) solid.stampRect(t[0], t[1], 0.35, 0.35, 0, 1);
    });
    im.castShadow = cast; im.receiveShadow = true; im.frustumCulled = false;
    world.group.add(im); return im;
  };
  const trunkMat = new THREE.MeshStandardMaterial({ color: '#4a3b2c', roughness: 1 });
  const leafMat = new THREE.MeshStandardMaterial({ color: '#fff', roughness: 0.9 });
  const leafCols = ['#7d8240', '#8a8c3c', '#5f7a3a', '#a08a3a', '#6d7a45', '#b09040'];
  mkInst(trunkG, trunkMat, trees, (c) => c.set('#ffffff'));
  mkInst(crownG, leafMat, trees, (c) => c.set(leafCols[Math.floor(rnd() * leafCols.length)]).convertSRGBToLinear(), true, false);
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
      // arm local +z toward road: rotate so +z -> (dx,dz)
      q.setFromAxisAngle(up, Math.atan2(l.dx, l.dz));
      m4.compose(new THREE.Vector3(l.x, 0, l.z), q, new THREE.Vector3(1, 1, 1));
      pm.setMatrixAt(i, m4); hm.setMatrixAt(i, m4);
      l.hx = l.x + l.dx * 1.55; l.hz = l.z + l.dz * 1.55;
    });
    pm.castShadow = true; pm.frustumCulled = false; hm.frustumCulled = false;
    world.group.add(pm, hm);
    // glow sprites + ground light pools (additive, no real lights needed)
    const gt = glowTexture();
    const gp = new Float32Array(lamps.length * 3);
    lamps.forEach((l, i) => gp.set([l.hx, 7.1, l.hz], i * 3));
    const gg = new THREE.BufferGeometry(); gg.setAttribute('position', new THREE.BufferAttribute(gp, 3));
    world.lampGlow = new THREE.Points(gg, new THREE.PointsMaterial({ map: gt, size: 3.2, sizeAttenuation: true, color: '#ffb766', transparent: true, depthWrite: false, blending: THREE.AdditiveBlending, opacity: 0 }));
    world.lampGlow.frustumCulled = false; world.lampGlow.renderOrder = 20;
    world.group.add(world.lampGlow);
    const poolM = new THREE.MeshBasicMaterial({ map: gt, color: '#ff9f4a', transparent: true, depthWrite: false, blending: THREE.AdditiveBlending, opacity: 0 });
    const pool = new THREE.InstancedMesh(new THREE.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), poolM, lamps.length);
    lamps.forEach((l, i) => {
      m4.compose(new THREE.Vector3(l.hx - l.dx * 0.4, 0.05, l.hz - l.dz * 0.4), new THREE.Quaternion(), new THREE.Vector3(17, 1, 17));
      pool.setMatrixAt(i, m4);
    });
    pool.frustumCulled = false; pool.renderOrder = 3;
    world.lampPool = pool; world.group.add(pool);
    // real light pool
    world.lampLights = [];
    for (let i = 0; i < opts.lampLights; i++) {
      const L = new THREE.PointLight('#ffb25f', 0, 30, 1.6);
      world.group.add(L); world.lampLights.push(L);
    }
  }

  // parked cars (instanced)
  {
    const g = carGeometries();
    const bodyG = mergeGeometries([g.lower.clone(), g.roof.clone().toNonIndexed()]);
    const wheelsG = mergeGeometries([[-0.86, -1.42], [0.86, -1.42], [-0.86, 1.38], [0.86, 1.38]].map(([x, z]) => g.tire.clone().translate(x, 0.34, z)));
    const n = parked.length;
    if (n) {
      const bm = new THREE.InstancedMesh(bodyG, new THREE.MeshPhysicalMaterial({ color: '#fff', metalness: 0.6, roughness: 0.3, clearcoat: 1, clearcoatRoughness: 0.08 }), n);
      const cm = new THREE.InstancedMesh(g.cabin, new THREE.MeshPhysicalMaterial({ color: '#0b1218', metalness: 0.9, roughness: 0.08 }), n);
      const wm = new THREE.InstancedMesh(wheelsG, new THREE.MeshStandardMaterial({ color: '#121212', roughness: 0.9 }), n);
      const m4 = new THREE.Matrix4(), q = new THREE.Quaternion(), c = new THREE.Color();
      parked.forEach((p, i) => {
        q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), p.yaw);
        const sc = 0.85 + (i % 3) * 0.07;
        m4.compose(new THREE.Vector3(p.x, 0, p.z), q, new THREE.Vector3(1, sc, 1));
        bm.setMatrixAt(i, m4); cm.setMatrixAt(i, m4); wm.setMatrixAt(i, m4);
        bm.setColorAt(i, c.set(CAR_COLORS[p.c]));
      });
      for (const m of [bm, cm, wm]) { m.castShadow = true; m.frustumCulled = false; world.group.add(m); }
    }
  }

  // name plates
  {
    const poleG = new THREE.CylinderGeometry(0.04, 0.04, 2.9, 6).translate(0, 1.45, 0);
    const poleMat = new THREE.MeshStandardMaterial({ color: '#8c8f94', metalness: 0.7, roughness: 0.5 });
    const cache = new Map();
    for (const p of plates) {
      const pole = new THREE.Mesh(poleG, poleMat); pole.position.set(p.x, 0, p.z); world.group.add(pole);
      if (!cache.has(p.name)) {
        cache.set(p.name, new THREE.MeshStandardMaterial({ map: signTexture(p.name, 'Bakı · Qaraçuxur'), roughness: 0.5, side: THREE.DoubleSide, emissive: '#ffffff', emissiveMap: null, emissiveIntensity: 0 }));
      }
      const m = new THREE.Mesh(new THREE.PlaneGeometry(1.5, 0.47), cache.get(p.name));
      m.position.set(p.x, 2.65, p.z); m.rotation.y = p.ang + Math.PI / 2;
      world.group.add(m);
    }
    // the main street gets plates every ~100 m
    const cum = pathLen(main.p), L = cum[cum.length - 1];
    const mat16 = new THREE.MeshStandardMaterial({ map: signTexture('16-cı Qaraçuxur küç.', 'Bakı · Qaraçuxur qəs.'), roughness: 0.5, side: THREE.DoubleSide });
    for (let s = 40; s < L - 10; s += 95) {
      const m = pointAt(main.p, cum, s);
      for (const side of [1]) {
        const x = m.x - m.tz * side * (main.w / 2 + 1.0), z = m.z + m.tx * side * (main.w / 2 + 1.0);
        if (solid.get(x, z)) continue;
        const pole = new THREE.Mesh(poleG, poleMat); pole.position.set(x, 0, z); world.group.add(pole);
        const pl = new THREE.Mesh(new THREE.PlaneGeometry(1.5, 0.47), mat16);
        pl.position.set(x, 2.65, z); pl.rotation.y = Math.atan2(m.tx, m.tz) + Math.PI;
        world.group.add(pl);
      }
    }
  }

  // OSM signs: zebra crossings, stop signs, bus stops
  {
    const zebra = [], stops = [], buses = [];
    for (const s of signSpecs) {
      // nearest segment for orientation
      let best = null, bd = 1e9;
      for (const sg of segs) { const d = segDist(s.p[0], s.p[1], sg.ax, sg.az, sg.bx, sg.bz); if (d < bd) { bd = d; best = sg; } }
      if (!best) continue;
      const tx = best.bx - best.ax, tz = best.bz - best.az, l = Math.hypot(tx, tz) || 1;
      const ang = Math.atan2(tz, tx);
      if (s.k === 'crossing' && bd < 8) zebra.push({ x: s.p[0], z: s.p[1], ang, w: best.w });
      else if ((s.k === 'stop' || s.k === 'give_way') && bd < 8) stops.push({ x: s.p[0] - tz / l * (best.w / 2 + 0.7), z: s.p[1] + tx / l * (best.w / 2 + 0.7), ang });
      else if (s.k === 'bus_stop' && bd < 15) buses.push({ x: s.p[0], z: s.p[1], ang });
    }
    const stripeG = new THREE.PlaneGeometry(0.5, 3).rotateX(-Math.PI / 2);
    const stripeM = new THREE.MeshStandardMaterial({ color: '#d9d9d4', roughness: 0.6, polygonOffset: true, polygonOffsetFactor: -2 });
    for (const z of zebra) {
      const n = Math.max(4, Math.floor((z.w - 0.6) / 0.9));
      for (let i = 0; i < n; i++) {
        const m = new THREE.Mesh(stripeG, stripeM);
        const off = (i - (n - 1) / 2) * 0.9;
        const c = Math.cos(z.ang), s = Math.sin(z.ang);
        m.rotation.y = -z.ang; // stripes' long axis (z) along road tangent? rotate so they run across the road
        m.position.set(z.x - s * off * -1 * 0 + (-s) * off * 0, 0.045, z.z);
        // stripes lie along the road direction, stacked across the road
        m.position.set(z.x + (-s) * off, 0.045, z.z + c * off);
        m.rotation.y = -z.ang + Math.PI / 2;
        world.group.add(m);
      }
    }
    const stopG = new THREE.CircleGeometry(0.4, 8).rotateZ(Math.PI / 8);
    const stopM = new THREE.MeshStandardMaterial({ color: '#c8211f', roughness: 0.4, side: THREE.DoubleSide, emissive: '#400', emissiveIntensity: 0.2 });
    for (const s of stops) {
      const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 2.6, 6).translate(0, 1.3, 0), new THREE.MeshStandardMaterial({ color: '#888', metalness: 0.7 }));
      pole.position.set(s.x, 0, s.z); world.group.add(pole);
      const m = new THREE.Mesh(stopG, stopM); m.position.set(s.x, 2.5, s.z); m.rotation.y = s.ang; world.group.add(m);
    }
    for (const b of buses) {
      const gr = new THREE.Group();
      const frame = new THREE.MeshStandardMaterial({ color: '#2a5a8a', metalness: 0.6, roughness: 0.4 });
      const roof = new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.1, 1.5).translate(0, 2.5, 0), frame);
      const back = new THREE.Mesh(new THREE.BoxGeometry(3.3, 2.2, 0.05).translate(0, 1.2, -0.7), new THREE.MeshPhysicalMaterial({ color: '#9ec3d6', transparent: true, opacity: 0.35, roughness: 0.1 }));
      gr.add(roof, back);
      for (const sx of [-1.6, 1.6]) gr.add(new THREE.Mesh(new THREE.BoxGeometry(0.08, 2.5, 0.08).translate(sx, 1.25, -0.7), frame));
      gr.position.set(b.x, 0, b.z); gr.rotation.y = -b.ang;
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
        if (occ.get(m.x, m.z) === 3) continue;
        list.push([m.x, m.z, Math.atan2(m.tx, m.tz)]);
      }
    }
    if (list.length) {
      const im = new THREE.InstancedMesh(dashG, dashM, list.length);
      const m4 = new THREE.Matrix4(), q = new THREE.Quaternion();
      list.forEach((d, i) => {
        q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), d[2]);
        m4.compose(new THREE.Vector3(d[0], 0.045, d[1]), q, new THREE.Vector3(1, 1, 1));
        im.setMatrixAt(i, m4);
      });
      im.frustumCulled = false; im.receiveShadow = true;
      world.group.add(im);
    }
  }

  // Azerbaijan flag at the start line
  {
    const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.07, 9, 8).translate(0, 4.5, 0), new THREE.MeshStandardMaterial({ color: '#bbb', metalness: 0.8, roughness: 0.3 }));
    const s = world.spawn;
    const px = s.x - Math.cos(s.yaw) * 3.7, pz = s.z + Math.sin(s.yaw) * 3.7;
    pole.position.set(px, 0, pz); pole.castShadow = true;
    world.group.add(pole);
    const uni = { uT: { value: 0 } };
    const fm = new THREE.MeshStandardMaterial({ map: flagTexture(), side: THREE.DoubleSide, roughness: 0.7 });
    fm.onBeforeCompile = (sh) => {
      sh.uniforms.uT = uni.uT;
      sh.vertexShader = sh.vertexShader.replace('#include <common>', '#include <common>\nuniform float uT;')
        .replace('#include <begin_vertex>', '#include <begin_vertex>\nfloat w = (position.x + 1.5)/3.0; transformed.z += sin(position.x*3.2 - uT*4.0 + position.y*2.0) * 0.18 * w; transformed.y += sin(position.x*2.0 - uT*3.0)*0.05*w;');
    };
    const flag = new THREE.Mesh(new THREE.PlaneGeometry(3, 1.5, 24, 6), fm);
    flag.position.set(px + 1.55, 8.0, pz); flag.castShadow = true;
    world.group.add(flag);
    world.flagUni = uni;
  }

  // checkpoint gates
  {
    world.gates = [];
    const torus = new THREE.TorusGeometry(3.8, 0.09, 8, 48);
    world.checkpoints.forEach((c, i) => {
      const mat = new THREE.MeshBasicMaterial({ color: '#22d3ee' });
      const m = new THREE.Mesh(torus, mat);
      m.position.set(c.x, 4.2, c.z); m.rotation.y = c.ang + Math.PI / 2 + Math.PI / 2;
      m.rotation.y = c.ang;
      world.group.add(m); world.gates.push(m);
    });
  }

  // update hooks
  const tmp = new THREE.Vector3();
  let lampT = 0;
  world.update = (dt, t, carPos, dark) => {
    if (world.flagUni) world.flagUni.uT.value = t;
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
        if (c) L.position.set(c[1].hx, 6.8, c[1].hz);
        L.userData.on = !!c;
      });
    }
    for (const L of world.lampLights) L.intensity = L.userData.on ? world.lampIntensity : 0;
  };
  world.lampIntensity = 0;
  world.setLook = (p) => {
    for (const m of wallMats) m.emissiveIntensity = p.windows * 1.6;
    world.lampMat.emissiveIntensity = p.lamps * 3.5;
    world.lampGlow.material.opacity = p.lamps * 0.7;
    world.lampPool.material.opacity = p.lamps * 0.22;
    world.lampIntensity = p.lamps * 70;
  };
  world.stats.lamps = lamps.length; world.stats.trees = trees.length + cypress.length; world.stats.parked = parked.length; world.stats.plates = plates.length;
  return world;
}
