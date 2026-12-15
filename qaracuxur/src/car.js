import * as THREE from 'three';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';
import { clamp, damp } from './util.js';
import { Terrain } from './terrain.js';

const W = 1.78;

function extrudeProfile(pts, width, bevel = 0.05) {
  const s = new THREE.Shape(pts.map((p) => new THREE.Vector2(p[0], p[1])));
  const g = new THREE.ExtrudeGeometry(s, { depth: width - bevel * 2, bevelEnabled: true, bevelThickness: bevel, bevelSize: bevel, bevelSegments: 3, curveSegments: 6 });
  g.translate(0, 0, -(width - bevel * 2) / 2);
  g.rotateY(Math.PI / 2); // +x (front) -> -z
  return g;
}

export function carGeometries() {
  const lower = extrudeProfile([
    [-2.2, 0.3], [-2.28, 0.56], [-2.23, 0.92], [-1.55, 1.0], [-0.9, 1.02], [0.95, 1.01], [1.85, 0.9],
    [2.2, 0.72], [2.28, 0.48], [2.18, 0.3],
  ], W, 0.07);
  const cabin = extrudeProfile([[-1.4, 1.0], [-0.98, 1.44], [0.22, 1.46], [0.88, 1.0]], W - 0.22, 0.04);
  const roof = new THREE.BoxGeometry(1.5, 0.05, 1.28).translate(0, 1.485, 0.38);
  const wheels = [];
  const tire = new THREE.CylinderGeometry(0.34, 0.34, 0.22, 20).rotateZ(Math.PI / 2);
  const rim = new THREE.CylinderGeometry(0.22, 0.22, 0.225, 10).rotateZ(Math.PI / 2);
  return { lower, cabin, roof, tire, rim, wheels };
}

export const CAR_COLORS = ['#1a1d22', '#d9d9dc', '#7a1620', '#1e3a66', '#c8c9cc', '#2d4a3a', '#9a7d3c', '#3a3d44', '#b21f2a'];

