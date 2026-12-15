import * as THREE from 'three';
import { Reflector } from 'three/addons/objects/Reflector.js';
import { mulberry32 } from './util.js';

export const SIZE = 2750;           // metres covered by ground texture (all of Qaracuxur)
export const CX = -320, CZ = 825;   // centre of the playable area

const NOISE = /* glsl */ `
float h21(vec2 p){ p = fract(p*vec2(123.34, 456.21)); p += dot(p, p+45.32); return fract(p.x*p.y); }
vec2 h22(vec2 p){ return vec2(h21(p), h21(p+19.19)); }
float vn(vec2 p){ vec2 i=floor(p), f=fract(p); f=f*f*(3.-2.*f);
  return mix(mix(h21(i),h21(i+vec2(1,0)),f.x), mix(h21(i+vec2(0,1)),h21(i+vec2(1,1)),f.x), f.y); }
float fbm(vec2 p){ float a=.5, s=0.; for(int i=0;i<4;i++){ s+=a*vn(p); p=p*2.03+17.1; a*=.5; } return s; }
uniform sampler2D uMask; uniform vec3 uArea; uniform float uTime, uWet, uPuddle, uRain;
float roadMask(vec2 p){ return texture2D(uMask, (p-uArea.xy)/uArea.z + 0.5).r; }
float puddleMask(vec2 p){
  float n = fbm(p*0.05)*0.62 + fbm(p*0.23+7.3)*0.38;
  float road = roadMask(p);
  float thr = mix(0.70, 0.46, uPuddle);
  float m = smoothstep(thr, thr+0.035, n);
  return m * (0.12 + 0.88*road) * step(0.001, uWet);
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

export function makeGroundCanvases(data) {
  const S = 4096, M = 2048;
  const px = (x) => ((x - CX) / SIZE + 0.5) * S;
  const pz = (z) => ((z - CZ) / SIZE + 0.5) * S;
  const k = S / SIZE;
  const c = document.createElement('canvas'); c.width = c.height = S;
  const g = c.getContext('2d');
  const m = document.createElement('canvas'); m.width = m.height = M;
  const gm = m.getContext('2d');
  const rnd = mulberry32(7);
  g.fillStyle = '#85795f'; g.fillRect(0, 0, S, S);
  gm.fillStyle = '#000'; gm.fillRect(0, 0, M, M);

  const AREA = {
    residential: '#8c8068', cemetery: '#756e5a', forest: '#4d5638', wood: '#4d5638', industrial: '#6c6b66',
    water: '#27394a', allotments: '#73724c', grass: '#6b7644', park: '#667243', parking: '#4a4b4e', school: '#8a8672',
    commercial: '#7b776c', retail: '#7b776c', farmland: '#7a7a4c', meadow: '#767a4a', scrub: '#6a6a45', sand: '#a89874',
    bare_rock: '#7c776b', playground: '#7d6f5a', pitch: '#5d7a4a',
  };
  const poly = (ctx, p, scale, fn) => {
    ctx.beginPath();
    p.forEach((q, i) => (i ? ctx.lineTo(fn(q[0]), fn2(q[1], fn)) : ctx.moveTo(fn(q[0]), fn2(q[1], fn))));
    ctx.closePath();
  };
  function fn2(z, fn) { return fn.z ? fn.z(z) : z; }
  const fx = (x) => px(x);
  fx.z = pz;
  for (const a of data.areas) {
    g.fillStyle = AREA[a.k] || '#80765e';
    poly(g, a.p, 1, fx); g.fill();
  }
  // soil noise
  for (let i = 0; i < 26000; i++) {
    const v = 90 + rnd() * 90;
    g.fillStyle = `rgba(${v},${v - 6},${v - 28},${0.05 + rnd() * 0.07})`;
    const r = 3 + rnd() * 16;
    g.beginPath(); g.arc(rnd() * S, rnd() * S, r, 0, 7); g.fill();
  }
  // roads
  const order = ['track', 'footway', 'path', 'service', 'living_street', 'unclassified', 'residential', 'tertiary', 'secondary'];
  const ASPH = {
    track: '#8d7e64', footway: '#8a867d', path: '#8a867d', service: '#4b4c4f', living_street: '#43454a',
    unclassified: '#46484c', residential: '#3d3f43', tertiary: '#36383c', secondary: '#323437',
  };
  const roads = data.roads.slice().sort((a, b) => order.indexOf(a.t) - order.indexOf(b.t));
  const stroke = (ctx, r, width, col, f, fz) => {
    ctx.strokeStyle = col; ctx.lineWidth = width; ctx.lineJoin = 'round'; ctx.lineCap = 'round';
    ctx.beginPath();
    r.p.forEach((q, i) => (i ? ctx.lineTo(f(q[0]), fz(q[1])) : ctx.moveTo(f(q[0]), fz(q[1]))));
    ctx.stroke();
  };
  const fm = (x) => ((x - CX) / SIZE + 0.5) * M;
  const fmz = (z) => ((z - CZ) / SIZE + 0.5) * M;
  // underlay: kerbs / worn edges
  for (const r of roads) {
    if (r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    const big = r.t === 'tertiary' || r.t === 'secondary' || r.t === 'residential' || r.t === 'unclassified';
    stroke(g, r, (r.w + (big ? 3.4 : 1.4)) * k, big ? '#8f8c86' : '#6f6a5e', px, pz);
  }
  for (const r of roads) {
    const dirt = r.t === 'track';
    stroke(g, r, r.w * k, ASPH[r.t], px, pz);
    if (!dirt && r.t !== 'footway' && r.t !== 'path') stroke(gm, r, (r.w + 0.4) * (M / SIZE), '#fff', fm, fmz);
  }
  // asphalt wear: patches, cracks & tyre tracks darkening
  for (let i = 0; i < 9000; i++) {
    const r = roads[Math.floor(rnd() * roads.length)];
    if (!r || r.t === 'track' || r.t === 'footway' || r.t === 'path') continue;
    const j = Math.floor(rnd() * (r.p.length - 1));
    const t = rnd();
    const x = r.p[j][0] + (r.p[j + 1][0] - r.p[j][0]) * t + (rnd() - 0.5) * r.w * 0.8;
    const z = r.p[j][1] + (r.p[j + 1][1] - r.p[j][1]) * t + (rnd() - 0.5) * r.w * 0.8;
    const v = 30 + rnd() * 40;
    g.fillStyle = `rgba(${v},${v},${v + 4},${0.12 + rnd() * 0.18})`;
    g.save(); g.translate(px(x), pz(z)); g.rotate(rnd() * 6.28);
    g.fillRect(-rnd() * 14, -rnd() * 5, 6 + rnd() * 30, 2 + rnd() * 10);
    g.restore();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace; tex.anisotropy = 16;
  tex.wrapS = tex.wrapT = THREE.ClampToEdgeWrapping;
  const mask = new THREE.CanvasTexture(m);
  mask.wrapS = mask.wrapT = THREE.ClampToEdgeWrapping;
  return { tex, mask };
}

export class Ground {
  constructor(data, renderer, quality) {
    const { tex, mask } = makeGroundCanvases(data);
    this.shared = {
      uMask: { value: mask }, uArea: { value: new THREE.Vector3(CX, CZ, SIZE) },
      uTime: { value: 0 }, uWet: { value: 1 }, uPuddle: { value: 0.6 }, uRain: { value: 1 },
    };
    const sh = this.shared;
    const mat = new THREE.MeshStandardMaterial({ map: tex, roughness: 0.92, metalness: 0.0, envMapIntensity: 1.0 });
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
          // asphalt aggregate speckle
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
          wetR = mix(wetR, 0.5 + 0.4*sp, 0.0);
          roughnessFactor = mix(wetR, 0.015, pud);
        `)
        .replace('#include <normal_fragment_maps>', /* glsl */ `
          #include <normal_fragment_maps>
          {
            float e = 0.06;
            vec2 q = vWPos.xz*7.0;
            float n0 = vn(q), nx = vn(q+vec2(e*7.0,0.)), nz = vn(q+vec2(0.,e*7.0));
            vec2 bump = vec2(n0-nx, n0-nz) * 0.9 * (1.0 - pud) * mix(0.35, 1.0, rm);
            vec3 rp = ripples(vWPos.xz);
            bump += rp.xy * 0.22 * (pud + wet*0.25*rm);
            vec3 wn = normalize(vec3(bump.x, 1.0, bump.y));
            normal = normalize((viewMatrix * vec4(wn, 0.0)).xyz);
          }
        `);
    };
    this.material = mat;
    const g = new THREE.PlaneGeometry(SIZE, SIZE);
    g.rotateX(-Math.PI / 2);
    this.mesh = new THREE.Mesh(g, mat);
    this.mesh.position.set(CX, 0, CZ);
    this.mesh.receiveShadow = true;
    // endless dry plain around the map
    const far = new THREE.Mesh(new THREE.PlaneGeometry(12000, 12000).rotateX(-Math.PI / 2),
      new THREE.MeshStandardMaterial({ color: '#756c56', roughness: 1 }));
    far.position.set(CX, -0.08, CZ);
    this.far = far;

    // planar reflection overlay for puddles / wet asphalt
    this.reflector = null;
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
        uMask: sh.uMask, uArea: sh.uArea, uTime: sh.uTime, uWet: sh.uWet, uPuddle: sh.uPuddle, uRain: sh.uRain,
      },
      vertexShader: /* glsl */ `
        uniform mat4 textureMatrix; varying vec4 vUv; varying vec3 vW;
        void main(){ vUv = textureMatrix * vec4(position,1.0); vW = (modelMatrix*vec4(position,1.0)).xyz;
          gl_Position = projectionMatrix * modelViewMatrix * vec4(position,1.0); }`,
      fragmentShader: /* glsl */ `
        uniform sampler2D tDiffuse; varying vec4 vUv; varying vec3 vW;
        ${NOISE}
        void main(){
          float pud = puddleMask(vW.xz);
          float rm = roadMask(vW.xz);
          vec3 rp = ripples(vW.xz);
          vec3 V = normalize(cameraPosition - vW);
          float fr = pow(1.0 - clamp(V.y, 0.0, 1.0), 3.0);
          vec4 uv = vUv;
          uv.xy += (rp.xy * 0.012 + (vec2(vn(vW.xz*3.0), vn(vW.xz*3.0+9.0))-0.5)*0.004) * uv.w;
          vec3 refl = texture2DProj(tDiffuse, uv).rgb;
          float a = pud * (0.7 + 0.3*fr) + uWet * rm * (0.06 + 0.22*fr) * (1.0-pud);
          gl_FragColor = vec4(refl, clamp(a, 0.0, 0.97));
        }`,
    };
    const dpr = Math.min(window.devicePixelRatio, 2);
    const sc = quality.reflectScale;
    const r = new Reflector(new THREE.PlaneGeometry(1200, 1200), {
      shader, textureWidth: Math.floor(innerWidth * dpr * sc), textureHeight: Math.floor(innerHeight * dpr * sc), multisample: 0,
      clipBias: 0.003,
    });
    r.rotation.x = -Math.PI / 2;
    r.position.set(CX, 0.02, CZ);
    r.material.transparent = true;
    r.material.depthWrite = false;
    r.renderOrder = 2;
    this.reflector = r;
    this.mesh.parent?.add(r);
    this.reflectorBase = r;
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
  update(t, camPos) {
    this.shared.uTime.value = t;
    if (this.reflector) this.reflector.position.set(camPos.x, 0.02, camPos.z);
  }
}
