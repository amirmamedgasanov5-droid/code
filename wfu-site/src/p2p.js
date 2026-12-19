// P2P live streaming over WebRTC. Signalling goes through Firestore (streams/{eventId}/signals|nodes).
// Topology: broadcaster ("root") serves a few viewers directly; each viewer may also relay to a few more (tree).
import {
  db, collection, doc, setDoc, deleteDoc, addDoc, getDocs, onSnapshot, query, where, serverTimestamp, writeBatch,
} from './fb.js';
import { rid } from './util.js';

export const DEFAULT_ICE = [{ urls: ['stun:stun.l.google.com:19302', 'stun:stun1.l.google.com:19302'] }];
export const ROOT_CAP = 5;
export const RELAY_CAP = 3;
export const MAX_DEPTH = 3; // nodes at this depth do not relay

const sigCol = (eid) => collection(db, 'streams', eid, 'signals');
const nodeCol = (eid) => collection(db, 'streams', eid, 'nodes');
const nodeRef = (eid, id) => doc(db, 'streams', eid, 'nodes', id);

const send = (eid, to, from, kind, payload) =>
  addDoc(sigCol(eid), { to, from, kind, payload: JSON.stringify(payload ?? null), ts: serverTimestamp() });

function listen(eid, myId, handler) {
  return onSnapshot(query(sigCol(eid), where('to', '==', myId)), (snap) => {
    snap.docChanges().forEach((ch) => {
      if (ch.type !== 'added') return;
      const d = ch.doc.data();
      deleteDoc(ch.doc.ref).catch(() => {});
      let payload = null; try { payload = JSON.parse(d.payload); } catch (e) {}
      handler({ from: d.from, kind: d.kind, payload });
    });
  }, (e) => console.warn('signals', e));
}

const liveStream = (s) => (s && s.getTracks().some((t) => t.readyState === 'live') ? s : null);

/** Serves a MediaStream to a limited number of child peers. */
class Downstream {
  constructor({ eid, myId, cap, getStream, getIce, onChange, bitrate }) {
    Object.assign(this, { eid, myId, cap, getStream, getIce, onChange, bitrate });
    this.children = new Map();
  }
  async handle(m) {
    const c = this.children.get(m.from);
    if (m.kind === 'join') {
      const stream = liveStream(this.getStream());
      if (this.children.size >= this.cap || !stream) { send(this.eid, m.from, this.myId, 'full', null).catch(() => {}); return; }
      if (c) this.drop(m.from);
      await this.accept(m.from, stream);
    } else if (!c) {
      return;
    } else if (m.kind === 'answer') {
      try { await c.pc.setRemoteDescription(m.payload); } catch (e) { this.drop(m.from); return; }
      for (const i of c.ice.splice(0)) c.pc.addIceCandidate(i).catch(() => {});
    } else if (m.kind === 'ice') {
      if (c.pc.remoteDescription) c.pc.addIceCandidate(m.payload).catch(() => {}); else c.ice.push(m.payload);
    } else if (m.kind === 'leave') {
      this.drop(m.from);
    }
  }
  async accept(childId, stream) {
    const pc = new RTCPeerConnection({ iceServers: this.getIce() });
    const c = { pc, ice: [], timer: null };
    this.children.set(childId, c);
    stream.getTracks().forEach((t) => pc.addTrack(t, stream));
    pc.onicecandidate = (e) => { if (e.candidate) send(this.eid, childId, this.myId, 'ice', e.candidate.toJSON()).catch(() => {}); };
    pc.onconnectionstatechange = () => {
      const s = pc.connectionState;
      clearTimeout(c.timer);
      if (s === 'failed' || s === 'closed') this.drop(childId);
      else if (s === 'disconnected') c.timer = setTimeout(() => { if (pc.connectionState !== 'connected') this.drop(childId); }, 8000);
      else if (s === 'connected') this.onChange();
    };
    try {
      const offer = await pc.createOffer();
      await pc.setLocalDescription(offer);
      await send(this.eid, childId, this.myId, 'offer', pc.localDescription.toJSON());
      this.tune(pc);
    } catch (e) { this.drop(childId); return; }
    // child never answered
    setTimeout(() => { const cc = this.children.get(childId); if (cc && cc.pc === pc && pc.connectionState !== 'connected') this.drop(childId); }, 20000);
    this.onChange();
  }
  async tune(pc) {
    if (!this.bitrate) return;
    for (const s of pc.getSenders()) {
      if (s.track && s.track.kind === 'video') {
        try { const p = s.getParameters(); if (!p.encodings || !p.encodings.length) p.encodings = [{}]; p.encodings[0].maxBitrate = this.bitrate(); await s.setParameters(p); } catch (e) {}
      }
    }
  }
  replaceTracks(stream) {
    for (const { pc } of this.children.values()) {
      for (const s of pc.getSenders()) {
        const t = stream.getTracks().find((x) => s.track && x.kind === s.track.kind);
        if (t) s.replaceTrack(t).catch(() => {});
      }
    }
  }
  drop(id) {
    const c = this.children.get(id); if (!c) return;
    clearTimeout(c.timer); try { c.pc.close(); } catch (e) {}
    this.children.delete(id); this.onChange();
  }
  closeAll() { [...this.children.keys()].forEach((id) => this.drop(id)); }
  get size() { return this.children.size; }
}

