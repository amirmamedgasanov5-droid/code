export function mulberry32(a) {
  return function () {
    a |= 0; a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

export const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
export const lerp = (a, b, t) => a + (b - a) * t;
export const damp = (a, b, k, dt) => lerp(a, b, 1 - Math.exp(-k * dt));

export function polyArea(p) {
  let a = 0;
  for (let i = 0; i < p.length; i++) {
    const j = (i + 1) % p.length;
    a += p[i][0] * p[j][1] - p[j][0] * p[i][1];
  }
  return a / 2;
}

export function pointInPoly(x, z, p) {
  let inside = false;
  for (let i = 0, j = p.length - 1; i < p.length; j = i++) {
    const xi = p[i][0], zi = p[i][1], xj = p[j][0], zj = p[j][1];
    if (zi > z !== zj > z && x < ((xj - xi) * (z - zi)) / (zj - zi) + xi) inside = !inside;
  }
  return inside;
}

export function segDist(px, pz, ax, az, bx, bz) {
  const dx = bx - ax, dz = bz - az;
  const l2 = dx * dx + dz * dz;
  let t = l2 > 0 ? ((px - ax) * dx + (pz - az) * dz) / l2 : 0;
  t = clamp(t, 0, 1);
  const cx = ax + dx * t, cz = az + dz * t;
  return Math.hypot(px - cx, pz - cz);
}

/** Grid with cell size `cs` covering [-half+cx, half+cx] */
export class Grid {
  constructor(cx, cz, half, cs) {
    this.cx = cx; this.cz = cz; this.half = half; this.cs = cs;
    this.n = Math.ceil((half * 2) / cs);
    this.d = new Uint8Array(this.n * this.n);
  }
  ix(x) { return Math.floor((x - this.cx + this.half) / this.cs); }
  iz(z) { return Math.floor((z - this.cz + this.half) / this.cs); }
  get(x, z) {
    const i = this.ix(x), j = this.iz(z);
    if (i < 0 || j < 0 || i >= this.n || j >= this.n) return 255;
    return this.d[j * this.n + i];
  }
  set(x, z, v) {
    const i = this.ix(x), j = this.iz(z);
    if (i < 0 || j < 0 || i >= this.n || j >= this.n) return;
    this.d[j * this.n + i] = v;
  }
  /** stamp oriented rect (centre, half sizes, yaw angle of its local x axis) */
  stampRect(x, z, hx, hz, ang, v) {
    const c = Math.cos(ang), s = Math.sin(ang);
    const r = Math.hypot(hx, hz);
    const step = this.cs * 0.5;
    for (let a = x - r; a <= x + r; a += step)
      for (let b = z - r; b <= z + r; b += step) {
        const dx = a - x, dz = b - z;
        const lx = dx * c + dz * s, lz = -dx * s + dz * c;
        if (Math.abs(lx) <= hx && Math.abs(lz) <= hz) this.set(a, b, v);
      }
  }
  /** is any cell of the oriented rect non-zero? */
  rectBlocked(x, z, hx, hz, ang, ignore = 0) {
    const c = Math.cos(ang), s = Math.sin(ang);
    const step = this.cs * 0.75;
    for (let lx = -hx; lx <= hx + 1e-6; lx += step)
      for (let lz = -hz; lz <= hz + 1e-6; lz += step) {
        const wx = x + lx * c - lz * s, wz = z + lx * s + lz * c;
        const v = this.get(wx, wz);
        if (v && v !== ignore) return true;
      }
    return false;
  }
  stampPoly(poly, v, grow = 0) {
    let minx = 1e9, maxx = -1e9, minz = 1e9, maxz = -1e9;
    for (const p of poly) { minx = Math.min(minx, p[0]); maxx = Math.max(maxx, p[0]); minz = Math.min(minz, p[1]); maxz = Math.max(maxz, p[1]); }
    for (let x = minx - grow; x <= maxx + grow; x += this.cs * 0.5)
      for (let z = minz - grow; z <= maxz + grow; z += this.cs * 0.5) {
        if (pointInPoly(x, z, poly)) this.set(x, z, v);
        else if (grow > 0) {
          for (let i = 0, j = poly.length - 1; i < poly.length; j = i++)
            if (segDist(x, z, poly[j][0], poly[j][1], poly[i][0], poly[i][1]) < grow) { this.set(x, z, v); break; }
        }
      }
  }
  stampSeg(ax, az, bx, bz, r, v) {
    const len = Math.hypot(bx - ax, bz - az);
    const n = Math.max(1, Math.ceil(len / (this.cs * 0.5)));
    for (let i = 0; i <= n; i++) {
      const x = ax + ((bx - ax) * i) / n, z = az + ((bz - az) * i) / n;
      for (let a = -r; a <= r; a += this.cs * 0.5)
        for (let b = -r; b <= r; b += this.cs * 0.5)
          if (a * a + b * b <= r * r) this.set(x + a, z + b, v);
    }
  }
}
