export class Sound {
  constructor() { this.ctx = null; this.muted = false; }
  start() {
    if (this.ctx) { this.ctx.resume(); return; }
    const AC = window.AudioContext || window.webkitAudioContext;
    if (!AC) return;
    const c = this.ctx = new AC();
    this.master = c.createGain(); this.master.gain.value = 0.7; this.master.connect(c.destination);
    const noiseBuf = c.createBuffer(1, c.sampleRate * 2, c.sampleRate);
    const d = noiseBuf.getChannelData(0);
    let b0 = 0;
    for (let i = 0; i < d.length; i++) { const w = Math.random() * 2 - 1; b0 = 0.97 * b0 + 0.03 * w; d[i] = w * 0.6 + b0 * 3; }
    this.noiseBuf = noiseBuf;
    const noise = () => { const s = c.createBufferSource(); s.buffer = noiseBuf; s.loop = true; s.start(); return s; };
    // engine
    this.o1 = c.createOscillator(); this.o1.type = 'sawtooth';
    this.o2 = c.createOscillator(); this.o2.type = 'square';
    this.eng = c.createGain(); this.eng.gain.value = 0;
    this.lp = c.createBiquadFilter(); this.lp.type = 'lowpass'; this.lp.frequency.value = 500; this.lp.Q.value = 2;
    this.o1.connect(this.lp); this.o2.connect(this.lp); this.lp.connect(this.eng); this.eng.connect(this.master);
    this.o1.start(); this.o2.start();
    // rain
    const rn = noise(); const rf = c.createBiquadFilter(); rf.type = 'highpass'; rf.frequency.value = 1500;
    const rf2 = c.createBiquadFilter(); rf2.type = 'lowpass'; rf2.frequency.value = 9000;
    this.rainG = c.createGain(); this.rainG.gain.value = 0;
    rn.connect(rf); rf.connect(rf2); rf2.connect(this.rainG); this.rainG.connect(this.master);
    // road / tyre noise
    const tn = noise(); this.tf = c.createBiquadFilter(); this.tf.type = 'bandpass'; this.tf.frequency.value = 400; this.tf.Q.value = 0.6;
    this.roadG = c.createGain(); this.roadG.gain.value = 0;
    tn.connect(this.tf); this.tf.connect(this.roadG); this.roadG.connect(this.master);
    // skid
    const sn = noise(); this.sf = c.createBiquadFilter(); this.sf.type = 'bandpass'; this.sf.frequency.value = 1700; this.sf.Q.value = 4;
    this.skidG = c.createGain(); this.skidG.gain.value = 0;
    sn.connect(this.sf); this.sf.connect(this.skidG); this.skidG.connect(this.master);
  }
  setMuted(m) { this.muted = m; if (this.master) this.master.gain.value = m ? 0 : 0.7; }
  update(car, rain, wet) {
    if (!this.ctx) return;
    const t = this.ctx.currentTime;
    const f = (car.rpm / 60) * 2;
    this.o1.frequency.setTargetAtTime(f, t, 0.04);
    this.o2.frequency.setTargetAtTime(f * 0.5, t, 0.04);
    this.lp.frequency.setTargetAtTime(380 + car.rpm * 0.35 + car.throttle * 500, t, 0.05);
    this.eng.gain.setTargetAtTime(0.1 + car.throttle * 0.1, t, 0.05);
    this.rainG.gain.setTargetAtTime(rain ? 0.11 : 0, t, 0.5);
    const sp = Math.abs(car.speed);
    this.roadG.gain.setTargetAtTime(Math.min(sp / 40, 1) * (0.05 + wet * 0.09), t, 0.1);
    this.tf.frequency.setTargetAtTime(250 + sp * 18, t, 0.1);
    this.skidG.gain.setTargetAtTime(car.skid * 0.09, t, 0.05);
  }
  thump(v) {
    if (!this.ctx || this.muted) return;
    const c = this.ctx, s = c.createBufferSource(); s.buffer = this.noiseBuf;
    const f = c.createBiquadFilter(); f.type = 'lowpass'; f.frequency.value = 260 + v * 300;
    const g = c.createGain(); g.gain.value = 0.5 * v; g.gain.exponentialRampToValueAtTime(0.001, c.currentTime + 0.35);
    s.connect(f); f.connect(g); g.connect(this.master); s.start(c.currentTime, Math.random()); s.stop(c.currentTime + 0.4);
  }
}
