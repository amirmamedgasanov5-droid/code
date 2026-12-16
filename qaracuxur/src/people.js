// Pedestrians, shoppers and live football matches. All procedural, instanced (one draw call per body part).
import * as THREE from 'three';
import { mulberry32, pointInPoly } from './util.js';
import { Terrain } from './terrain.js';

const SKIN = ['#e7bd9a', '#d7a27c', '#c28a63', '#f0cdb0', '#a8704c'];
const SHIRT = ['#2d3a55', '#5a2a2a', '#d9d9d4', '#33404a', '#7a6a4a', '#3a5a45', '#1b1b1d', '#8a2b36', '#5d6d7e', '#c9a35b'];
const PANTS = ['#1b1b1d', '#2b3446', '#3a3a3d', '#4a4034', '#222c3a'];
const TEAM_A = { shirt: '#c8202a', pants: '#f2f2f2' }, TEAM_B = { shirt: '#1f4fa8', pants: '#e8c53a' };

class Crowd {
  constructor(cap, castShadow) {
    this.cap = cap; this.actors = [];
    const mats = (c) => new THREE.MeshStandardMaterial({ color: c, roughness: 0.85 });
    const box = (w, h, d, ty = 0) => new THREE.BoxGeometry(w, h, d).translate(0, ty, 0);
    this.geo = {
      torso: box(0.44, 0.6, 0.24), head: new THREE.SphereGeometry(0.12, 10, 8),
      leg: box(0.17, 0.9, 0.19, -0.45), arm: box(0.1, 0.62, 0.12, -0.31),
    };
    const mk = (g) => { const m = new THREE.InstancedMesh(g, mats('#fff'), cap); m.frustumCulled = false; m.castShadow = castShadow; m.count = 0; return m; };
    this.m = { torso: mk(this.geo.torso), head: mk(this.geo.head), legL: mk(this.geo.leg), legR: mk(this.geo.leg), armL: mk(this.geo.arm), armR: mk(this.geo.arm) };
    this.group = new THREE.Group(); for (const k in this.m) this.group.add(this.m[k]);
    this._m = new THREE.Matrix4(); this._q = new THREE.Quaternion(); this._qa = new THREE.Quaternion(); this._v = new THREE.Vector3(); this._s = new THREE.Vector3(); this._c = new THREE.Color();
    this._e = new THREE.Euler(); this._ax = new THREE.Vector3(1, 0, 0);
  }
  add(a) { if (this.actors.length >= this.cap) return null; this.actors.push(a); this._colour(this.actors.length - 1); return a; }
  _colour(i) {
    const a = this.actors[i], c = this._c;
    this.m.torso.setColorAt(i, c.set(a.shirt)); this.m.head.setColorAt(i, c.set(a.skin));
    this.m.legL.setColorAt(i, c.set(a.pants)); this.m.legR.setColorAt(i, c.set(a.pants));
    const sl = a.sleeve ? a.shirt : a.skin; this.m.armL.setColorAt(i, c.set(sl)); this.m.armR.setColorAt(i, c.set(sl));
    for (const k in this.m) if (this.m[k].instanceColor) this.m[k].instanceColor.needsUpdate = true;
  }
  recolour(i) { this._colour(i); }
  update() {
    const n = this.actors.length, { _m: m, _q: q, _qa: qa, _v: v, _s: s } = this;
    for (const k in this.m) this.m[k].count = n;
    for (let i = 0; i < n; i++) {
      const a = this.actors[i], sc = a.h || 1, cy = Math.cos(a.yaw), sy = Math.sin(a.yaw);
      q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), a.yaw);
      s.set(a.vis ? sc : 0, a.vis ? sc : 0, a.vis ? sc : 0);
      const put = (mesh, ox, oy, oz, ang) => {
        // local offset rotated by yaw; local rotation about X (swing) then yaw
        const wx = ox * cy + oz * sy, wz = -ox * sy + oz * cy;
        v.set(a.x + wx * sc, a.y + oy * sc, a.z + wz * sc);
        qa.setFromAxisAngle(this._ax, ang); qa.premultiply(q);
        m.compose(v, qa, s); mesh.setMatrixAt(i, m);
      };
      const sw = a.swing || 0, lean = a.lean || 0;
      put(this.m.torso, 0, 1.2, 0, -lean); put(this.m.head, 0, 1.64, -0.02, 0);
      put(this.m.legL, -0.11, 0.9, 0, sw); put(this.m.legR, 0.11, 0.9, 0, -sw);
      put(this.m.armL, -0.28, 1.47, 0, -sw * (a.armK ?? 0.9)); put(this.m.armR, 0.28, 1.47, 0, sw * (a.armK ?? 0.9));
    }
    for (const k in this.m) this.m[k].instanceMatrix.needsUpdate = true;
  }
}

