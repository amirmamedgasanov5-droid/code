import * as THREE from 'three';
import { mulberry32 } from './util.js';

function mkCanvas(w, h) {
  const c = document.createElement('canvas');
  c.width = w; c.height = h;
  return c;
}
function toTex(c, srgb = true, repeat = true, aniso = 8) {
  const t = new THREE.CanvasTexture(c);
  if (srgb) t.colorSpace = THREE.SRGBColorSpace;
  if (repeat) { t.wrapS = t.wrapT = THREE.RepeatWrapping; }
  t.anisotropy = aniso;
  t.generateMipmaps = true;
  t.minFilter = THREE.LinearMipmapLinearFilter;
  return t;
}

/**
 * Facade tile: 4 bays x 3 floors (12 m x 9.3 m). Returns {map, emissive}
 * variant 0 apartment block, 1 private house, 2 industrial / commercial
 */
export function facadeTexture(variant, seed, aniso) {
  const W = 512, H = 384, BX = 128, FY = 128;
  const rnd = mulberry32(seed * 977 + variant * 31);
  const c = mkCanvas(W, H), g = c.getContext('2d');
  const e = mkCanvas(W, H), ge = e.getContext('2d');
  g.fillStyle = '#d9d4c8'; g.fillRect(0, 0, W, H);
  ge.fillStyle = '#000'; ge.fillRect(0, 0, W, H);
  // plaster grain
  for (let i = 0; i < 9000; i++) {
    const v = 190 + rnd() * 50;
    g.fillStyle = `rgba(${v},${v - 4},${v - 12},${0.06 + rnd() * 0.1})`;
    g.fillRect(rnd() * W, rnd() * H, 1 + rnd() * 3, 1 + rnd() * 3);
  }
  // horizontal course lines / panel seams
  g.strokeStyle = 'rgba(80,76,70,0.18)'; g.lineWidth = 1;
  if (variant === 0) {
    for (let y = 0; y < H; y += FY) { g.beginPath(); g.moveTo(0, y + 0.5); g.lineTo(W, y + 0.5); g.stroke(); }
    for (let x = 0; x < W; x += BX) { g.beginPath(); g.moveTo(x + 0.5, 0); g.lineTo(x + 0.5, H); g.stroke(); }
  } else {
    // stone blocks (Absheron limestone)
    for (let y = 0; y < H; y += 16) {
      g.beginPath(); g.moveTo(0, y + 0.5); g.lineTo(W, y + 0.5); g.stroke();
      const off = (y / 16) % 2 ? 0 : 32;
      for (let x = off; x < W; x += 64) { g.beginPath(); g.moveTo(x + 0.5, y); g.lineTo(x + 0.5, y + 16); g.stroke(); }
    }
  }
  const win = (x, y, w, h, lit) => {
    // frame
    g.fillStyle = '#efeee9'; g.fillRect(x - 4, y - 4, w + 8, h + 8);
    const gr = g.createLinearGradient(x, y, x + w, y + h);
    gr.addColorStop(0, '#2c3a4a'); gr.addColorStop(0.5, '#1b2430'); gr.addColorStop(1, '#2a3340');
    g.fillStyle = gr; g.fillRect(x, y, w, h);
    g.fillStyle = '#efeee9'; g.fillRect(x + w / 2 - 1.5, y, 3, h); // mullion
    g.fillRect(x, y + h * 0.35, w, 3);
    g.fillStyle = 'rgba(70,66,60,0.55)'; g.fillRect(x - 6, y + h + 4, w + 12, 4); // sill
    // rain streaks under sill
    g.fillStyle = 'rgba(60,55,50,0.10)';
    g.fillRect(x - 2, y + h + 8, w + 4, 24 + rnd() * 20);
    if (lit) {
      const warm = ['#ffcf88', '#ffd9a0', '#ffe9c4', '#ffb866', '#cfe6ff'][Math.floor(rnd() * 5)];
      ge.fillStyle = warm;
      const curtain = rnd() < 0.4;
      ge.fillRect(x, y, w, h);
      if (curtain) { ge.fillStyle = 'rgba(0,0,0,0.5)'; ge.fillRect(x, y, w * (0.2 + rnd() * 0.4), h); }
      ge.fillStyle = '#000'; ge.fillRect(x + w / 2 - 1.5, y, 3, h); ge.fillRect(x, y + h * 0.35, w, 3);
    }
  };
  for (let f = 0; f < 3; f++) {
    const fy = H - (f + 1) * FY; // floor 0 at bottom
    for (let b = 0; b < 4; b++) {
      const bx = b * BX;
      const lit = rnd() < 0.42;
      if (variant === 0) {
        win(bx + 36, fy + 30, 56, 66, lit);
        if (f > 0 && (b % 2 === 0)) { // balcony slab + rail
          g.fillStyle = '#9d988d'; g.fillRect(bx + 20, fy + 108, 88, 10);
          g.fillStyle = 'rgba(40,40,40,0.7)';
          for (let k = 0; k < 11; k++) g.fillRect(bx + 22 + k * 8, fy + 96, 2, 12);
          g.fillRect(bx + 20, fy + 94, 88, 3);
        }
        if (rnd() < 0.08) { g.fillStyle = '#d8d8d4'; g.fillRect(bx + 94, fy + 74, 22, 18); g.fillStyle = '#999'; g.fillRect(bx + 98, fy + 78, 14, 10); }
      } else if (variant === 1) {
        if (f === 0 && b === 1) {
          g.fillStyle = ['#3b5a3a', '#5a3a2a', '#2a3f5a', '#555'][Math.floor(rnd() * 4)];
          g.fillRect(bx + 30, fy + 28, 64, 100);
          g.fillStyle = 'rgba(0,0,0,0.25)'; for (let k = 0; k < 6; k++) g.fillRect(bx + 30, fy + 28 + k * 16, 64, 2);
          g.fillStyle = '#c9a13b'; g.fillRect(bx + 84, fy + 80, 5, 8);
          if (rnd() < 0.5) { ge.fillStyle = '#ffd9a0'; ge.fillRect(bx + 52, fy + 14, 20, 8); }
        } else win(bx + 34, fy + 34, 60, 58, lit && rnd() < 0.8);
      } else {
        // ribbon glazing
        if (f === 0) { g.fillStyle = '#6b6f73'; g.fillRect(bx + 8, fy + 40, 112, 70); g.fillStyle = 'rgba(255,255,255,0.1)'; g.fillRect(bx + 8, fy + 40, 112, 6); }
        else win(bx + 14, fy + 36, 100, 48, lit);
      }
    }
  }
  // vertical weathering streaks
  for (let i = 0; i < 60; i++) {
    g.fillStyle = `rgba(50,46,40,${0.02 + rnd() * 0.05})`;
    g.fillRect(rnd() * W, rnd() * H * 0.5, 2 + rnd() * 6, 40 + rnd() * 200);
  }
  return { map: toTex(c, true, true, aniso), emissive: toTex(e, true, true, aniso) };
}

