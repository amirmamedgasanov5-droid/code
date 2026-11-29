import { CourseEnrollment, ExtraCourse } from '../../types';

export const isPaidCourse = (c?: Pick<ExtraCourse, 'price'> | null) => !!c && (c.price || 0) > 0;

export const fmtDate = (iso?: string) => {
  if (!iso) return '';
  const d = new Date(iso);
  return isNaN(d.getTime()) ? '' : d.toLocaleDateString('ru-RU');
};

/** Paid-until state of an enrollment in a paid course. */
export const paidState = (e?: Pick<CourseEnrollment, 'paidUntil'> | null): 'paid' | 'expired' | 'none' => {
  if (!e?.paidUntil) return 'none';
  return new Date(e.paidUntil).getTime() >= Date.now() ? 'paid' : 'expired';
};

export const addMonthsISO = (fromISO: string | undefined, months: number) => {
  const now = Date.now();
  const base = fromISO && new Date(fromISO).getTime() > now ? new Date(fromISO) : new Date(now);
  base.setMonth(base.getMonth() + months);
  return base.toISOString();
};

const FAV = 'fav_courses';
export const getFavs = (): string[] => { try { return JSON.parse(localStorage.getItem(FAV) || '[]'); } catch { return []; } };
export const toggleFav = (id: string): string[] => {
  const f = getFavs();
  const next = f.includes(id) ? f.filter(x => x !== id) : [...f, id];
  try { localStorage.setItem(FAV, JSON.stringify(next)); } catch {}
  return next;
};