function obbOf(poly) {
  let li = 0, lm = 0;
  for (let i = 0; i < poly.length; i++) { const a = poly[i], b = poly[(i + 1) % poly.length]; const l = Math.hypot(b[0] - a[0], b[1] - a[1]); if (l > lm) { lm = l; li = i; } }
  const a0 = poly[li], a1 = poly[(li + 1) % poly.length], ang = Math.atan2(a1[1] - a0[1], a1[0] - a0[0]), c = Math.cos(ang), s = Math.sin(ang);
  const cx = poly.reduce((q, p) => q + p[0], 0) / poly.length, cz = poly.reduce((q, p) => q + p[1], 0) / poly.length;
  let mnx = 1e9, mxx = -1e9, mnz = 1e9, mxz = -1e9;
  for (const p of poly) { const u = (p[0] - cx) * c + (p[1] - cz) * s, v = -(p[0] - cx) * s + (p[1] - cz) * c; mnx = Math.min(mnx, u); mxx = Math.max(mxx, u); mnz = Math.min(mnz, v); mxz = Math.max(mxz, v); }
  const ou = (mxx + mnx) / 2, ov = (mxz + mnz) / 2;
  let hx = (mxx - mnx) / 2, hz = (mxz - mnz) / 2, a = ang;
  if (hz > hx) { [hx, hz] = [hz, hx]; a += Math.PI / 2; }
  return { cx: cx + ou * c - ov * s, cz: cz + ou * s + ov * c, ang: a, hx, hz };
}

