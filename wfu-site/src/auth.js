import {
  auth, db, OWNER_EMAIL, onAuthStateChanged, GoogleAuthProvider, signInWithPopup, signInWithRedirect, getRedirectResult,
  createUserWithEmailAndPassword, signInWithEmailAndPassword, sendEmailVerification, sendPasswordResetEmail,
  signOut, updateProfile, doc, getDoc,
} from './fb.js';

export const session = { ready: false, user: null, role: null, isOwner: false, verified: false };
const subs = new Set();

export function onSession(fn) {
  subs.add(fn);
  if (session.ready) fn(session);
  return () => subs.delete(fn);
}
const emit = () => subs.forEach((f) => { try { f(session); } catch (e) { console.error(e); } });

export const ROLE_LABEL = { admin: 'Администратор', operator: 'Оператор', checker: 'Контролёр' };
export const isAdmin = () => session.role === 'admin';
export const can = {
  admin: () => session.role === 'admin',
  operator: () => session.role === 'admin' || session.role === 'operator',
  check: () => session.role === 'admin' || session.role === 'checker',
};

async function resolveRole(u) {
  if (!u || u.isAnonymous || !u.email || !u.emailVerified) return { role: null, isOwner: false };
  const email = u.email.toLowerCase();
  if (email === OWNER_EMAIL) return { role: 'admin', isOwner: true };
  try {
    const s = await getDoc(doc(db, 'staff', email));
    return { role: s.exists() ? s.data().role : null, isOwner: false };
  } catch (e) { return { role: null, isOwner: false }; }
}

let seq = 0;
onAuthStateChanged(auth, async (u) => {
  const my = ++seq;
  const r = await resolveRole(u);
  if (my !== seq) return;
  session.user = u && !u.isAnonymous ? u : null;
  session.anon = !!(u && u.isAnonymous);
  session.verified = !!(u && u.emailVerified);
  session.role = r.role; session.isOwner = r.isOwner; session.ready = true;
  emit();
});

export async function refreshSession() {
  if (auth.currentUser) { await auth.currentUser.reload(); await auth.currentUser.getIdToken(true); }
  const u = auth.currentUser; const r = await resolveRole(u);
  session.verified = !!(u && u.emailVerified); session.role = r.role; session.isOwner = r.isOwner; emit();
}

export async function loginGoogle() {
  const p = new GoogleAuthProvider(); p.setCustomParameters({ prompt: 'select_account' });
  try { return await signInWithPopup(auth, p); }
  catch (e) {
    if (['auth/popup-blocked', 'auth/operation-not-supported-in-this-environment'].includes(e.code)) return signInWithRedirect(auth, p);
    throw e;
  }
}
export const loginEmail = (email, pass) => signInWithEmailAndPassword(auth, email, pass);
export async function registerEmail(name, email, pass) {
  const c = await createUserWithEmailAndPassword(auth, email, pass);
  if (name) await updateProfile(c.user, { displayName: name });
  await sendEmailVerification(c.user);
  return c;
}
export const resetPassword = (email) => sendPasswordResetEmail(auth, email);
export const resendVerification = () => sendEmailVerification(auth.currentUser);
export const logout = () => signOut(auth);
getRedirectResult(auth).catch(() => {});

export function authError(e) {
  const m = {
    'auth/invalid-credential': 'Неверный email или пароль',
    'auth/wrong-password': 'Неверный пароль',
    'auth/user-not-found': 'Пользователь не найден',
    'auth/email-already-in-use': 'Этот email уже зарегистрирован',
    'auth/weak-password': 'Пароль слишком простой (минимум 6 символов)',
    'auth/invalid-email': 'Некорректный email',
    'auth/popup-closed-by-user': 'Окно входа закрыто',
    'auth/too-many-requests': 'Слишком много попыток, попробуйте позже',
    'auth/unauthorized-domain': 'Домен сайта не добавлен в Firebase → Authentication → Settings → Authorized domains',
    'auth/operation-not-allowed': 'Способ входа не включён в Firebase Authentication',
    'auth/network-request-failed': 'Нет связи с сервером',
  };
  return m[e.code] || e.message || 'Ошибка входа';
}