async function wipe(eid) {
  for (const col of [nodeCol(eid), sigCol(eid)]) {
    const s = await getDocs(col);
    for (let i = 0; i < s.docs.length; i += 400) {
      const b = writeBatch(db); s.docs.slice(i, i + 400).forEach((d) => b.delete(d.ref)); await b.commit();
    }
  }
}

export class Broadcaster {
  constructor(eid, { iceServers, bitrate = 2_500_000, onChange = () => {} } = {}) {
    this.eid = eid; this.ice = iceServers && iceServers.length ? iceServers : DEFAULT_ICE; this.bitrate = bitrate; this.onChange = onChange;
    this.id = 'root'; this.stream = null;
  }
  async start(stream) {
    this.stream = stream;
    await wipe(this.eid);
    this.ds = new Downstream({
      eid: this.eid, myId: this.id, cap: ROOT_CAP, getStream: () => this.stream, getIce: () => this.ice,
      bitrate: () => this.bitrate, onChange: () => { this.publish(); this.onChange(this); },
    });
    this.unsub = listen(this.eid, this.id, (m) => this.ds.handle(m));
    await this.publish();
    this.hb = setInterval(() => this.publish(), 5000);
    // if the capture ends (e.g. user stops screen share) tell the UI
    stream.getTracks().forEach((t) => t.addEventListener('ended', () => this.onChange(this)));
  }
  publish() {
    return setDoc(nodeRef(this.eid, this.id), {
      ready: true, free: Math.max(0, ROOT_CAP - this.ds.size), depth: 0, relay: true, updatedAt: serverTimestamp(),
    }).catch(() => {});
  }
  setStream(stream) { this.stream = stream; this.ds.replaceTracks(stream); this.onChange(this); }
  setBitrate(b) { this.bitrate = b; for (const { pc } of this.ds.children.values()) this.ds.tune(pc); }
  get direct() { return this.ds ? this.ds.size : 0; }
  async stop() {
    clearInterval(this.hb); this.unsub && this.unsub();
    this.ds && this.ds.closeAll();
    try { await deleteDoc(nodeRef(this.eid, this.id)); } catch (e) {}
    this.stream && this.stream.getTracks().forEach((t) => t.stop());
    this.stream = null;
  }
}