export function buildPeople(world, data, opts) {
  const rnd = mulberry32(777), n = opts.people ?? 60;
  const group = new THREE.Group();
  const roads = world.roadList.filter((r) => ['residential', 'living_street', 'tertiary', 'secondary', 'unclassified', 'pedestrian', 'footway', 'service'].includes(r.t));
  const mids = roads.map((r) => r.p[(r.p.length / 2) | 0]);
  const crowd = new Crowd(n + 80 + 14, opts.shadows);
  group.add(crowd.group);
  const peds = [];
  const mkLook = () => ({ shirt: SHIRT[(rnd() * SHIRT.length) | 0], pants: PANTS[(rnd() * PANTS.length) | 0], skin: SKIN[(rnd() * SKIN.length) | 0], sleeve: rnd() < 0.65, h: 0.93 + rnd() * 0.14 });
  const place = (ped, cx, cz) => {
    // random road 35..150 m around the car
    for (let t = 0; t < 40; t++) {
      const i = (rnd() * roads.length) | 0, mp = mids[i], d = Math.hypot(mp[0] - cx, mp[1] - cz);
      if (d < 30 || d > 150) continue;
      const r = roads[i]; ped.road = r; ped.seg = (rnd() * (r.p.length - 1)) | 0; ped.t = rnd(); ped.dir = rnd() < 0.5 ? 1 : -1;
      ped.side = rnd() < 0.5 ? -1 : 1; ped.off = r.w / 2 + 0.9 + rnd() * 0.5; ped.speed = 1.1 + rnd() * 0.7; ped.idle = false;
      return true;
    }
    return false;
  };
  for (let i = 0; i < n; i++) {
    const a = crowd.add({ ...mkLook(), x: 0, y: 0, z: 0, yaw: 0, phase: rnd() * 6, vis: false, kind: 'ped' });
    if (a) peds.push(a);
  }
  // shoppers standing in front of shop signs
  const shoppers = [];
  const pois = world.pois || [];
  for (let i = 0; i < 40; i++) { const a = crowd.add({ ...mkLook(), x: 0, y: 0, z: 0, yaw: 0, phase: rnd() * 6, vis: false, kind: 'shop' }); if (a) shoppers.push(a); }
  const idxOf = (a) => crowd.actors.indexOf(a);
  const respawnShopper = (a, cx, cz) => {
    for (let t = 0; t < 40; t++) {
      const p = pois[(rnd() * pois.length) | 0]; if (!p || !p.mount) continue;
      const d = Math.hypot(p.x - cx, p.z - cz); if (d < 15 || d > 130) continue;
      const m = p.mount; a.x = m.x + m.nx * (1.4 + rnd() * 1.6) + (rnd() - 0.5) * 2; a.z = m.z + m.nz * (1.4 + rnd() * 1.6) + (rnd() - 0.5) * 2;
      a.y = Terrain.h(a.x, a.z); a.yaw = Math.atan2(-m.nx, -m.nz) + (rnd() - 0.5) * 0.9; a.vis = true; a.swing = 0; return;
    }
    a.vis = false;
  };

  // ---------- football matches ----------
  const matches = [];
  const pitches = (data.areas || []).filter((a) => a.k === 'pitch').map((a) => ({ a, o: obbOf(a.p) })).filter(({ o }) => o.hx >= 22 && o.hz >= 14 && o.hx <= 75);
  const lineMat = new THREE.MeshBasicMaterial({ color: '#f4f4f0', transparent: true, opacity: 0.85, polygonOffset: true, polygonOffsetFactor: -8, polygonOffsetUnits: -8 });
  const postMat = new THREE.MeshStandardMaterial({ color: '#f2f2f2', roughness: 0.5 });
  const ballMat = new THREE.MeshStandardMaterial({ color: '#fafafa', roughness: 0.5 });
  const MAXM = 3;
  function makeMatch(p) {
    const { cx, cz, ang, hx, hz } = p.o, c = Math.cos(ang), s = Math.sin(ang);
    const W2 = (u, v) => [cx + u * c - v * s, cz + u * s + v * c];
    const gy = Terrain.h(cx, cz) + 0.06;
    const g = new THREE.Group();
    const line = (u0, v0, u1, v1, w = 0.12) => {
      const len = Math.hypot(u1 - u0, v1 - v0), m = new THREE.Mesh(new THREE.PlaneGeometry(len, w), lineMat);
      const [x, z] = W2((u0 + u1) / 2, (v0 + v1) / 2); m.position.set(x, gy, z); m.rotation.x = -Math.PI / 2; m.rotation.z = -(ang + Math.atan2(v1 - v0, u1 - u0)); g.add(m);
    };
    const L = hx - 1, Wd = hz - 1;
    { const turf = new THREE.Mesh(new THREE.PlaneGeometry(hx * 2, hz * 2), new THREE.MeshStandardMaterial({ color: '#3f7a3a', roughness: 0.95, polygonOffset: true, polygonOffsetFactor: -2, polygonOffsetUnits: -2 }));
      const [x, z] = W2(0, 0); turf.position.set(x, gy + 0.0, z); turf.rotation.x = -Math.PI / 2; turf.rotation.z = -ang; turf.receiveShadow = true; g.add(turf); }
    line(-L, -Wd, L, -Wd); line(L, -Wd, L, Wd); line(L, Wd, -L, Wd); line(-L, Wd, -L, -Wd); line(0, -Wd, 0, Wd);
    const ring = new THREE.Mesh(new THREE.RingGeometry(Math.min(7, Wd * 0.4), Math.min(7, Wd * 0.4) + 0.12, 40), lineMat);
    { const [x, z] = W2(0, 0); ring.position.set(x, gy, z); ring.rotation.x = -Math.PI / 2; g.add(ring); }
    const gw = Math.min(3.66, Wd * 0.3);
    for (const e of [-1, 1]) {
      for (const sd of [-1, 1]) { const [x, z] = W2(e * L, sd * gw); const m = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 2.4, 8), postMat); m.position.set(x, gy + 1.2, z); m.castShadow = true; g.add(m); }
      const [x, z] = W2(e * L, 0); const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, gw * 2, 8), postMat); bar.position.set(x, gy + 2.4, z); bar.rotation.x = Math.PI / 2; bar.rotation.y = -ang; bar.rotation.order = 'YXZ'; g.add(bar);
    }
    const ball = new THREE.Mesh(new THREE.SphereGeometry(0.11, 12, 10), ballMat); ball.castShadow = true; g.add(ball);
    const M = { p, g, gy, ball, L, Wd, c, s, W2, players: [], score: [0, 0], holder: null, bu: 0, bv: 0, bvx: 0, bvz: 0, fly: null, t: 0, next: 1, active: false, goalW: gw };
    for (let i = 0; i < 22; i++) {
      const team = i < 11 ? 0 : 1, k = i % 11;
      const form = [[-0.92, 0], [-0.62, -0.5], [-0.65, -0.17], [-0.65, 0.17], [-0.62, 0.5], [-0.35, -0.55], [-0.38, -0.18], [-0.38, 0.18], [-0.35, 0.55], [-0.1, -0.2], [-0.1, 0.2]][k];
      const cl = team ? TEAM_B : TEAM_A;
      const gk = k === 0;
      const a = crowd.add({ shirt: gk ? '#e9a31c' : cl.shirt, pants: gk ? '#222' : cl.pants, skin: SKIN[(rnd() * SKIN.length) | 0], sleeve: true, h: 0.97 + rnd() * 0.08, x: 0, y: 0, z: 0, yaw: 0, phase: rnd() * 6, vis: false, kind: 'fb', swing: 0 });
      if (!a) break;
      M.players.push({ a, team, hu: (team ? -1 : 1) * form[0] * L * -1, hv: form[1] * Wd, u: 0, v: 0, gk, spd: 3.2 + rnd() * 1.6 });
    }
    return M;
  }
  // (re)seed formations after creation
  function seed(M) {
    const F = [[-0.92, 0], [-0.62, -0.5], [-0.65, -0.17], [-0.65, 0.17], [-0.62, 0.5], [-0.35, -0.55], [-0.38, -0.18], [-0.38, 0.18], [-0.35, 0.55], [-0.12, -0.22], [-0.12, 0.22]];
    M.players.forEach((pl, i) => {
      const f = F[i % 11], sgn = pl.team === 0 ? 1 : -1;
      pl.hu = sgn * f[0] * M.L; pl.hv = f[1] * M.Wd * sgn; pl.u = pl.hu; pl.v = pl.hv;
    });
    M.bu = 0; M.bv = 0; M.holder = M.players[9]; M.fly = null; M.t = 0; M.next = 1.2;
  }
  function stepMatch(M, dt) {
    M.t += dt;
    const ball = { u: M.bu, v: M.bv };
    const holderTeam = M.holder ? M.holder.team : (M.fly ? M.fly.team : 0);
    // players: run to home shifted towards ball, nearest chases the ball
    let chaser = [null, null], cd = [1e9, 1e9];
    for (const pl of M.players) { const d = Math.hypot(pl.u - M.bu, pl.v - M.bv); if (!pl.gk && d < cd[pl.team]) { cd[pl.team] = d; chaser[pl.team] = pl; } }
    for (const pl of M.players) {
      const sgn = pl.team === 0 ? 1 : -1, att = holderTeam === pl.team ? 0.28 : -0.05;
      let tu = pl.hu + (M.bu - pl.hu) * 0.35 + sgn * -att * M.L * 0.6, tv = pl.hv + (M.bv - pl.hv) * 0.3;
      if (pl.gk) { tu = pl.hu; tv = Math.max(-M.goalW, Math.min(M.goalW, M.bv * 0.5)); }
      if (chaser[pl.team] === pl) { tu = M.bu; tv = M.bv; }
      if (M.holder === pl) { const gu = (pl.team === 0 ? 1 : -1) * M.L; tu = pl.u + (gu - pl.u) * 0.3; tv = pl.v + (0 - pl.v) * 0.2; }
      const dx = tu - pl.u, dz = tv - pl.v, d = Math.hypot(dx, dz) || 1, sp = Math.min(pl.spd, d * 1.6);
      pl.u += dx / d * sp * dt; pl.v += dz / d * sp * dt;
      pl.u = Math.max(-M.L, Math.min(M.L, pl.u)); pl.v = Math.max(-M.Wd, Math.min(M.Wd, pl.v));
      pl.run = sp; pl.dir = Math.atan2(dx, dz);
    }
    // ball
    if (M.holder) {
      const pl = M.holder, f = pl.team === 0 ? 1 : -1;
      M.bu = pl.u + f * 0.5 * Math.sign(Math.cos(pl.dir) || 1) * 0 + Math.sin(pl.dir) * 0.55; M.bv = pl.v + Math.cos(pl.dir) * 0.55;
      M.next -= dt;
      if (M.next <= 0) {
        const goalU = (pl.team === 0 ? 1 : -1) * M.L, distG = Math.abs(goalU - pl.u);
        let tgt;
        if (distG < M.L * 0.55 && Math.random() < 0.7) tgt = { u: goalU + (pl.team === 0 ? 1 : -1) * 1.5, v: (Math.random() - 0.5) * M.goalW * 1.6, shot: true };
        else { const mates = M.players.filter((q) => q.team === pl.team && q !== pl && !q.gk && ((q.u - pl.u) * (pl.team === 0 ? 1 : -1) > -4)); const q = mates[(Math.random() * mates.length) | 0] || M.players.find((z) => z.team === pl.team && z !== pl); tgt = { u: q.u, v: q.v, to: q }; }
        const d = Math.hypot(tgt.u - M.bu, tgt.v - M.bv) || 1, sp = tgt.shot ? 17 : 11;
        M.fly = { tu: tgt.u, tv: tgt.v, to: tgt.to || null, shot: !!tgt.shot, team: pl.team, vx: (tgt.u - M.bu) / d * sp, vz: (tgt.v - M.bv) / d * sp, life: d / sp };
        M.holder = null; M.next = 1.4 + Math.random() * 1.8;
      }
    } else if (M.fly) {
      const f = M.fly; M.bu += f.vx * dt; M.bv += f.vz * dt; f.life -= dt;
      // interception / reception
      let rec = null, rd = 1.1;
      for (const pl of M.players) { if (pl.gk && !f.shot) continue; const d = Math.hypot(pl.u - M.bu, pl.v - M.bv); if (d < rd && (f.to === pl || (f.life < 0.5 && pl.team === f.team) || (pl.team !== f.team && pl.gk) || (pl.team !== f.team && d < 0.8 && Math.random() < 0.02))) { rec = pl; rd = d; } }
      if (rec) { M.holder = rec; M.fly = null; M.next = 0.9 + Math.random(); }
      else if (Math.abs(M.bu) >= M.L && Math.abs(M.bv) < M.goalW && f.shot) { M.score[f.team]++; M.fly = null; seed(M); }
      else if (f.life < -0.4 || Math.abs(M.bu) > M.L + 3 || Math.abs(M.bv) > M.Wd + 3) { M.fly = null; const o = M.players.find((q) => !q.gk && q.team !== f.team); M.holder = o; M.bu = o.u; M.bv = o.v; M.next = 1; }
    }
  }
  function applyMatch(M) {
    const { W2, gy } = M;
    for (const pl of M.players) {
      const a = pl.a, [x, z] = W2(pl.u, pl.v);
      a.x = x; a.z = z; a.y = gy - 0.06; a.vis = true;
      a.yaw = Math.atan2(-(Math.sin(pl.dir) * M.c - Math.cos(pl.dir) * M.s), -(Math.sin(pl.dir) * M.s + Math.cos(pl.dir) * M.c));
      const sp = pl.run || 0; a.phase += sp * 0.07 * 5; a.swing = Math.sin(a.phase) * Math.min(0.9, sp * 0.3); a.lean = Math.min(0.25, sp * 0.05);
    }
    const [bx, bz] = W2(M.bu, M.bv); M.ball.position.set(bx, gy + 0.11 + (M.fly ? 0.3 * Math.sin(Math.min(1, Math.max(0, M.fly.life)) * 3) : 0), bz);
  }

  // ---------- per-frame ----------
  let tt = 0, lastRes = -1;
  const update = (dt, car) => {
    tt += dt;
    const cx = car.x, cz = car.z;
    for (const a of peds) {
      if (!a.road || a.far) { if (place(a, cx, cz)) { a.far = false; a.vis = true; } else { a.vis = false; continue; } }
      const r = a.road, p0 = r.p[a.seg], p1 = r.p[Math.min(a.seg + 1, r.p.length - 1)];
      const sl = Math.hypot(p1[0] - p0[0], p1[1] - p0[1]) || 1;
      a.t += a.dir * a.speed * dt / sl;
      if (a.t > 1) { if (a.seg < r.p.length - 2) { a.seg++; a.t = 0; } else { a.dir = -1; a.t = 1; } }
      else if (a.t < 0) { if (a.seg > 0) { a.seg--; a.t = 1; } else { a.dir = 1; a.t = 0; } }
      const tx = (p1[0] - p0[0]) / sl, tz = (p1[1] - p0[1]) / sl;
      const px = p0[0] + (p1[0] - p0[0]) * a.t - tz * a.side * a.off, pz = p0[1] + (p1[1] - p0[1]) * a.t + tx * a.side * a.off;
      a.x = px; a.z = pz; a.y = Terrain.h(px, pz);
      a.yaw = Math.atan2(-tx * a.dir, -tz * a.dir);
      a.phase += a.speed * dt * 5.2; a.swing = Math.sin(a.phase) * 0.7; a.lean = 0.04;
      if ((px - cx) ** 2 + (pz - cz) ** 2 > 190 * 190) a.far = true;
    }
    for (const a of shoppers) {
      if (!a.vis || (a.x - cx) ** 2 + (a.z - cz) ** 2 > 170 * 170) { if (tt - (a._t || 0) > 0.5) { a._t = tt; respawnShopper(a, cx, cz); } }
      a.phase += dt * 1.4; a.swing = Math.sin(a.phase) * 0.04; a.armK = 0.4;
    }
    // activate the nearest matches
    if (tt - lastRes > 1.0) {
      lastRes = tt;
      const cand = pitches.map((p) => ({ p, d: Math.hypot(p.o.cx - cx, p.o.cz - cz) })).filter((c) => c.d < 260).sort((a, b) => a.d - b.d).slice(0, MAXM);
      for (const M of matches) { const keep = cand.find((c) => c.p === M.p); if (!keep && M.active) { M.active = false; group.remove(M.g); for (const pl of M.players) pl.a.vis = false; } }
      for (const c of cand) {
        let M = matches.find((m) => m.p === c.p);
        if (!M) { M = makeMatch(c.p); seed(M); matches.push(M); }
        if (!M.active) { M.active = true; group.add(M.g); }
      }
    }
    for (const M of matches) if (M.active) { let rem = Math.min(dt, 0.1); stepMatch(M, rem); applyMatch(M); }
    crowd.update();
  };
  world.matchInfo = (x, z) => {
    for (const M of matches) { if (!M.active) continue; if (Math.hypot(M.p.o.cx - x, M.p.o.cz - z) < M.L + 25) return `⚽ Матч ${M.score[0]}:${M.score[1]}`; }
    return null;
  };
  world.people = { crowd, matches, pitches: pitches.length };
  return { group, update };
}
