import * as THREE from 'three';

export const PRESETS = [
  {
    id: 'dusk', name: 'Дождливый вечер',
    top: '#222c3f', horizon: '#8d7a78', ground: '#2a2527', cloud: 0.95, cloudCol: '#5c5560',
    sunDir: [-0.5, 0.12, -0.6], sunCol: '#c9937f', sun: 0.5, hemiSky: '#5b6a88', hemiGround: '#2a2622', hemi: 0.75,
    fog: '#4f4d58', fogD: 0.0058, exposure: 0.8, lamps: 0.85, windows: 0.9, bloom: 0.45, rain: 1, wet: 1, puddle: 0.78, env: 0.9,
  },
  {
    id: 'night', name: 'Ночь, ливень',
    top: '#04060c', horizon: '#1d2433', ground: '#0a0b0e', cloud: 0.9, cloudCol: '#141a26',
    sunDir: [0.4, 0.6, 0.3], sunCol: '#8aa6ff', sun: 0.28, hemiSky: '#2a3a63', hemiGround: '#0d0e12', hemi: 0.4,
    fog: '#0e131b', fogD: 0.0085, exposure: 1.15, lamps: 1.0, windows: 1.0, bloom: 0.6, rain: 1, wet: 1, puddle: 0.82, env: 0.55,
  },
  {
    id: 'overcast', name: 'Пасмурный день, дождь',
    top: '#76859a', horizon: '#c5c8cc', ground: '#4b4a48', cloud: 0.9, cloudCol: '#9aa2ad',
    sunDir: [0.3, 0.7, -0.4], sunCol: '#e8eef8', sun: 1.1, hemiSky: '#a9b6c8', hemiGround: '#5b564d', hemi: 1.15,
    fog: '#b2b6bc', fogD: 0.0042, exposure: 1.0, lamps: 0.0, windows: 0.0, bloom: 0.35, rain: 1, wet: 1, puddle: 0.78, env: 1.0,
  },
  {
    id: 'sunny', name: 'Солнечно, лужи после дождя',
    top: '#3c74c4', horizon: '#d2e2f0', ground: '#6a675c', cloud: 0.3, cloudCol: '#ffffff',
    sunDir: [0.55, 0.5, -0.6], sunCol: '#fff1da', sun: 3.4, hemiSky: '#9ec3f2', hemiGround: '#7a6f58', hemi: 1.1,
    fog: '#c3d6e8', fogD: 0.0016, exposure: 0.95, lamps: 0.0, windows: 0.0, bloom: 0.3, rain: 0, wet: 0.7, puddle: 0.5, env: 1.0,
  },
];

const VERT = /* glsl */ `
varying vec3 vDir;
void main(){
  vDir = position;
  vec4 p = modelViewMatrix * vec4(position, 1.0);
  gl_Position = projectionMatrix * p;
  gl_Position.z = gl_Position.w; // far plane
}`;

const FRAG = /* glsl */ `
varying vec3 vDir;
uniform vec3 uTop, uHorizon, uGround, uSunDir, uSunCol, uCloudCol;
uniform float uCloud, uTime, uSun;
float h21(vec2 p){ p = fract(p*vec2(123.34, 456.21)); p += dot(p, p+45.32); return fract(p.x*p.y); }
float vn(vec2 p){ vec2 i=floor(p), f=fract(p); f=f*f*(3.-2.*f);
  return mix(mix(h21(i),h21(i+vec2(1,0)),f.x), mix(h21(i+vec2(0,1)),h21(i+vec2(1,1)),f.x), f.y); }
float fbm(vec2 p){ float a=.5, s=0.; for(int i=0;i<5;i++){ s+=a*vn(p); p=p*2.03+17.1; a*=.5; } return s; }
void main(){
  vec3 d = normalize(vDir);
  float h = d.y;
  vec3 col = mix(uHorizon, uTop, pow(clamp(h, 0.0, 1.0), 0.45));
  if (h < 0.0) col = mix(uHorizon, uGround, clamp(-h*6.0, 0.0, 1.0));
  if (h > -0.02) {
    vec2 p = d.xz / (abs(h) + 0.18) * 1.1 + vec2(uTime*0.012, uTime*0.004);
    float c = fbm(p);
    float cov = smoothstep(0.62 - uCloud*0.34, 0.9 - uCloud*0.2, c);
    float fade = smoothstep(-0.02, 0.18, h);
    vec3 cc = mix(uCloudCol, uCloudCol*1.4, fbm(p*2.7+3.0));
    col = mix(col, cc, cov * fade * min(1.0, uCloud*1.15));
  }
  float s = max(dot(d, normalize(uSunDir)), 0.0);
  float vis = 1.0 - uCloud*0.82;
  col += uSunCol * (pow(s, 900.0)*30.0*vis + pow(s, 24.0)*0.35*uSun*0.4 + pow(s, 5.0)*0.12*uSun*0.4);
  gl_FragColor = vec4(col, 1.0);
}`;

