// Turn-by-turn navigator: road graph from the map data, A* routing, 3D route ribbon, minimap route, spoken-style prompts, auto re-route.
import * as THREE from 'three';
import { Terrain } from './terrain.js';

const DRIVE = { motorway: 1.6, trunk: 1.5, primary: 1.3, secondary: 1.15, tertiary: 1.05, unclassified: 1, residential: 1, living_street: 0.8, service: 0.3 };
const key = (x, z) => Math.round(x * 5) + ',' + Math.round(z * 5);

class Heap {
  constructor() { this.a = []; }
  push(k, v) { const a = this.a; a.push([k, v]); let i = a.length - 1; while (i) { const p = (i - 1) >> 1; if (a[p][0] <= a[i][0]) break; [a[p], a[i]] = [a[i], a[p]]; i = p; } }
  pop() { const a = this.a, t = a[0], l = a.pop(); if (a.length) { a[0] = l; let i = 0; for (;;) { let m = i; const L = 2 * i + 1, R = L + 1; if (L < a.length && a[L][0] < a[m][0]) m = L; if (R < a.length && a[R][0] < a[m][0]) m = R; if (m === i) break; [a[m], a[i]] = [a[i], a[m]]; i = m; } } return t; }
  get size() { return this.a.length; }
}

export class Nav {
  constructor(world, scene) {
    this.world = world; this.scene = scene;
    this.nodes = []; this.adj = []; this.map = new Map(); this.segs = [];
    this.build(world.roadList);
    this.route = null; this.dest = null; this.offT = 0; this.group = new THREE.Group(); scene.add(this.group);
    this.ribMat = new THREE.MeshBasicMaterial({ color: '#17e0ff', transparent: true, opacity: 0.8, depthWrite: false, polygonOffset: true, polygonOffsetFactor: -6, polygonOffsetUnits: -6, side: THREE.DoubleSide });
    this.beacon = new THREE.Mesh(new THREE.CylinderGeometry(1.2, 1.2, 80, 12, 1, true), new THREE.MeshBasicMaterial({ color: '#ffb020', transparent: true, opacity: 0.35, depthWrite: false, blending: THREE.AdditiveBlending, side: THREE.DoubleSide }));
    this.beacon.visible = false; this.group.add(this.beacon);
    this.hud = { box: document.getElementById('nav'), arrow: document.getElementById('navArrow'), dist: document.getElementById('navDist'), street: document.getElementById('navStreet'), total: document.getElementById('navTotal') };
    this.msg = ''; this.hudT = 0;
  }
  node(x, z) {
    const k = key(x, z); let i = this.map.get(k);
    if (i === undefined) { i = this.nodes.length; this.nodes.push([x, z]); this.adj.push([]); this.map.set(k, i); }
    return i;
  }
  build(roads) {
    for (const r of roads) {
      const sp = DRIVE[r.t]; if (!sp) continue;
      for (let i = 0; i < r.p.length - 1; i++) {
        const a = this.node(r.p[i][0], r.p[i][1]), b = this.node(r.p[i + 1][0], r.p[i + 1][1]);
        if (a === b) continue;
        const len = Math.hypot(r.p[i + 1][0] - r.p[i][0], r.p[i + 1][1] - r.p[i][1]);
        this.adj[a].push({ to: b, len, w: len / sp, n: r.n || '' }); this.adj[b].push({ to: a, len, w: len / sp, n: r.n || '' });
        this.segs.push([a, b, r.n || '']);
      }
    }
    // largest connected component only (so that routes never lead into isolated service loops)
    const comp = new Int32Array(this.nodes.length).fill(-1); let best = -1, bs = 0, c = 0;
    for (let s = 0; s < this.nodes.length; s++) {
      if (comp[s] >= 0) continue; const st = [s]; comp[s] = c; let n = 0;
      while (st.length) { const u = st.pop(); n++; for (const e of this.adj[u]) if (comp[e.to] < 0) { comp[e.to] = c; st.push(e.to); } }
      if (n > bs) { bs = n; best = c; } c++;
    }
    this.comp = comp; this.mainComp = best;
    this.segs = this.segs.filter(([a]) => comp[a] === best);
  }
  /** nearest point on the drivable graph: {a,b,t,x,z,d} */
  snap(x, z) {
    let best = null, bd = 1e18; const N = this.nodes;
    for (const [a, b] of this.segs) {
      const A = N[a], B = N[b], dx = B[0] - A[0], dz = B[1] - A[1], l2 = dx * dx + dz * dz || 1;
      const t = Math.max(0, Math.min(1, ((x - A[0]) * dx + (z - A[1]) * dz) / l2));
      const px = A[0] + dx * t, pz = A[1] + dz * t, d = (px - x) ** 2 + (pz - z) ** 2;
      if (d < bd) { bd = d; best = { a, b, t, x: px, z: pz }; }
    }
    if (best) best.d = Math.sqrt(bd);
    return best;
  }
  astar(S, G) {
    const N = this.nodes, add = (p) => { // temp node splitting an edge
      const id = N.length; N.push([p.x, p.z]); this.adj.push([]);
      const A = N[p.a], B = N[p.b], la = Math.hypot(p.x - A[0], p.z - A[1]), lb = Math.hypot(p.x - B[0], p.z - B[1]);
      const ea = this.adj[p.a].find((e) => e.to === p.b), nm = ea ? ea.n : '', sp = ea ? ea.w / (ea.len || 1) : 1;
      this.adj[id].push({ to: p.a, len: la, w: la * sp, n: nm }, { to: p.b, len: lb, w: lb * sp, n: nm });
      const ia = this.adj[p.a].length, ib = this.adj[p.b].length;
      this.adj[p.a].push({ to: id, len: la, w: la * sp, n: nm }); this.adj[p.b].push({ to: id, len: lb, w: lb * sp, n: nm });
      return { id, ia, ib };
    };
    const s = add(S), g = add(G);
    const h = (i) => Math.hypot(N[i][0] - N[g.id][0], N[i][1] - N[g.id][1]) / 1.6;
    const dist = new Map([[s.id, 0]]), prev = new Map(), pe = new Map(), H = new Heap(), done = new Set();
    H.push(h(s.id), s.id); let ok = false;
    while (H.size) {
      const [, u] = H.pop(); if (done.has(u)) continue; done.add(u);
      if (u === g.id) { ok = true; break; }
      const du = dist.get(u);
      for (const e of this.adj[u]) {
        const nd = du + e.w; if (nd < (dist.get(e.to) ?? 1e18)) { dist.set(e.to, nd); prev.set(e.to, u); pe.set(e.to, e); H.push(nd + h(e.to), e.to); }
      }
    }
    let path = null;
    if (ok) { path = []; for (let u = g.id; u !== undefined; u = prev.get(u)) path.push({ x: N[u][0], z: N[u][1], n: pe.get(u)?.n || '' }); path.reverse(); if (path.length > 1) path[0].n = path[1].n; }
    // remove temp nodes + their back references
    for (let k = 0; k < 2; k++) { const id = N.length - 1; for (const e of this.adj[id]) { const L = this.adj[e.to]; for (let q = L.length - 1; q >= 0; q--) if (L[q].to === id) { L.splice(q, 1); break; } } N.pop(); this.adj.pop(); }
    return path;
  }
  /** start navigation to (x,z) */
  go(name, x, z, via) {
    const car = this.car || this.world.spawn;
    const S = this.snap(this.car ? this.car.x : car.x, this.car ? this.car.z : car.z), G = this.snap(x, z);
    if (!S || !G) return false;
    let path = this.astar(S, G);
    if (via) { // route through a waypoint (e.g. the roundabout)
      const V = this.snap(via[0], via[1]), p1 = this.astar(S, V), p2 = this.astar(V, G);
      if (p1 && p2) path = p1.concat(p2.slice(1));
    }
    if (!path) return false;
    this.dest = { name, x, z, via: via || null }; this.setPath(path); return true;
  }
  cancel() { this.dest = null; this.route = null; this.clearMesh(); this.beacon.visible = false; if (this.hud.box) this.hud.box.style.display = 'none'; }
  setPath(path) {
    // resample to 4 m
    const P = [], nm = []; let cum = [0];
    for (let i = 0; i < path.length - 1; i++) {
      const a = path[i], b = path[i + 1], l = Math.hypot(b.x - a.x, b.z - a.z), n = Math.max(1, Math.round(l / 4));
      for (let k = 0; k < n; k++) { P.push([a.x + (b.x - a.x) * k / n, a.z + (b.z - a.z) * k / n]); nm.push(b.n || a.n); }
    }
    const last = path[path.length - 1]; P.push([last.x, last.z]); nm.push(nm[nm.length - 1] || '');
    cum = [0]; for (let i = 1; i < P.length; i++) cum.push(cum[i - 1] + Math.hypot(P[i][0] - P[i - 1][0], P[i][1] - P[i - 1][1]));
    // manoeuvres: heading change over +-16 m window
    const win = 4, man = [];
    const brg = (a, b) => Math.atan2(b[0] - a[0], -(b[1] - a[1]));
    for (let i = win; i < P.length - win; i++) {
      let d = brg(P[i], P[i + win]) - brg(P[i - win], P[i]); while (d > Math.PI) d -= 2 * Math.PI; while (d < -Math.PI) d += 2 * Math.PI;
      if (Math.abs(d) > 0.5) { const lm = man[man.length - 1]; if (lm && i - lm.i < 8) { if (Math.abs(d) > Math.abs(lm.d)) { lm.i = i; lm.d = d; } } else man.push({ i, d }); }
    }
    this.route = { P, nm, cum, man, len: cum[cum.length - 1], idx: 0 };
    this.buildMesh(); this.offT = 0;
    const L = P[P.length - 1]; this.beacon.position.set(L[0], Terrain.h(L[0], L[1]) + 40, L[1]); this.beacon.visible = true;
    if (this.hud.box) this.hud.box.style.display = 'flex';
  }
  clearMesh() { if (this.rib) { this.group.remove(this.rib); this.rib.geometry.dispose(); this.rib = null; } }
  buildMesh() {
    this.clearMesh(); const { P } = this.route, pos = [], idx = [], W = 1.1;
    for (let i = 0; i < P.length; i++) {
      const a = P[Math.max(0, i - 1)], b = P[Math.min(P.length - 1, i + 1)], dx = b[0] - a[0], dz = b[1] - a[1], l = Math.hypot(dx, dz) || 1, nx = -dz / l, nz = dx / l;
      for (const s of [-1, 1]) { const x = P[i][0] + nx * W * s, z = P[i][1] + nz * W * s; pos.push(x, Terrain.h(x, z) + 0.28, z); }
      if (i) { const k = (i - 1) * 2; idx.push(k, k + 1, k + 2, k + 1, k + 3, k + 2); }
    }
    const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3)); g.setIndex(idx);
    this.rib = new THREE.Mesh(g, this.ribMat); this.rib.renderOrder = 5; this.rib.frustumCulled = false; this.group.add(this.rib);
  }
  update(dt, car) {
    this.car = car; const R = this.route; if (!R) return;
    // progress: nearest sample ahead of the last index
    let bi = R.idx, bd = 1e18;
    for (let i = Math.max(0, R.idx - 3); i < Math.min(R.P.length, R.idx + 60); i++) { const d = (R.P[i][0] - car.x) ** 2 + (R.P[i][1] - car.z) ** 2; if (d < bd) { bd = d; bi = i; } }
    R.idx = bi; const off = Math.sqrt(bd);
    if (off > 32) { this.offT += dt; if (this.offT > 2.2 && this.dest) { const d = this.dest; this.go(d.name, d.x, d.z, d.via && this.far(d.via, car) ? d.via : null); this.hud.street.textContent = 'Маршрут перестроен'; } } else this.offT = 0;
    const left = R.len - R.cum[bi];
    if (left < 18) { this.hud.arrow.textContent = '🏁'; this.hud.dist.textContent = 'Вы прибыли'; this.hud.street.textContent = this.dest ? this.dest.name : ''; this.hud.total.textContent = ''; if (left < 10 && this.dest) this.arrived = (this.arrived || 0) + dt; if (this.arrived > 4) { this.arrived = 0; this.cancel(); } return; }
    this.hudT -= dt; if (this.hudT > 0) return; this.hudT = 0.2;
    const m = R.man.find((q) => q.i > bi + 2);
    let txt = '⬆', dm = m ? R.cum[m.i] - R.cum[bi] : left, st = R.nm[Math.min(R.nm.length - 1, m ? m.i + 4 : bi + 4)] || '';
    if (m && dm < 400) { const a = Math.abs(m.d); txt = m.d > 0 ? (a > 2.3 ? '↱' : a > 1.0 ? '➡' : '↗') : (a > 2.3 ? '↰' : a > 1.0 ? '⬅' : '↖'); }
    this.hud.arrow.textContent = txt;
    const fm = (v) => v >= 1000 ? (v / 1000).toFixed(1) + ' км' : Math.round(v / 10) * 10 + ' м';
    this.hud.dist.textContent = m && dm < 400 ? (m.d > 0 ? 'Направо через ' : 'Налево через ') + fm(dm) : 'Прямо ' + fm(dm);
    this.hud.street.textContent = st ? '→ ' + st : '';
    const eta = Math.round(left / 11 / 60); this.hud.total.textContent = `${this.dest ? this.dest.name + ' · ' : ''}${fm(left)} · ~${Math.max(1, eta)} мин`;
  }
  far(p, car) { return Math.hypot(p[0] - car.x, p[1] - car.z) > 60; }
  /** draw the route on the minimap; ctx is already in map space (x - CX + SIZE/2) */
  drawMini(g, CX, CZ, SIZE) {
    const R = this.route; if (!R) return;
    g.strokeStyle = '#17e0ff'; g.lineWidth = 5; g.lineJoin = 'round'; g.beginPath();
    for (let i = Math.max(0, R.idx - 2); i < R.P.length; i++) { const x = R.P[i][0] - CX + SIZE / 2, z = R.P[i][1] - CZ + SIZE / 2; if (i === Math.max(0, R.idx - 2)) g.moveTo(x, z); else g.lineTo(x, z); }
    g.stroke();
    const L = R.P[R.P.length - 1]; g.fillStyle = '#ffb020'; g.beginPath(); g.arc(L[0] - CX + SIZE / 2, L[1] - CZ + SIZE / 2, 8, 0, 7); g.fill();
  }
}
