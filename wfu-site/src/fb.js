import { initializeApp } from 'firebase/app';
import {
  getAuth, onAuthStateChanged, GoogleAuthProvider, signInWithPopup, signInWithRedirect, getRedirectResult,
  createUserWithEmailAndPassword, signInWithEmailAndPassword, sendEmailVerification, sendPasswordResetEmail,
  signOut, signInAnonymously, connectAuthEmulator, updateProfile,
} from 'firebase/auth';
import {
  initializeFirestore, connectFirestoreEmulator, doc, getDoc, getDocs, setDoc, updateDoc, deleteDoc, addDoc,
  collection, query, where, orderBy, limit, onSnapshot, runTransaction, writeBatch, serverTimestamp, deleteField,
} from 'firebase/firestore';

export const OWNER_EMAIL = 'amirmamedgasanov5@gmail.com';

const prodConfig = {
  apiKey: 'AIzaSyDWgY1fVeLwrYVpUIaoGXdg3GIR7F42tQ0',
  authDomain: 'wfufight.firebaseapp.com',
  projectId: 'wfufight',
  storageBucket: 'wfufight.firebasestorage.app',
  messagingSenderId: '815420965913',
  appId: '1:815420965913:web:377f4e2121804ad2f99688',
  measurementId: 'G-Y42NKJP7DX',
};

const params = new URLSearchParams(location.search);
export const EMU = ['localhost', '127.0.0.1'].includes(location.hostname) && params.has('emu');
const config = EMU ? { apiKey: 'demo', authDomain: 'localhost', projectId: 'demo-wfu', appId: 'demo' } : prodConfig;

export const app = initializeApp(config);
export const auth = getAuth(app);
export const db = initializeFirestore(app, { experimentalAutoDetectLongPolling: true });

if (EMU) {
  connectAuthEmulator(auth, 'http://127.0.0.1:9099', { disableWarnings: true });
  connectFirestoreEmulator(db, '127.0.0.1', 8080);
} else {
  import('firebase/analytics').then(async (m) => { if (await m.isSupported()) m.getAnalytics(app); }).catch(() => {});
}

export {
  onAuthStateChanged, GoogleAuthProvider, signInWithPopup, signInWithRedirect, getRedirectResult,
  createUserWithEmailAndPassword, signInWithEmailAndPassword, sendEmailVerification, sendPasswordResetEmail,
  signOut, signInAnonymously, updateProfile,
  doc, getDoc, getDocs, setDoc, updateDoc, deleteDoc, addDoc, collection, query, where, orderBy, limit,
  onSnapshot, runTransaction, writeBatch, serverTimestamp, deleteField,
};

// ---- server clock sync (for timers shared between devices) ----
let clockOffset = 0, clockSynced = false;
export async function syncClock() {
  if (clockSynced || !auth.currentUser) return clockOffset;
  try {
    const ref = doc(db, 'clock', auth.currentUser.uid);
    const t0 = Date.now();
    await setDoc(ref, { t: serverTimestamp() });
    const snap = await getDoc(ref);
    const t1 = Date.now();
    const server = snap.data().t.toMillis();
    clockOffset = server - (t0 + t1) / 2;
    clockSynced = true;
  } catch (e) { /* keep 0 */ }
  return clockOffset;
}
export const serverNow = () => Date.now() + clockOffset;

// ---- audit log ----
export async function audit(action, data = {}) {
  try {
    const u = auth.currentUser;
    await addDoc(collection(db, 'audit'), { action, data, by: u?.email || '', ts: serverTimestamp() });
  } catch (e) { /* non critical */ }
}

if (EMU) window.__wfu = { auth, db, doc, getDoc, getDocs, setDoc, updateDoc, deleteDoc, addDoc, collection, query, where, serverTimestamp, writeBatch, signInWithEmailAndPassword, signInAnonymously, signOut };

export const watch = (q, cb, err) => onSnapshot(q, (s) => cb(s.docs.map((d) => ({ id: d.id, ...d.data() }))), err || console.error);
export const watchDoc = (ref, cb) => onSnapshot(ref, (s) => cb(s.exists() ? { id: s.id, ...s.data() } : null), console.error);