export class Car {
  constructor() {
    this.group = new THREE.Group();
    this.colorIdx = 0;
    const g = carGeometries();
    this.bodyMat = new THREE.MeshPhysicalMaterial({
      color: CAR_COLORS[0], metalness: 0.65, roughness: 0.28, clearcoat: 1, clearcoatRoughness: 0.04, envMapIntensity: 1.3,
    });
    const glass = new THREE.MeshPhysicalMaterial({ color: '#0b1218', metalness: 0.9, roughness: 0.06, envMapIntensity: 1.6 });
    const dark = new THREE.MeshStandardMaterial({ color: '#0d0e10', roughness: 0.6, metalness: 0.2 });
    const tireMat = new THREE.MeshStandardMaterial({ color: '#121212', roughness: 0.85 });
    const rimMat = new THREE.MeshStandardMaterial({ color: '#b9bec5', metalness: 1, roughness: 0.25 });
    this.headMat = new THREE.MeshStandardMaterial({ color: '#fff', emissive: '#fff6dc', emissiveIntensity: 0 });
    this.tailMat = new THREE.MeshStandardMaterial({ color: '#400', emissive: '#ff1010', emissiveIntensity: 0.25 });

    this.body = new THREE.Group(); this.group.add(this.body);
    const add = (geo, mat, cast = true) => { const m = new THREE.Mesh(geo, mat); m.castShadow = cast; this.body.add(m); return m; };
    add(g.lower, this.bodyMat); add(g.cabin, glass); add(g.roof, this.bodyMat);
    const box = (x, y, z, w, h, d, mat) => { const m = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), mat); m.position.set(x, y, z); this.body.add(m); return m; };
    box(0, 0.58, -2.27, 0.95, 0.2, 0.05, dark);         // grille
    box(0, 0.36, -2.27, 1.5, 0.1, 0.06, dark);          // lower intake
    for (const s of [-1, 1]) {
      box(s * 0.66, 0.78, -2.25, 0.36, 0.13, 0.07, this.headMat);
      box(s * 0.62, 0.86, 2.27, 0.42, 0.12, 0.06, this.tailMat);
      box(s * 0.97, 1.1, -0.85, 0.14, 0.1, 0.16, this.bodyMat); // mirrors
    }
    box(0, 0.5, 2.3, 0.5, 0.12, 0.02, new THREE.MeshStandardMaterial({ color: '#e8e8e0' })); // plate
    box(0, 0.96, 0.05, 0.02, 0.02, 4.0, dark); // shut line

    // wheels
    this.wheels = [];
    const mk = (x, z, front) => {
      const piv = new THREE.Group(); piv.position.set(x, 0.34, z);
      const spin = new THREE.Group(); piv.add(spin);
      const t = new THREE.Mesh(g.tire, tireMat); t.castShadow = true; spin.add(t);
      const r = new THREE.Mesh(g.rim, rimMat); spin.add(r);
      for (let i = 0; i < 5; i++) { // spokes
        const sp = new THREE.Mesh(new THREE.BoxGeometry(0.235, 0.04, 0.4), rimMat);
        sp.rotation.x = (i * Math.PI) / 5; spin.add(sp);
      }
      this.group.add(piv);
      this.wheels.push({ piv, spin, front });
    };
    mk(-0.86, -1.42, true); mk(0.86, -1.42, true); mk(-0.86, 1.38, false); mk(0.86, 1.38, false);

    // headlights
    this.lights = [];
    for (const s of [-1, 1]) {
      const sp = new THREE.SpotLight('#fff1d6', 0, 80, 0.5, 0.65, 1.5);
      sp.position.set(s * 0.65, 0.8, -2.2);
      sp.target.position.set(s * 0.5, 0.1, -22);
      this.group.add(sp, sp.target);
      this.lights.push(sp);
    }
    // faint volumetric cone in the rain
    const cg = new THREE.ConeGeometry(4.2, 26, 24, 1, true).translate(0, -13, 0).rotateX(Math.PI / 2);
    const cmat = new THREE.ShaderMaterial({
      transparent: true, depthWrite: false, blending: THREE.AdditiveBlending, side: THREE.DoubleSide,
      uniforms: { uI: { value: 0 } },
      vertexShader: 'varying float vT; varying vec3 vN; varying vec3 vV; void main(){ vT = clamp(-position.z/26.0,0.,1.); vN = normalMatrix*normal; vec4 mv = modelViewMatrix*vec4(position,1.); vV = -mv.xyz; gl_Position = projectionMatrix*mv; }',
      fragmentShader: 'uniform float uI; varying float vT; varying vec3 vN; varying vec3 vV; void main(){ float f = abs(dot(normalize(vN), normalize(vV))); float a = pow(f,1.6) * (1.0-vT) * (1.0-vT) * smoothstep(0.0,0.06,vT) * uI; gl_FragColor = vec4(vec3(1.0,0.93,0.78)*a, a); }',
    });
    this.cone = new THREE.Mesh(cg, cmat);
    this.cone.position.set(0, 0.8, -2.2);
    this.cone.renderOrder = 10;
    this.group.add(this.cone);

    // state
    this.x = 0; this.z = 0; this.yaw = 0;
    this.vx = 0; this.vz = 0; this.speed = 0; this.latSpeed = 0; this.yawRate = 0;
    this.pitch = 0; this.roll = 0; this.steer = 0; this.wheelAng = 0;
    this.lightsOn = true; this.braking = false;
    this.crash = 0; this.skid = 0; this.rpm = 900; this.gear = 1; this.throttle = 0;
    this.grip = 6.5; this.stuckT = 0; this.needUnstick = false;
  }
  escape(world) {
    for (let r = 0.25; r <= 3; r += 0.25)
      for (let k = 0; k < 16; k++) {
        const a = (k / 16) * Math.PI * 2, x = this.x + Math.cos(a) * r, z = this.z + Math.sin(a) * r;
        if (!this.blocked(x, z, this.yaw, world)) { this.x = x; this.z = z; return; }
      }
    this.needUnstick = true;
  }
  setColor(i) { this.colorIdx = (i + CAR_COLORS.length) % CAR_COLORS.length; this.bodyMat.color.set(CAR_COLORS[this.colorIdx]); }
  place(x, z, yaw) { this.x = x; this.z = z; this.yaw = yaw; this.vx = this.vz = this.speed = this.latSpeed = 0; this.yawRate = 0; this.apply(); }
  get fwd() { return [-Math.sin(this.yaw), -Math.cos(this.yaw)]; }

  blocked(x, z, yaw, world) {
    const c = Math.cos(yaw), s = Math.sin(yaw);
    const P = [[-0.78, -2.15], [0.78, -2.15], [-0.78, 2.15], [0.78, 2.15], [-0.85, 0], [0.85, 0], [0, -2.25], [0, 2.25], [-0.85, -1], [0.85, -1], [-0.85, 1], [0.85, 1]];
    for (const p of P) if (world.solidAt(x + p[0] * c + p[1] * s, z - p[0] * s + p[1] * c)) return true;
    return false;
  }

  update(dt, inp, world, wet) {
    dt = clamp(dt, 0.001, 0.05);
    const [fx, fz] = this.fwd;
    const rx = Math.cos(this.yaw), rz = -Math.sin(this.yaw);
    let vf = this.vx * fx + this.vz * fz;
    let vl = this.vx * rx + this.vz * rz;
    const thr = inp.throttle, brk = inp.brake;
    this.throttle = thr;
    let acc = 0;
    const vmax = 52;
    // gears / engine
    const gears = [0, 9, 17, 26, 36, 52];
    let g = 1; for (let i = 1; i < gears.length - 1; i++) if (vf > gears[i]) g = i + 1;
    this.gear = g;
    const lo = gears[g - 1], hi = gears[g];
    this.rpm = damp(this.rpm, 950 + 5600 * clamp((Math.abs(vf) - lo * 0.7) / (hi - lo * 0.7), 0, 1) + thr * 500, 8, dt);
    if (thr > 0) {
      const torque = (1 - clamp(vf / vmax, 0, 1)) * (g === 1 ? 7.2 : g === 2 ? 5.4 : g === 3 ? 4.2 : g === 4 ? 3.4 : 2.7);
      if (vf >= -0.5) acc += thr * torque; else acc += thr * 9; // brake when reversing and pressing gas
    }
    this.braking = false;
    if (brk > 0) {
      if (vf > 0.6) { acc -= brk * 11; this.braking = true; }
      else acc -= brk * clamp(1 + vf / 9, 0, 1) * 3.4 * (vf > -9 ? 1 : 0); // reverse
    }
    // slope: real hills pull the car back / push it downhill
    { const sl = (Terrain.h(this.x + fx * 1.5, this.z + fz * 1.5) - Terrain.h(this.x - fx * 1.5, this.z - fz * 1.5)) / 3; this.slope = sl; acc -= 9.8 * sl * 0.8; }
    // resistance
    const res = 0.35 + 0.0016 * vf * Math.abs(vf);
    acc -= Math.sign(vf) * Math.min(Math.abs(vf) / dt, res + (thr === 0 && brk === 0 ? 0.9 : 0));
    if (inp.hand) { acc -= Math.sign(vf) * Math.min(Math.abs(vf) / dt, 6); this.braking = true; }
    vf += acc * dt;
    // lateral grip (less on wet / handbrake)
    const gr = inp.hand ? 1.1 : this.grip * (1 - 0.25 * wet) * (1 - clamp(Math.abs(vf) / 70, 0, 0.3));
    const vl0 = vl;
    vl *= Math.exp(-gr * dt);
    this.latSpeed = vl;
    // steering
    const target = inp.steer;
    const rate = Math.abs(target) > 0.01 ? 4.2 : 6.5;
    this.steer = damp(this.steer, target, rate, dt);
    const maxAng = 0.62 / (1 + Math.abs(vf) * 0.065) + 0.05;
    const ang = this.steer * maxAng;
    const wb = 2.8;
    let yr = -(vf / wb) * Math.tan(ang); // steer>0 = right = clockwise from above = negative yaw
    if (inp.hand) yr *= 1.35;
    yr = clamp(yr, -2.4, 2.4);
    this.yawRate = damp(this.yawRate, yr, 12, dt);
    this.skid = clamp((Math.abs(vl0) - 2.2) / 5, 0, 1) * clamp(Math.abs(vf) / 6, 0, 1);

    const yawN = this.yaw + this.yawRate * dt;
    this.vx = fx * vf + rx * vl; this.vz = fz * vf + rz * vl;
    let nx = this.x + this.vx * dt, nz = this.z + this.vz * dt;
    let hit = 0;
    if (this.blocked(this.x, this.z, this.yaw, world)) this.escape(world);
    if (!this.blocked(nx, nz, yawN, world)) { this.x = nx; this.z = nz; this.yaw = yawN; }
    else if (!this.blocked(nx, nz, this.yaw, world)) { this.x = nx; this.z = nz; this.yawRate *= 0.5; }
    else {
      const sp = Math.hypot(this.vx, this.vz);
      if (!this.blocked(nx, this.z, this.yaw, world)) { this.x = nx; this.vz *= 0.5; hit = sp * 0.3; }
      else if (!this.blocked(this.x, nz, this.yaw, world)) { this.z = nz; this.vx *= 0.5; hit = sp * 0.3; }
      else if (!this.blocked(this.x, this.z, yawN, world) && sp < 2.5) { this.yaw = yawN; }
      else { hit = sp; vf *= -0.2; }
      vf *= 0.6; this.yawRate *= 0.5;
      this.vx = fx * vf; this.vz = fz * vf;
    }
    // stuck detector: gas pressed but not moving
    if ((thr > 0 || brk > 0) && Math.abs(vf) < 0.4) this.stuckT += dt; else this.stuckT = Math.max(0, this.stuckT - dt * 2);
    if (this.stuckT > 1.6) { this.needUnstick = true; this.stuckT = 0; }
    this.crash = hit > 2.5 ? Math.min(hit / 12, 1) : 0;
    this.speed = vf;
    // body motion
    this.pitch = damp(this.pitch, clamp(-acc * 0.0065, -0.06, 0.06), 6, dt);
    this.roll = damp(this.roll, clamp(-(this.yawRate * vf) * 0.0024, -0.07, 0.07), 6, dt);
    this.wheelAng += (vf / 0.34) * dt;
    this.apply();
    const on = this.lightsOn ? 1 : 0;
    this.headMat.emissiveIntensity = on * 2.2;
    this.tailMat.emissiveIntensity = (this.braking ? 3.2 : on ? 0.9 : 0.15) + (vf < -0.5 ? 0 : 0);
  }
  apply() {
    const fx = -Math.sin(this.yaw), fz = -Math.cos(this.yaw), rx = Math.cos(this.yaw), rz = -Math.sin(this.yaw);
    const hF = Terrain.h(this.x + fx * 1.4, this.z + fz * 1.4), hB = Terrain.h(this.x - fx * 1.4, this.z - fz * 1.4);
    const hR = Terrain.h(this.x + rx * 0.85, this.z + rz * 0.85), hL = Terrain.h(this.x - rx * 0.85, this.z - rz * 0.85);
    this.gy = (hF + hB + hR + hL) / 4;
    this.gPitch = damp(this.gPitch || 0, Math.atan2(hF - hB, 2.8), 12, 0.016);
    this.gRoll = damp(this.gRoll || 0, -Math.atan2(hR - hL, 1.7), 12, 0.016);
    this.group.position.set(this.x, this.gy, this.z);
    this.group.rotation.set(0, this.yaw, 0, 'YXZ');
    this.group.rotateX(this.gPitch); this.group.rotateZ(this.gRoll);
    this.body.rotation.set(this.pitch, 0, this.roll);
    for (const w of this.wheels) {
      w.spin.rotation.x = this.wheelAng;
      w.piv.rotation.y = w.front ? -this.steer * (0.5 / (1 + Math.abs(this.speed) * 0.065) + 0.05) : 0;
    }
  }
  setLights(on, night) {
    this.lightsOn = on;
    for (const l of this.lights) l.intensity = on ? (night ? 420 : 300) : 0;
    this.cone.material.uniforms.uI.value = on ? (night ? 0.05 : 0.025) : 0;
    this.headMat.emissiveIntensity = on ? 2.2 : 0;
  }
}
