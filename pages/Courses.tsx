import { safeUrl } from '../src/utils/url';
import React, { useEffect, useMemo, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { Plus, Search, Star, Users, X, Check, Loader2, Video, Trash2, ImagePlus, Wallet, Clock } from 'lucide-react';
import { addDoc, collection, deleteDoc, doc, onSnapshot, updateDoc } from 'firebase/firestore';
import { db } from '../firebase';
import { CourseEnrollment, ExtraCourse, User } from '../types';
import { isStaffUser } from '../src/utils/roles';
import { Toast, ToastType } from '../components/Toast';
import { uploadImageToImgBB } from '../src/utils/imgbb';
import { fmtDate, getFavs, isPaidCourse, paidState, toggleFav } from '../src/utils/courses';
import { Logo } from '../components/Logo';

const emptyForm = { title: '', description: '', schedule: '', lessonLink: '', tariffName: '', price: '', groupName: '', topics: '', coverUrl: '' };

export const Courses: React.FC<{ user: User }> = ({ user }) => {
  const nav = useNavigate();
  const staff = isStaffUser(user);
  const [courses, setCourses] = useState<ExtraCourse[]>([]);
  const [enrolls, setEnrolls] = useState<CourseEnrollment[]>([]);
  const [all, setAll] = useState<CourseEnrollment[]>([]);
  const [tab, setTab] = useState<'all' | 'mine'>('all');
  const [q, setQ] = useState('');
  const [favs, setFavs] = useState<string[]>(getFavs());
  const [open, setOpen] = useState<ExtraCourse | null>(null);
  const [form, setForm] = useState<typeof emptyForm | null>(null);
  const [cover, setCover] = useState<File | null>(null);
  const [saving, setSaving] = useState(false);
  const [toast, setToast] = useState({ visible: false, message: '', type: 'success' as ToastType });
  const notify = (message: string, type: ToastType = 'success') => setToast({ visible: true, message, type });

  useEffect(() => onSnapshot(collection(db, 'extra_courses'), s => setCourses(s.docs.map(d => ({ ...d.data(), id: d.id } as ExtraCourse)).sort((a, b) => (b.createdAt || '').localeCompare(a.createdAt || ''))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'course_enrollments'), s => {
    const list = s.docs.map(d => ({ ...d.data(), id: d.id } as CourseEnrollment));
    setAll(list);
    setEnrolls(list.filter(e => e.studentId === user.uid || e.studentUid === user.uid));
  }, () => {}), [user.uid]);

  const mine = (id: string) => enrolls.find(e => e.courseId === id);
  const countOf = (id: string) => all.filter(e => e.courseId === id).length;
  const progress = (c: ExtraCourse) => {
    const total = c.topics?.length || 0;
    const done = mine(c.id)?.completedTopics?.length || 0;
    return { total, done, pct: total ? Math.round((done / total) * 100) : 0 };
  };

  const list = useMemo(() => {
    const s = q.trim().toLowerCase();
    return courses
      .filter(c => tab === 'all' || !!mine(c.id))
      .filter(c => !s || c.title.toLowerCase().includes(s) || (c.teacherName || '').toLowerCase().includes(s))
      .sort((a, b) => Number(favs.includes(b.id)) - Number(favs.includes(a.id)));
  }, [courses, enrolls, tab, q, favs]);

  const enroll = async (c: ExtraCourse) => {
    try {
      await addDoc(collection(db, 'course_enrollments'), {
        courseId: c.id, studentId: user.uid, studentUid: user.uid, studentName: user.name,
        ...(user.className ? { studentClass: user.className } : {}), enrolledAt: new Date().toISOString(),
      });
      notify(isPaidCourse(c) ? 'Вы записаны. Теперь оплатите обучение.' : 'Вы записаны на курс');
    } catch { notify('Не удалось записаться', 'error'); }
  };
  const leave = async (c: ExtraCourse) => {
    const e = mine(c.id); if (!e) return;
    if (!window.confirm('Выйти из курса?')) return;
    await deleteDoc(doc(db, 'course_enrollments', e.id)); notify('Вы вышли из курса'); setOpen(null);
  };
  const tick = async (c: ExtraCourse, i: number) => {
    const e = mine(c.id); if (!e) return;
    const cur = e.completedTopics || [];
    const next = cur.includes(i) ? cur.filter(x => x !== i) : [...cur, i];
    await updateDoc(doc(db, 'course_enrollments', e.id), { completedTopics: next });
  };
  const remove = async (c: ExtraCourse) => {
    if (!window.confirm(`Удалить курс «${c.title}»?`)) return;
    await deleteDoc(doc(db, 'extra_courses', c.id)); setOpen(null); notify('Курс удалён');
  };

  const save = async () => {
    if (!form || !form.title.trim() || saving) return;
    setSaving(true);
    try {
      let coverUrl = form.coverUrl;
      if (cover) coverUrl = await uploadImageToImgBB(cover);
      await addDoc(collection(db, 'extra_courses'), {
        title: form.title.trim(), description: form.description.trim(), schedule: form.schedule.trim(), lessonLink: form.lessonLink.trim(),
        teacherId: user.uid, teacherName: user.name, createdAt: new Date().toISOString(),
        ...(coverUrl ? { coverUrl } : {}), ...(form.tariffName.trim() ? { tariffName: form.tariffName.trim() } : {}),
        price: Number(form.price) || 0, ...(form.groupName.trim() ? { groupName: form.groupName.trim() } : {}),
        topics: form.topics.split('\n').map(t => t.trim()).filter(Boolean),
      });
      setForm(null); setCover(null); notify('Курс создан');
    } catch { notify('Не удалось сохранить курс', 'error'); } finally { setSaving(false); }
  };

  const Cover: React.FC<{ c: ExtraCourse; className?: string }> = ({ c, className = '' }) => c.coverUrl
    ? <img src={safeUrl(c.coverUrl)} alt="" className={`object-cover ${className}`} />
    : <div className={`bg-brand-50 flex items-center justify-center ${className}`}><Logo className="w-1/3 h-1/3 opacity-60" /></div>;

  const price = (c: ExtraCourse) => isPaidCourse(c) ? `${c.price} ₽ / мес` : 'Бесплатный';

  return (
    <div className="max-w-6xl mx-auto space-y-6 pb-16">
      <Toast isVisible={toast.visible} message={toast.message} type={toast.type} onClose={() => setToast({ ...toast, visible: false })} />
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <div className="text-xs text-muted">Каталог</div>
          <h1 className="text-2xl font-semibold tracking-tight text-text">Курсы</h1>
        </div>
        {staff && <button onClick={() => setForm({ ...emptyForm })} className="btn-primary"><Plus className="w-4 h-4" />Новый курс</button>}
      </header>

      <div className="flex flex-wrap items-center gap-3">
        <div className="flex gap-1 p-1 bg-black/[0.05] rounded-xl">
          {([['all', 'Все курсы'], ['mine', 'Мои курсы']] as const).map(([id, l]) => (
            <button key={id} onClick={() => setTab(id)} className={`px-4 py-2 rounded-lg text-[13px] font-medium transition-all ${tab === id ? 'bg-surface text-text shadow-sm' : 'text-muted'}`}>{l}</button>
          ))}
        </div>
        <div className="relative flex-1 min-w-[200px] max-w-sm">
          <Search className="w-4 h-4 text-muted absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input value={q} onChange={e => setQ(e.target.value)} placeholder="Поиск курса или педагога" className="w-full pl-10 pr-4 py-2.5 bg-surface rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
        </div>
      </div>

      {list.length === 0 ? (
        <div className="card text-center py-16 text-sm text-muted">{tab === 'mine' ? 'Вы пока не записаны ни на один курс.' : 'Курсов пока нет.'}</div>
      ) : (
        <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {list.map(c => {
            const e = mine(c.id), p = progress(c), paid = isPaidCourse(c), st = paidState(e);
            return (
              <article key={c.id} onClick={() => setOpen(c)} className="card !p-0 overflow-hidden cursor-pointer group transition-transform duration-500 ease-[var(--ease-out-expo)] hover:-translate-y-1">
                <div className="relative">
                  <Cover c={c} className="w-full h-36" />
                  <button onClick={ev => { ev.stopPropagation(); setFavs(toggleFav(c.id)); }} className="absolute top-3 right-3 w-8 h-8 rounded-full bg-white/90 flex items-center justify-center" aria-label="В избранное">
                    <Star className={`w-4 h-4 ${favs.includes(c.id) ? 'fill-amber-400 text-amber-400' : 'text-neutral-500'}`} />
                  </button>
                  <span className={`absolute bottom-3 left-3 text-[11px] font-semibold px-2.5 py-1 rounded-full ${paid ? 'bg-brand-700 text-white' : 'bg-white/90 text-brand-800'}`}>{price(c)}</span>
                </div>
                <div className="p-5 space-y-3">
                  <div>
                    <h3 className="text-[15px] font-semibold leading-snug text-text line-clamp-2">{c.title}</h3>
                    <div className="text-xs text-muted mt-1">{c.teacherName}{c.tariffName ? ` · ${c.tariffName}` : ''}{c.groupName ? ` · ${c.groupName}` : ''}</div>
                  </div>
                  {e && p.total > 0 && (
                    <div>
                      <div className="h-1.5 rounded-full bg-black/[0.07] overflow-hidden"><div className="h-full bg-brand-600 rounded-full transition-all duration-700" style={{ width: `${p.pct}%` }} /></div>
                      <div className="text-[11px] text-muted mt-1.5">тема {p.done} из {p.total}</div>
                    </div>
                  )}
                  <div className="flex items-center justify-between text-xs">
                    <span className="text-muted flex items-center gap-1"><Users className="w-3.5 h-3.5" />{countOf(c.id)}</span>
                    {e && paid ? (
                      <span className={st === 'paid' ? 'text-brand-700 font-medium' : 'text-red-600 font-medium'}>{st === 'paid' ? `оплачено до ${fmtDate(e.paidUntil)}` : st === 'expired' ? 'оплата истекла' : 'не оплачено'}</span>
                    ) : e ? <span className="text-brand-700 font-medium">Вы записаны</span> : <span className="text-brand-700 font-medium">Подробнее</span>}
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      )}

      {open && (() => {
        const c = courses.find(x => x.id === open.id) || open, e = mine(c.id), p = progress(c), paid = isPaidCourse(c), st = paidState(e);
        return (
          <div className="fixed inset-0 z-[600] bg-black/45 flex items-end sm:items-center justify-center sm:p-6 animate-fade-in" onClick={() => setOpen(null)}>
            <div className="bg-surface w-full sm:max-w-2xl max-h-[92vh] overflow-y-auto rounded-t-3xl sm:rounded-3xl shadow-lg animate-reveal" onClick={ev => ev.stopPropagation()}>
              <div className="relative"><Cover c={c} className="w-full h-48" />
                <button onClick={() => setOpen(null)} className="absolute top-4 right-4 w-9 h-9 rounded-full bg-white/90 flex items-center justify-center"><X className="w-4 h-4" /></button></div>
              <div className="p-6 space-y-5">
                <div>
                  <h2 className="text-xl font-semibold tracking-tight text-text">{c.title}</h2>
                  <div className="text-sm text-muted mt-1">Преподаватель: {c.teacherName}{c.tariffName ? ` · Тариф: ${c.tariffName}` : ''}{c.groupName ? ` · Группа: ${c.groupName}` : ''}</div>
                </div>
                {c.description && <p className="text-sm text-neutral-700 leading-relaxed whitespace-pre-line">{c.description}</p>}
                {c.schedule && <div className="flex items-center gap-2 text-sm"><Clock className="w-4 h-4 text-muted" />{c.schedule}</div>}
                <div className="flex items-center justify-between rounded-2xl bg-background px-4 py-3">
                  <span className="text-sm text-muted">Стоимость</span><span className="font-semibold">{price(c)}</span>
                </div>
                {e && paid && (
                  <div className={`flex items-center justify-between rounded-2xl px-4 py-3 ${st === 'paid' ? 'bg-brand-50 text-brand-800' : 'bg-red-50 text-red-700'}`}>
                    <span className="text-sm font-medium">{st === 'paid' ? `Оплачено до ${fmtDate(e.paidUntil)}` : st === 'expired' ? `Оплата истекла ${fmtDate(e.paidUntil)}` : 'Не оплачено'}</span>
                    <button onClick={() => nav(`/payments?course=${c.id}`)} className="text-sm font-semibold underline underline-offset-2">Продлить обучение</button>
                  </div>
                )}
                {(c.topics?.length || 0) > 0 && (
                  <div className="space-y-2">
                    <div className="flex items-center justify-between"><h3 className="text-[15px] font-semibold">Темы курса</h3>{e && <span className="text-xs text-muted">тема {p.done} из {p.total}</span>}</div>
                    <ol className="space-y-1.5">
                      {c.topics!.map((t, i) => {
                        const done = e?.completedTopics?.includes(i);
                        return (
                          <li key={i}>
                            <button disabled={!e} onClick={() => tick(c, i)} className="w-full flex items-center gap-3 text-left rounded-xl px-3 py-2.5 hover:bg-black/[0.04] disabled:hover:bg-transparent transition-colors">
                              <span className={`w-5 h-5 rounded-full border flex items-center justify-center shrink-0 transition-colors ${done ? 'bg-brand-600 border-brand-600 text-white' : 'border-neutral-300'}`}>{done && <Check className="w-3 h-3" />}</span>
                              <span className={`text-sm ${done ? 'line-through text-muted' : 'text-text'}`}>{i + 1}. {t}</span>
                            </button>
                          </li>
                        );
                      })}
                    </ol>
                  </div>
                )}
                <div className="flex flex-wrap gap-3 pt-1">
                  {!e && !staff && <button onClick={() => enroll(c)} className="btn-primary flex-1"><Check className="w-4 h-4" />Записаться</button>}
                  {e && c.lessonLink && <a href={safeUrl(c.lessonLink)} target="_blank" rel="noreferrer" className="btn-primary flex-1"><Video className="w-4 h-4" />Продолжить</a>}
                  {e && paid && st !== 'paid' && <button onClick={() => nav(`/payments?course=${c.id}`)} className="btn-primary flex-1"><Wallet className="w-4 h-4" />Оплатить</button>}
                  {e && <button onClick={() => leave(c)} className="btn-secondary">Выйти из курса</button>}
                  {staff && <button onClick={() => remove(c)} className="btn-secondary !text-red-600"><Trash2 className="w-4 h-4" />Удалить</button>}
                </div>
              </div>
            </div>
          </div>
        );
      })()}

      {form && (
        <div className="fixed inset-0 z-[600] bg-black/45 flex items-end sm:items-center justify-center sm:p-6 animate-fade-in" onClick={() => setForm(null)}>
          <div className="bg-surface w-full sm:max-w-xl max-h-[92vh] overflow-y-auto rounded-t-3xl sm:rounded-3xl shadow-lg p-6 space-y-4 animate-reveal" onClick={ev => ev.stopPropagation()}>
            <div className="flex items-center justify-between"><h2 className="text-lg font-semibold">Новый курс</h2><button onClick={() => setForm(null)}><X className="w-5 h-5 text-muted" /></button></div>
            {([['title', 'Название курса'], ['schedule', 'Расписание (например: пн, ср 19:00)'], ['lessonLink', 'Ссылка на урок (Zoom / Meet)'], ['tariffName', 'Название тарифа (например: Базовый)'], ['groupName', 'Группа']] as const).map(([k, l]) => (
              <input key={k} value={(form as any)[k]} onChange={e => setForm({ ...form, [k]: e.target.value })} placeholder={l} className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            ))}
            <input type="number" min="0" value={form.price} onChange={e => setForm({ ...form, price: e.target.value })} placeholder="Цена за месяц, ₽ (0 — бесплатный)" className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <textarea value={form.description} onChange={e => setForm({ ...form, description: e.target.value })} rows={3} placeholder="Описание" className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <textarea value={form.topics} onChange={e => setForm({ ...form, topics: e.target.value })} rows={4} placeholder={'Темы курса — по одной в строке\nАлфавит\nМахраджи букв\nПравила чтения'} className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <label className="flex items-center gap-3 px-4 py-3 bg-background rounded-xl text-sm text-muted cursor-pointer">
              <ImagePlus className="w-4 h-4" />{cover ? cover.name : 'Обложка курса (фото)'}
              <input type="file" accept="image/*" className="hidden" onChange={e => setCover(e.target.files?.[0] || null)} />
            </label>
            <button onClick={save} disabled={!form.title.trim() || saving} className="btn-primary w-full">{saving && <Loader2 className="w-4 h-4 animate-spin" />}Создать курс</button>
          </div>
        </div>
      )}
    </div>
  );
};
