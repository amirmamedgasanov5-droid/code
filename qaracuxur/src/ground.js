import * as THREE from 'three';
import { Reflector } from 'three/addons/objects/Reflector.js';
import { mulberry32 } from './util.js';
import { Terrain } from './terrain.js';

export const SIZE = 5200;           // metres covered (Qaracuxur + Ahmadli + Razin)
export const CX = -1575, CZ = -100; // centre of the playable area

const NOISE = /* glsl */ `
float h21(vec2 p){ p = fract(p*vec2(123.34, 456.21)); p += dot(p, p+45.32); return fract(p.x*p.y); }
vec2 h22(vec2 p){ return vec2(h21(p), h21(p+19.19)); }
float vn(vec2 p){ vec2 i=floor(p), f=fract(p); f=f*f*(3.-2.*f);
  return mix(mix(h21(i),h21(i+vec2(1,0)),f.x), mix(h21(i+vec2(0,1)),h21(i+vec2(1,1)),f.x), f.y); }
float fbm(vec2 p){ float a=.5, s=0.; for(int i=0;i<4;i++){ s+=a*vn(p); p=p*2.03+17.1; a*=.5; } return s; }
uniform sampler2D uMask; uniform sampler2D uHeight; uniform vec3 uArea; uniform vec4 uHArea; uniform float uTime, uWet, uPuddle, uRain;
float groundH(vec2 p){ return texture2D(uHeight, (p-uHArea.xy)/uHArea.z*uHArea.w + 0.5/(uHArea.z/10.0+1.0)).r; }
float flatness(vec2 p){ float h0 = groundH(p); float s = abs(groundH(p+vec2(6.0,0.0))-h0) + abs(groundH(p+vec2(0.0,6.0))-h0); return smoothstep(2.2, 0.5, s); }
float roadMask(vec2 p){ return texture2D(uMask, (p-uArea.xy)/uArea.z + 0.5).r; }
float puddleMask(vec2 p){
  float n = fbm(p*0.05)*0.62 + fbm(p*0.23+7.3)*0.38;
  float road = roadMask(p);
  float thr = mix(0.70, 0.46, uPuddle);
  float m = smoothstep(thr, thr+0.035, n);
  return m * (0.12 + 0.88*road) * step(0.001, uWet) * flatness(p);
}
// rain ripples: gradient (xy) and amplitude
vec3 ripples(vec2 p){
  vec2 q = p*1.7;
  vec2 id = floor(q), f = fract(q);
  vec3 acc = vec3(0.0);
  for(int j=-1;j<=1;j++) for(int i=-1;i<=1;i++){
    vec2 c = id + vec2(float(i),float(j));
    vec2 r = h22(c);
    float ph = fract(uTime*(0.55+0.5*r.x) + r.y*7.0);
    vec2 ctr = vec2(float(i),float(j)) + 0.2 + 0.6*h22(c+3.7);
    vec2 d = f - ctr;
    float dist = length(d);
    float rad = ph*0.6;
    float w = exp(-pow((dist-rad)*22.0, 2.0)) * (1.0-ph) * (1.0-ph);
    float s = sin((dist-rad)*60.0);
    acc.xy += normalize(d+1e-4) * w * s * 0.9;
    acc.z += w;
  }
  return acc * uRain;
}
`;


const AREA_COL = {
  residential: '#8c8068', cemetery: '#756e5a', forest: '#4d5638', wood: '#4d5638', industrial: '#6c6b66',
  water: '#27394a', allotments: '#73724c', grass: '#6b7644', park: '#667243', parking: '#4a4b4e', school: '#8a8672',
  commercial: '#7b776c', retail: '#7b776c', farmland: '#7a7a4c', meadow: '#767a4a', scrub: '#6a6a45', sand: '#a89874',
  bare_rock: '#7c776b', playground: '#7d6f5a', pitch: '#5d7a4a',
};
const ORDER = ['track', 'footway', 'path', 'service', 'living_street', 'unclassified', 'residential', 'tertiary', 'secondary'];
const ASPH = {
  track: '#8d7e64', footway: '#8a867d', path: '#8a867d', service: '#4b4c4f', living_street: '#43454a',
  unclassified: '#46484c', residential: '#3d3f43', tertiary: '#36383c', secondary: '#323437',
};