export function stoneTexture(seed, aniso) {
  const rnd = mulberry32(seed);
  const c = mkCanvas(256, 256), g = c.getContext('2d');
  g.fillStyle = '#cfc6b4'; g.fillRect(0, 0, 256, 256);
  for (let y = 0; y < 256; y += 32) {
    const off = (y / 32) % 2 ? 0 : 32;
    for (let x = -64 + off; x < 256; x += 64) {
      const v = 185 + rnd() * 40;
      g.fillStyle = `rgb(${v},${v - 8},${v - 24})`;
      g.fillRect(x + 2, y + 2, 60, 28);
    }
  }
  for (let i = 0; i < 3000; i++) {
    g.fillStyle = `rgba(60,50,40,${rnd() * 0.12})`;
    g.fillRect(rnd() * 256, rnd() * 256, 1 + rnd() * 2, 1 + rnd() * 2);
  }
  g.strokeStyle = 'rgba(60,52,44,0.5)'; g.lineWidth = 2;
  for (let y = 0; y <= 256; y += 32) { g.beginPath(); g.moveTo(0, y); g.lineTo(256, y); g.stroke(); }
  return toTex(c, true, true, aniso);
}

export function roofTexture(seed, aniso) {
  const rnd = mulberry32(seed);
  const c = mkCanvas(128, 128), g = c.getContext('2d');
  g.fillStyle = '#7a7a78'; g.fillRect(0, 0, 128, 128);
  for (let i = 0; i < 2500; i++) {
    const v = 90 + rnd() * 60;
    g.fillStyle = `rgba(${v},${v},${v},0.25)`;
    g.fillRect(rnd() * 128, rnd() * 128, 1 + rnd() * 3, 1 + rnd() * 3);
  }
  return toTex(c, true, true, aniso);
}