export class Sky {
  constructor() {
    this.uniforms = {
      uTop: { value: new THREE.Color() }, uHorizon: { value: new THREE.Color() }, uGround: { value: new THREE.Color() },
      uSunDir: { value: new THREE.Vector3() }, uSunCol: { value: new THREE.Color() }, uCloudCol: { value: new THREE.Color() },
      uCloud: { value: 0.5 }, uTime: { value: 0 }, uSun: { value: 1 },
    };
    const mat = new THREE.ShaderMaterial({
      uniforms: this.uniforms, vertexShader: VERT, fragmentShader: FRAG,
      side: THREE.BackSide, depthWrite: false, depthTest: false, fog: false,
    });
    this.mesh = new THREE.Mesh(new THREE.SphereGeometry(900, 48, 24), mat);
    this.mesh.frustumCulled = false;
    this.mesh.renderOrder = -100;
  }
  apply(p) {
    const u = this.uniforms;
    u.uTop.value.set(p.top); u.uHorizon.value.set(p.horizon); u.uGround.value.set(p.ground);
    u.uSunDir.value.set(...p.sunDir).normalize(); u.uSunCol.value.set(p.sunCol); u.uCloudCol.value.set(p.cloudCol);
    u.uCloud.value = p.cloud; u.uSun.value = p.sun;
  }
  update(t, camPos) {
    this.uniforms.uTime.value = t;
    this.mesh.position.copy(camPos);
  }
}

/** GPU-animated rain streaks around the camera */
export class Rain {
  constructor(count = 7000) {
    const g = new THREE.BufferGeometry();
    const pos = new Float32Array(count * 2 * 3);
    const end = new Float32Array(count * 2);
    const seed = new Float32Array(count * 2);
    for (let i = 0; i < count; i++) {
      const x = Math.random() * 70, y = Math.random() * 40, z = Math.random() * 70, s = 0.7 + Math.random() * 0.6;
      for (let k = 0; k < 2; k++) {
        pos.set([x, y, z], (i * 2 + k) * 3);
        end[i * 2 + k] = k; seed[i * 2 + k] = s;
      }
    }
    g.setAttribute('position', new THREE.BufferAttribute(pos, 3));
    g.setAttribute('aEnd', new THREE.BufferAttribute(end, 1));
    g.setAttribute('aSpd', new THREE.BufferAttribute(seed, 1));
    this.uniforms = { uTime: { value: 0 }, uCam: { value: new THREE.Vector3() }, uAlpha: { value: 0.35 }, uCol: { value: new THREE.Color('#c9d6ea') }, uWind: { value: new THREE.Vector2(0.9, 0.3) } };
    const m = new THREE.ShaderMaterial({
      uniforms: this.uniforms, transparent: true, depthWrite: false, fog: false,
      vertexShader: /* glsl */ `
        attribute float aEnd; attribute float aSpd;
        uniform float uTime; uniform vec3 uCam; uniform vec2 uWind;
        varying float vA;
        void main(){
          vec3 b = position;
          float fall = 26.0 * aSpd;
          vec3 p = b;
          p.y = mod(b.y - uTime*fall, 40.0);
          p.xz += uWind * (p.y) * 0.08 * -1.0;
          p.xz = mod(p.xz - uCam.xz + 35.0, 70.0) - 35.0 + uCam.xz;
          p.y += uCam.y - 14.0;
          vec3 dir = normalize(vec3(uWind.x*0.25, -1.0, uWind.y*0.25));
          p += -dir * aEnd * 0.9 * aSpd;
          vA = (1.0 - aEnd) * 0.9 + 0.1;
          vec4 mv = viewMatrix * vec4(p, 1.0);
          gl_Position = projectionMatrix * mv;
          vA *= smoothstep(48.0, 6.0, -mv.z);
        }`,
      fragmentShader: /* glsl */ `
        uniform float uAlpha; uniform vec3 uCol; varying float vA;
        void main(){ gl_FragColor = vec4(uCol, uAlpha * vA); }`,
    });
    this.mesh = new THREE.LineSegments(g, m);
    this.mesh.frustumCulled = false;
    this.mesh.renderOrder = 50;
  }
  update(t, camPos, on) {
    this.mesh.visible = on;
    this.uniforms.uTime.value = t;
    this.uniforms.uCam.value.copy(camPos);
  }
}