/** paint one ground tile (x0,z0,size metres) onto a canvas S px wide */
function drawTile(data, x0, z0, size, S, seed) {
  const c = document.createElement('canvas'); c.width = c.height = S;
  const g = c.getContext('2d');
  const k = S / size, M = 0; // px per metre
  const px = (x) => (x - x0) * k, pz = (z) => (z - z0) * k;
  const rnd = mulberry32(seed);
  g.fillStyle = '#85795f'; g.fillRect(0, 0, S, S);
  const inT = (pts, m) => pts.some((q) => q[0] > x0 - m && q[0] < x0 + size + m && q[1] > z0 - m && q[1] < z0 + size + m);
  for (const a of data.areas) {
    if (!inT(a.p, 200)) continue;
    g.fillStyle = AREA_COL[a.k] || '#80765e';
    g.beginPath(); a.p.forEach((q, i) => (i ? g.lineTo(px(q[0]), pz(q[1])) : g.moveTo(px(q[0]), pz(q[1])))); g.closePath(); g.fill();
  }
  const blots = Math.floor(9000 * (S / 2048) ** 2);
  for (let i = 0; i < blots; i++) {
    const v = 90 + rnd() * 90;
    g.fillStyle = `rgba(${v},${v - 6},${v - 28},${0.05 + rnd() * 0.07})`;
    g.beginPath(); g.arc(rnd() * S, rnd() * S, (3 + rnd() * 14) * (S / 2048), 0, 7); g.fill();
  }
  const roads = data.roads.filter((r) => inT(r.p, 30)).sort((a, b) => ORDER.indexOf(a.t) - ORDER.indexOf(b.t));
  const stroke = (r, width, col) => {
    g.strokeStyle = col; g.lineWidth = width; g.lineJoin = 'round'; g.lineCap = 'round';
    g.beginPath(); r.p.forEach((q, i) => (i ? g.lineTo(px(q[0]), pz(q[1])) : g.moveTo(px(q[0]), pz(q[1])))); g.stroke();
  };
  for (const r of roads) {
    if (r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    const big = r.t === 'tertiary' || r.t === 'secondary' || r.t === 'residential' || r.t === 'unclassified';
    stroke(r, (r.w + (big ? 3.4 : 1.4)) * k, big ? '#8f8c86' : '#6f6a5e');
  }
  for (const r of roads) stroke(r, r.w * k, ASPH[r.t]);
  // crisp kerb edge lines on paved roads
  for (const r of roads) {
    if (r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    stroke(r, r.w * k + 2, 'rgba(20,20,22,0.35)'); stroke(r, r.w * k - 1.5, ASPH[r.t]);
  }
  // wear
  const wear = Math.floor(2500 * (S / 2048) ** 2);
  for (let i = 0; i < wear && roads.length; i++) {
    const r = roads[Math.floor(rnd() * roads.length)];
    if (r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    const j = Math.floor(rnd() * (r.p.length - 1)), t = rnd();
    const x = r.p[j][0] + (r.p[j + 1][0] - r.p[j][0]) * t + (rnd() - 0.5) * r.w * 0.8;
    const z = r.p[j][1] + (r.p[j + 1][1] - r.p[j][1]) * t + (rnd() - 0.5) * r.w * 0.8;
    if (x < x0 || x > x0 + size || z < z0 || z > z0 + size) continue;
    const v = 30 + rnd() * 40;
    g.fillStyle = `rgba(${v},${v},${v + 4},${0.12 + rnd() * 0.18})`;
    g.save(); g.translate(px(x), pz(z)); g.rotate(rnd() * 6.28);
    g.fillRect(-rnd() * 14 * k, -rnd() * 5 * k, (6 + rnd() * 30) * k, (2 + rnd() * 10) * k);
    g.restore();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace; tex.anisotropy = 16;
  tex.wrapS = tex.wrapT = THREE.ClampToEdgeWrapping;
  return tex;
}

function makeMask(data) {
  const M = 3072, m = document.createElement('canvas'); m.width = m.height = M;
  const gm = m.getContext('2d');
  gm.fillStyle = '#000'; gm.fillRect(0, 0, M, M);
  const f = (x) => ((x - CX) / SIZE + 0.5) * M, fz = (z) => ((z - CZ) / SIZE + 0.5) * M;
  gm.lineCap = gm.lineJoin = 'round'; gm.strokeStyle = '#fff';
  for (const r of data.roads) {
    if (r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    gm.lineWidth = (r.w + 0.4) * (M / SIZE);
    gm.beginPath(); r.p.forEach((q, i) => (i ? gm.lineTo(f(q[0]), fz(q[1])) : gm.moveTo(f(q[0]), fz(q[1])))); gm.stroke();
  }
  const mask = new THREE.CanvasTexture(m);
  mask.wrapS = mask.wrapT = THREE.ClampToEdgeWrapping;
  return mask;
}

function heightTexture() {
  const n = Terrain.n, a = new Uint16Array(n * n);
  for (let i = 0; i < a.length; i++) a[i] = THREE.DataUtils.toHalfFloat(Terrain.data[i]);
  const t = new THREE.DataTexture(a, n, n, THREE.RedFormat, THREE.HalfFloatType);
  t.minFilter = t.magFilter = THREE.LinearFilter; t.wrapS = t.wrapT = THREE.ClampToEdgeWrapping; t.needsUpdate = true;
  return t;
}

const TILES = 6;

export class Ground {
  constructor(data, renderer, quality) {
    const mask = makeMask(data);
    const hTex = heightTexture();
    const nH = Terrain.n;
    this.shared = {
      uMask: { value: mask }, uArea: { value: new THREE.Vector3(CX, CZ, SIZE) },
      uHeight: { value: hTex }, uHArea: { value: new THREE.Vector4(Terrain.x0, Terrain.z0, SIZE, (nH - 1) / nH) },
      uTime: { value: 0 }, uWet: { value: 1 }, uPuddle: { value: 0.6 }, uRain: { value: 1 },
    };
    const sh = this.shared;
    const patch = (mat) => {
      mat.onBeforeCompile = (s) => {
        Object.assign(s.uniforms, sh);
        s.vertexShader = s.vertexShader
          .replace('#include <common>', '#include <common>\nvarying vec3 vWPos;')
          .replace('#include <begin_vertex>', '#include <begin_vertex>\nvWPos = (modelMatrix * vec4(transformed,1.0)).xyz;');
        s.fragmentShader = s.fragmentShader
          .replace('#include <common>', '#include <common>\nvarying vec3 vWPos;\n' + NOISE)
          .replace('#include <map_fragment>', /* glsl */ `
            #include <map_fragment>
            float rm = roadMask(vWPos.xz);
            float dn = fbm(vWPos.xz*0.9)*0.5 + fbm(vWPos.xz*4.0)*0.35 + vn(vWPos.xz*22.0)*0.25;
            diffuseColor.rgb *= mix(0.8, 1.2, dn);
            float sp = h21(floor(vWPos.xz*46.0));
            diffuseColor.rgb *= mix(1.0, 0.92 + 0.16*sp, rm*(1.0-uWet*0.6));
            float pud = puddleMask(vWPos.xz);
            float wet = uWet * mix(0.35, 1.0, rm);
            diffuseColor.rgb *= mix(1.0, 0.52, wet);
            diffuseColor.rgb = mix(diffuseColor.rgb, diffuseColor.rgb*0.38, pud);
          `)
          .replace('#include <roughnessmap_fragment>', /* glsl */ `
            #include <roughnessmap_fragment>
            float wetR = mix(0.95, 0.30, wet);
            roughnessFactor = mix(wetR, 0.015, pud);
          `)
          .replace('#include <normal_fragment_maps>', /* glsl */ `
            #include <normal_fragment_maps>
            {
              vec3 Nw = normalize((vec4(normal, 0.0) * viewMatrix).xyz);
              float e = 0.06;
              vec2 q = vWPos.xz*7.0;
              float n0 = vn(q), nx = vn(q+vec2(e*7.0,0.)), nz = vn(q+vec2(0.,e*7.0));
              vec2 bump = vec2(n0-nx, n0-nz) * 0.9 * (1.0 - pud) * mix(0.35, 1.0, rm);
              vec3 rp = ripples(vWPos.xz);
              bump += rp.xy * 0.22 * (pud + wet*0.25*rm);
              vec3 wn = normalize(Nw + vec3(bump.x, 0.0, bump.y));
              normal = normalize((viewMatrix * vec4(wn, 0.0)).xyz);
            }
          `);
      };
    };
    // terrain tiles (displaced by real elevation); road textures are painted lazily near the car
    this.group = new THREE.Group();
    this.data = data; this.S = quality.name === 'high' ? 2048 : 1024; this.ts = SIZE / TILES; this.tiles = [];
    const ts = this.ts, segs = Math.round(ts / 10);
    const ph = new THREE.DataTexture(new Uint8Array([122, 112, 88, 255]), 1, 1); ph.colorSpace = THREE.SRGBColorSpace; ph.needsUpdate = true;
    this.placeholder = ph;
    for (let tj = 0; tj < TILES; tj++) for (let ti = 0; ti < TILES; ti++) {
      const x0 = Terrain.x0 + ti * ts, z0 = Terrain.z0 + tj * ts;
      const mat = new THREE.MeshStandardMaterial({ map: ph, roughness: 0.92, metalness: 0, envMapIntensity: 1 });
      patch(mat);
      const g = new THREE.PlaneGeometry(ts, ts, segs, segs);
      g.rotateX(-Math.PI / 2);
      const pos = g.attributes.position;
      for (let i = 0; i < pos.count; i++) pos.setY(i, Terrain.h(x0 + ts / 2 + pos.getX(i), z0 + ts / 2 + pos.getZ(i)));
      g.computeVertexNormals();
      const m = new THREE.Mesh(g, mat);
      m.position.set(x0 + ts / 2, 0, z0 + ts / 2);
      m.receiveShadow = true;
      this.group.add(m);
      this.tiles.push({ m, x0, z0, ti, tj, tex: null });
    }
    this.mesh = this.group;
    const far = new THREE.Mesh(new THREE.PlaneGeometry(14000, 14000).rotateX(-Math.PI / 2),
      new THREE.MeshStandardMaterial({ color: '#6f6853', roughness: 1 }));
    far.position.set(CX, Terrain.min - 3, CZ);
    this.far = far;
    this.reflector = null;
    this.planeY = 0;
    this.initReflector(renderer, quality);
  }
  initReflector(renderer, quality) {
    if (this.reflector) { this.reflector.parent?.remove(this.reflector); this.reflector.getRenderTarget().dispose(); this.reflector = null; }
    if (!quality.reflect) return;
    const sh = this.shared;
    const shader = {
      name: 'PuddleReflector',
      uniforms: {
        color: { value: null }, tDiffuse: { value: null }, textureMatrix: { value: null },
        uMask: sh.uMask, uArea: sh.uArea, uHeight: sh.uHeight, uHArea: sh.uHArea, uTime: sh.uTime, uWet: sh.uWet, uPuddle: sh.uPuddle, uRain: sh.uRain,
      },
      vertexShader: /* glsl */ `
        uniform mat4 textureMatrix; varying vec4 vUv; varying vec3 vW;
        void main(){ vUv = textureMatrix * vec4(position,1.0); vW = (modelMatrix*vec4(position,1.0)).xyz;
          gl_Position = projectionMatrix * modelViewMatrix * vec4(position,1.0); }`,
      fragmentShader: /* glsl */ `
        uniform sampler2D tDiffuse; varying vec4 vUv; varying vec3 vW;
        ${NOISE}
        void main(){
          float dy = abs(vW.y - groundH(vW.xz));
          float band = smoothstep(0.45, 0.1, dy);
          if (band <= 0.001) discard;
          float pud = puddleMask(vW.xz);
          float rm = roadMask(vW.xz);
          vec3 rp = ripples(vW.xz);
          vec3 V = normalize(cameraPosition - vW);
          float fr = pow(1.0 - clamp(V.y, 0.0, 1.0), 3.0);
          vec4 uv = vUv;
          uv.xy += (rp.xy * 0.012 + (vec2(vn(vW.xz*3.0), vn(vW.xz*3.0+9.0))-0.5)*0.004) * uv.w;
          vec3 refl = texture2DProj(tDiffuse, uv).rgb;
          float a = pud * (0.7 + 0.3*fr) + uWet * rm * (0.06 + 0.22*fr) * (1.0-pud) * smoothstep(2.2,0.5,0.0);
          gl_FragColor = vec4(refl, clamp(a * band, 0.0, 0.97));
        }`,
    };
    const dpr = Math.min(window.devicePixelRatio, 2);
    const sc = quality.reflectScale;
    const r = new Reflector(new THREE.PlaneGeometry(900, 900), {
      shader, textureWidth: Math.floor(innerWidth * dpr * sc), textureHeight: Math.floor(innerHeight * dpr * sc), multisample: 0, clipBias: 0.003,
    });
    r.rotation.x = -Math.PI / 2;
    r.material.transparent = true;
    r.material.depthWrite = false;
    r.renderOrder = 2;
    this.reflector = r;
    this.group.parent?.add(r);
  }
  resize(quality) {
    const r = this.reflector;
    if (!r) return;
    const dpr = Math.min(window.devicePixelRatio, 2);
    r.getRenderTarget().setSize(Math.floor(innerWidth * dpr * quality.reflectScale), Math.floor(innerHeight * dpr * quality.reflectScale));
  }
  setWeather(p) {
    this.shared.uWet.value = p.wet;
    this.shared.uPuddle.value = p.puddle;
    this.shared.uRain.value = p.rain ? 1 : 0;
  }
  ensureTiles(x, z, sync) {
    let budget = sync ? 99 : 1;
    for (const t of this.tiles) {
      const d = Math.hypot(t.x0 + this.ts / 2 - x, t.z0 + this.ts / 2 - z);
      if (d < this.ts * 0.5 + 900 && !t.tex && budget > 0) {
        t.tex = drawTile(this.data, t.x0, t.z0, this.ts, this.S, 7 + t.ti * 13 + t.tj * 5);
        t.m.material.map = t.tex; budget--;
      } else if (d > this.ts * 0.5 + 2400 && t.tex) { t.tex.dispose(); t.tex = null; t.m.material.map = this.placeholder; }
    }
  }
  update(t, camPos, carX, carZ) {
    this.shared.uTime.value = t;
    this.tileT = (this.tileT || 0) - 0.016; if (this.tileT <= 0) { this.tileT = 0.4; this.ensureTiles(carX, carZ, false); }
    if (this.reflector) this.reflector.position.set(carX, Terrain.h(carX, carZ) + 0.02, carZ);
  }
}
