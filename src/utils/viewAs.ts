import { addDoc, collection } from 'firebase/firestore';
import { db, auth } from '../../firebase';
import { User } from '../../types';

const KEY = 'view_as';
const EVT = 'view-as-change';

export const getViewAsId = (): string | null => {
  try { return sessionStorage.getItem(KEY); } catch { return null; }
};

const audit = (action: string, target: { uid: string; name?: string }) =>
  addDoc(collection(db, 'admin_audit'), {
    action,
    adminUid: auth.currentUser?.uid || '',
    adminEmail: auth.currentUser?.email || '',
    targetUid: target.uid,
    targetName: target.name || '',
    at: new Date().toISOString(),
  }).catch(() => {});

/** Administrator opens the platform "as" another user. Only a view switch: nobody's password is used or changed. */
export const startViewAs = (target: User) => {
  try { sessionStorage.setItem(KEY, target.uid); } catch { /* ignore */ }
  audit('view_as_start', target);
  window.location.hash = '#/';
  window.dispatchEvent(new Event(EVT));
};

export const stopViewAs = () => {
  const id = getViewAsId();
  try { sessionStorage.removeItem(KEY); } catch { /* ignore */ }
  if (id) audit('view_as_stop', { uid: id });
  window.location.hash = '#/admin';
  window.dispatchEvent(new Event(EVT));
};

export const onViewAsChange = (fn: () => void) => {
  window.addEventListener(EVT, fn);
  return () => window.removeEventListener(EVT, fn);
};