export function glowTexture() {
  const c = mkCanvas(128, 128), g = c.getContext('2d');
  const gr = g.createRadialGradient(64, 64, 0, 64, 64, 64);
  gr.addColorStop(0, 'rgba(255,255,255,1)');
  gr.addColorStop(0.15, 'rgba(255,255,255,0.55)');
  gr.addColorStop(0.5, 'rgba(255,255,255,0.12)');
  gr.addColorStop(1, 'rgba(255,255,255,0)');
  g.fillStyle = gr; g.fillRect(0, 0, 128, 128);
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  return t;
}

export function signTexture(text, sub) {
  const c = mkCanvas(512, 160), g = c.getContext('2d');
  g.fillStyle = '#0a4fa8'; g.fillRect(0, 0, 512, 160);
  g.strokeStyle = '#fff'; g.lineWidth = 6; g.strokeRect(8, 8, 496, 144);
  g.fillStyle = '#fff'; g.textAlign = 'center'; g.textBaseline = 'middle';
  let fs = 62;
  g.font = `bold ${fs}px Arial, sans-serif`;
  while (g.measureText(text).width > 450 && fs > 24) { fs -= 2; g.font = `bold ${fs}px Arial, sans-serif`; }
  g.fillText(text, 256, sub ? 62 : 80);
  if (sub) { g.font = '600 34px Arial, sans-serif'; g.fillStyle = '#cfe2ff'; g.fillText(sub, 256, 118); }
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8;
  return t;
}

export function flagTexture() {
  const c = mkCanvas(300, 150), g = c.getContext('2d');
  g.fillStyle = '#00b5e2'; g.fillRect(0, 0, 300, 50);
  g.fillStyle = '#ef3340'; g.fillRect(0, 50, 300, 50);
  g.fillStyle = '#509e2f'; g.fillRect(0, 100, 300, 50);
  g.fillStyle = '#fff';
  g.beginPath(); g.arc(143, 75, 20, 0, Math.PI * 2); g.fill();
  g.fillStyle = '#ef3340';
  g.beginPath(); g.arc(150, 75, 16, 0, Math.PI * 2); g.fill();
  g.fillStyle = '#fff';
  const cx = 172, cy = 75;
  g.beginPath();
  for (let i = 0; i < 16; i++) {
    const a = (i * Math.PI) / 8 - Math.PI / 2, r = i % 2 ? 4.5 : 10;
    g.lineTo(cx + Math.cos(a) * r, cy + Math.sin(a) * r);
  }
  g.closePath(); g.fill();
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  return t;
}

export function shopSignTexture(name, icon, bg, kind) {
  const c = mkCanvas(512, 136), g = c.getContext('2d');
  g.fillStyle = bg; g.fillRect(0, 0, 512, 136);
  const gr = g.createLinearGradient(0, 0, 0, 136);
  gr.addColorStop(0, 'rgba(255,255,255,0.22)'); gr.addColorStop(0.5, 'rgba(255,255,255,0)'); gr.addColorStop(1, 'rgba(0,0,0,0.3)');
  g.fillStyle = gr; g.fillRect(0, 0, 512, 136);
  g.strokeStyle = 'rgba(255,255,255,0.9)'; g.lineWidth = 5; g.strokeRect(6, 6, 500, 124);
  g.fillStyle = '#fff'; g.textBaseline = 'middle'; g.textAlign = 'left';
  g.font = '56px "Apple Color Emoji","Segoe UI Emoji","Noto Color Emoji",sans-serif';
  g.fillText(icon, 24, 70);
  g.textAlign = 'center';
  let fs = 54;
  g.font = `800 ${fs}px Arial, sans-serif`;
  while (g.measureText(name).width > 360 && fs > 20) { fs -= 2; g.font = `800 ${fs}px Arial, sans-serif`; }
  g.shadowColor = 'rgba(0,0,0,0.55)'; g.shadowBlur = 6;
  g.fillText(name, 300, kind ? 56 : 68);
  g.shadowBlur = 0;
  if (kind) { g.font = '500 24px Arial, sans-serif'; g.fillStyle = 'rgba(255,255,255,0.8)'; g.fillText(String(kind).replace(/_/g, ' '), 300, 104); }
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8;
  return t;
}
