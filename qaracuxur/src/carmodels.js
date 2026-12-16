// Procedural models of cars actually common on Baku streets (sizes from public spec sheets).
import * as THREE from 'three';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';

function extrude(pts, width, bevel = 0.04) {
  const s = new THREE.Shape(pts.map((p) => new THREE.Vector2(p[0], p[1])));
  const g = new THREE.ExtrudeGeometry(s, { depth: width - bevel * 2, bevelEnabled: true, bevelThickness: bevel, bevelSize: bevel, bevelSegments: 2, curveSegments: 4 });
  g.translate(0, 0, -(width - bevel * 2) / 2); g.rotateY(Math.PI / 2); // +x (front) -> -z
  return g;
}
// L length, W width, hb belt/hood height, hc roof height, cabin x-range [rear base, rear top, front top, front base], wr wheel radius, wb wheelbase, ground clearance
export const MODELS = [
  { id: 'vaz2107', name: 'VAZ-2107', w: 22, L: 4.14, W: 1.62, hb: 0.98, hc: 1.43, cab: [-1.2, -1.0, 0.45, 0.95], wr: 0.3, wb: 2.42, hood: 0.15 },
  { id: 'accent', name: 'Hyundai Accent', w: 22, L: 4.3, W: 1.7, hb: 0.95, hc: 1.46, cab: [-1.35, -0.85, 0.5, 1.05], wr: 0.31, wb: 2.5, hood: 0.2 },
  { id: 'astra', name: 'Opel Astra H', w: 14, L: 4.5, W: 1.76, hb: 0.98, hc: 1.5, cab: [-2.0, -1.8, 0.55, 1.1], wr: 0.32, wb: 2.6, hood: 0.18 },
  { id: 'e211', name: 'Mercedes E', w: 14, L: 4.85, W: 1.82, hb: 1.0, hc: 1.45, cab: [-1.5, -0.95, 0.5, 1.2], wr: 0.33, wb: 2.85, hood: 0.15 },
  { id: 'sorento', name: 'Kia Sorento', w: 14, L: 4.6, W: 1.9, hb: 1.1, hc: 1.72, cab: [-2.2, -2.05, 0.7, 1.3], wr: 0.38, wb: 2.7, hood: 0.1 },
  { id: 'x5', name: 'BMW X5', w: 14, L: 4.85, W: 1.93, hb: 1.12, hc: 1.77, cab: [-2.3, -2.1, 0.75, 1.35], wr: 0.39, wb: 2.93, hood: 0.12 },
];
export function pickModel(r) {
  const tot = MODELS.reduce((s, m) => s + m.w, 0); let x = r * tot;
  for (let i = 0; i < MODELS.length; i++) { x -= MODELS[i].w; if (x <= 0) return i; }
  return 0;
}
const cache = new Map();
export function modelGeometry(m) {
  if (cache.has(m.id)) return cache.get(m.id);
  const a = -m.L / 2, b = m.L / 2, gc = 0.18 + m.wr * 0.25, hb = m.hb;
  const body = extrude([[a, gc + 0.12], [a - 0.02, gc + 0.4], [a + 0.05, hb], [b - 1.15, hb + 0.02], [b - 0.45, hb - m.hood], [b, hb - 0.32], [b - 0.02, gc + 0.3], [b - 0.1, gc + 0.12]], m.W, 0.05);
  const cab = extrude([[m.cab[0], hb - 0.03], [m.cab[1], m.hc], [m.cab[2], m.hc], [m.cab[3], hb - 0.03]], m.W - 0.16, 0.03);
  const roof = new THREE.BoxGeometry(m.W - 0.3, 0.05, m.cab[2] - m.cab[1] + 0.05).translate(0, m.hc + 0.02, -(m.cab[1] + m.cab[2]) / 2);
  const tire = new THREE.CylinderGeometry(m.wr, m.wr, 0.24, 16).rotateZ(Math.PI / 2);
  const ws = [[-(m.W / 2 - 0.1), -m.wb * 0.55 + 0.1], [m.W / 2 - 0.1, -m.wb * 0.55 + 0.1], [-(m.W / 2 - 0.1), m.wb * 0.45 + 0.1], [m.W / 2 - 0.1, m.wb * 0.45 + 0.1]];
  const wheels = mergeGeometries(ws.map(([x, z]) => tire.clone().translate(x, m.wr, z)));
  const lights = mergeGeometries([
    new THREE.BoxGeometry(m.W * 0.3, 0.12, 0.05).translate(-m.W * 0.3, hb - 0.2, -b + 0.02), new THREE.BoxGeometry(m.W * 0.3, 0.12, 0.05).translate(m.W * 0.3, hb - 0.2, -b + 0.02),
  ]);
  const tails = mergeGeometries([
    new THREE.BoxGeometry(m.W * 0.25, 0.1, 0.05).translate(-m.W * 0.33, hb - 0.12, -a - 0.02), new THREE.BoxGeometry(m.W * 0.25, 0.1, 0.05).translate(m.W * 0.33, hb - 0.12, -a - 0.02),
  ]);
  const out = { body: mergeGeometries([body.toNonIndexed(), roof.toNonIndexed()]), glass: cab, wheels, lights, tails };
  cache.set(m.id, out); return out;
}
