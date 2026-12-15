import { SIZE, CX, CZ } from './ground.js';

/** Real elevation (SRTM via AWS Terrarium), 10 m grid, decimetres Int16. */
export const Terrain = {
  step: 10, n: 0, data: null, x0: CX - SIZE / 2, z0: CZ - SIZE / 2,
  init(buf) {
    const d = new Int16Array(buf);
    this.n = Math.round(Math.sqrt(d.length));
    this.data = new Float32Array(d.length);
    let mn = 1e9;
    for (let i = 0; i < d.length; i++) { this.data[i] = d[i] / 10; mn = Math.min(mn, this.data[i]); }
    this.min = mn;
  },
  h(x, z) {
    const fx = (x - this.x0) / this.step, fz = (z - this.z0) / this.step;
    const n = this.n;
    const i = Math.max(0, Math.min(n - 2, Math.floor(fx))), j = Math.max(0, Math.min(n - 2, Math.floor(fz)));
    const ax = Math.max(0, Math.min(1, fx - i)), az = Math.max(0, Math.min(1, fz - j));
    const d = this.data;
    return (d[j * n + i] * (1 - ax) + d[j * n + i + 1] * ax) * (1 - az) + (d[(j + 1) * n + i] * (1 - ax) + d[(j + 1) * n + i + 1] * ax) * az;
  },
};