/** state: idle | waiting | connecting | live | failed */
export class Viewer {
  constructor(eid, { video, relay = true, iceServers, onState = () => {}, onStats = () => {} }) {
    this.eid = eid; this.video = video; this.relay = relay; this.ice = iceServers && iceServers.length ? iceServers : DEFAULT_ICE;
    this.onState = onState; this.onStats = onStats;
    this.id = 'v' + rid(10); this.nodes = new Map(); this.banned = new Set(); this.state = 'idle';
    this.depth = 1; this.closed = false;
  }
  setState(s, info) { this.state = s; this.onState(s, info); }
  async start() {
    this.unsubSig = listen(this.eid, this.id, (m) => this.onSignal(m));
    this.unsubNodes = onSnapshot(nodeCol(this.eid), (snap) => {
      this.nodes.clear(); snap.docs.forEach((d) => this.nodes.set(d.id, d.data()));
      this.onStats({ relays: [...this.nodes.keys()].filter((k) => k !== 'root').length, rootUp: this.nodes.has('root') });
      if (this.state === 'waiting' || this.state === 'failed') this.connect();
    });
    this.connect();
  }
  candidates() {
    let max = 0;
    for (const n of this.nodes.values()) { const t = n.updatedAt && n.updatedAt.toMillis ? n.updatedAt.toMillis() : 0; if (t > max) max = t; }
    const out = [];
    for (const [id, n] of this.nodes) {
      if (id === this.id || this.banned.has(id) || !n.ready || !(n.free > 0)) continue;
      const t = n.updatedAt && n.updatedAt.toMillis ? n.updatedAt.toMillis() : max;
      if (max - t > 90000) continue; // stale heartbeat
      out.push({ id, depth: n.depth || 0, r: Math.random() });
    }
    return out.sort((a, b) => a.depth - b.depth || a.r - b.r);
  }
  connect() {
    if (this.closed) return;
    clearTimeout(this.retry); clearTimeout(this.joinTimer);
    const cand = this.candidates();
    if (!cand.length) {
      if (this.banned.size) this.banned.clear();
      this.setState('waiting'); this.retry = setTimeout(() => this.connect(), 3000); return;
    }
    const p = cand[0];
    this.parent = p.id; this.parentDepth = p.depth;
    this.setState('connecting', { parent: p.id });
    send(this.eid, p.id, this.id, 'join', null).catch(() => {});
    this.joinTimer = setTimeout(() => { this.banned.add(p.id); this.teardownUp(); this.connect(); }, 9000);
  }
  teardownUp() {
    if (this.pc) { try { this.pc.close(); } catch (e) {} this.pc = null; }
    this.pcIce = [];
    this.stream = null;
    if (this.ds) this.ds.closeAll();
    this.publishNode();
  }
  async onSignal(m) {
    if (m.from === this.parent) {
      if (m.kind === 'full') { this.banned.add(this.parent); this.teardownUp(); this.connect(); }
      else if (m.kind === 'offer') await this.onOffer(m.payload);
      else if (m.kind === 'ice') { if (this.pc && this.pc.remoteDescription) this.pc.addIceCandidate(m.payload).catch(() => {}); else (this.pcIce = this.pcIce || []).push(m.payload); }
    } else if (this.ds) {
      this.ds.handle(m);
    } else if (m.kind === 'join') {
      send(this.eid, m.from, this.id, 'full', null).catch(() => {});
    }
  }
  async onOffer(offer) {
    clearTimeout(this.joinTimer);
    if (this.pc) { try { this.pc.close(); } catch (e) {} }
    const pc = this.pc = new RTCPeerConnection({ iceServers: this.ice });
    pc.onicecandidate = (e) => { if (e.candidate) send(this.eid, this.parent, this.id, 'ice', e.candidate.toJSON()).catch(() => {}); };
    pc.ontrack = (e) => {
      this.stream = e.streams[0];
      this.video.srcObject = this.stream;
      this.video.play().catch(() => {});
      this.depth = this.parentDepth + 1;
      this.setState('live', { depth: this.depth });
      this.startRelay();
    };
    pc.onconnectionstatechange = () => {
      if (this.pc !== pc) return;
      const s = pc.connectionState; clearTimeout(this.dcTimer);
      if (s === 'failed' || s === 'closed') this.lost();
      else if (s === 'disconnected') this.dcTimer = setTimeout(() => { if (this.pc === pc && pc.connectionState !== 'connected') this.lost(); }, 6000);
    };
    try {
      await pc.setRemoteDescription(offer);
      for (const i of (this.pcIce || []).splice(0)) pc.addIceCandidate(i).catch(() => {});
      const ans = await pc.createAnswer();
      await pc.setLocalDescription(ans);
      await send(this.eid, this.parent, this.id, 'answer', pc.localDescription.toJSON());
    } catch (e) { this.lost(); return; }
    this.joinTimer = setTimeout(() => { if (this.state !== 'live') this.lost(); }, 12000);
  }
  lost() {
    if (this.closed) return;
    if (this.parent) this.banned.add(this.parent);
    this.teardownUp();
    this.setState('connecting');
    this.retry = setTimeout(() => this.connect(), 800);
  }
  startRelay() {
    if (!this.relay || this.depth >= MAX_DEPTH) return;
    if (!this.ds) {
      this.ds = new Downstream({
        eid: this.eid, myId: this.id, cap: RELAY_CAP, getStream: () => this.stream, getIce: () => this.ice,
        onChange: () => this.publishNode(), bitrate: () => 1_500_000,
      });
      this.hb = setInterval(() => this.publishNode(), 30000);
    }
    this.relayOn = true; this.publishNode();
  }
  publishNode() {
    if (!this.relayOn || this.closed) return;
    const free = this.stream ? Math.max(0, RELAY_CAP - this.ds.size) : 0;
    setDoc(nodeRef(this.eid, this.id), { ready: !!this.stream, free, depth: this.depth, relay: true, updatedAt: serverTimestamp() }).catch(() => {});
  }
  get downstream() { return this.ds ? this.ds.size : 0; }
  setRelay(on) {
    this.relay = on;
    if (!on) { clearInterval(this.hb); this.hb = null; this.relayOn = false; if (this.ds) { this.ds.closeAll(); this.ds = null; } deleteDoc(nodeRef(this.eid, this.id)).catch(() => {}); }
    else if (this.state === 'live') this.startRelay();
  }
  stop() {
    this.closed = true;
    clearTimeout(this.retry); clearTimeout(this.joinTimer); clearTimeout(this.dcTimer); clearInterval(this.hb);
    this.unsubSig && this.unsubSig(); this.unsubNodes && this.unsubNodes();
    if (this.parent) send(this.eid, this.parent, this.id, 'leave', null).catch(() => {});
    if (this.ds) this.ds.closeAll();
    if (this.pc) { try { this.pc.close(); } catch (e) {} }
    deleteDoc(nodeRef(this.eid, this.id)).catch(() => {});
    this.video.srcObject = null;
  }
}

export function embedFor(url) {
  if (!url) return null;
  try {
    const u = new URL(url);
    if (u.protocol !== 'https:') return null;
    const h = u.hostname.replace(/^www\./, '');
    if (h === 'youtube.com' || h === 'm.youtube.com') {
      const v = u.searchParams.get('v'); if (v) return { type: 'iframe', src: `https://www.youtube.com/embed/${encodeURIComponent(v)}?autoplay=1` };
      const m = u.pathname.match(/\/(live|embed)\/([\w-]+)/); if (m) return { type: 'iframe', src: `https://www.youtube.com/embed/${m[2]}?autoplay=1` };
    }
    if (h === 'youtu.be') return { type: 'iframe', src: `https://www.youtube.com/embed/${u.pathname.slice(1)}?autoplay=1` };
    if (h === 'twitch.tv') return { type: 'iframe', src: `https://player.twitch.tv/?channel=${u.pathname.slice(1)}&parent=${location.hostname}` };
    if (h === 'vk.com' || h === 'vkvideo.ru') return { type: 'iframe', src: url };
    if (/\.(mp4|webm|m3u8)(\?|$)/i.test(u.pathname)) return { type: 'video', src: url };
    return { type: 'iframe', src: url };
  } catch (e) { return null; }
}
