import { safeUrl } from '../src/utils/url';
import React, { useEffect, useMemo, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { Plus, Play, Lock, X, Loader2, Trash2 } from 'lucide-react';
import { addDoc, collection, deleteDoc, doc, onSnapshot } from 'firebase/firestore';
import { db } from '../firebase';
import { CourseEnrollment, ExtraCourse, LessonRecording, User } from '../types';
import { isStaffUser } from '../src/utils/roles';
import { Toast, ToastType } from '../components/Toast';
import { isPaidCourse, paidState } from '../src/utils/courses';

export const Recordings: React.FC<{ user: User }> = ({ user }) => {
  const nav = useNavigate();
  const staff = isStaffUser(user);
  const [recs, setRecs] = useState<LessonRecording[]>([]);
  const [courses, setCourses] = useState<ExtraCourse[]>([]);
  const [enrolls, setEnrolls] = useState<CourseEnrollment[]>([]);
  const [courseId, setCourseId] = useState('');
  const [form, setForm] = useState<{ title: string; courseId: string; url: string; date: string } | null>(null);
  const [saving, setSaving] = useState(false);
  const [toast, setToast] = useState({ visible: false, message: '', type: 'success' as ToastType });
  const notify = (message: string, type: ToastType = 'success') => setToast({ visible: true, message, type });

  useEffect(() => onSnapshot(collection(db, 'lesson_recordings'), s => setRecs(s.docs.map(d => ({ ...d.data(), id: d.id } as LessonRecording)).sort((a, b) => (b.date || '').localeCompare(a.date || ''))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'extra_courses'), s => setCourses(s.docs.map(d => ({ ...d.data(), id: d.id } as ExtraCourse))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'course_enrollments'), s => setEnrolls(s.docs.map(d => ({ ...d.data(), id: d.id } as CourseEnrollment)).filter(e => e.studentId === user.uid || e.studentUid === user.uid)), () => {}), [user.uid]);

  const visible = useMemo(() => recs.filter(r => {
    if (courseId && r.courseId !== courseId) return false;
    if (staff || !r.courseId) return true;
    return enrolls.some(e => e.courseId === r.courseId);
  }), [recs, enrolls, courseId, staff]);

  const lockedFor = (r: LessonRecording) => {
    if (staff || !r.courseId) return false;
    const c = courses.find(x => x.id === r.courseId);
    if (!isPaidCourse(c)) return false;
    return paidState(enrolls.find(e => e.courseId === r.courseId)) !== 'paid';
  };

  const myCourses = staff ? courses : courses.filter(c => enrolls.some(e => e.courseId === c.id));

  const save = async () => {
    if (!form || !form.title.trim() || !form.url.trim() || saving) return;
    setSaving(true);
    try {
      const c = courses.find(x => x.id === form.courseId);
      await addDoc(collection(db, 'lesson_recordings'), {
        title: form.title.trim(), url: form.url.trim(), date: form.date, teacherName: user.name, createdAt: new Date().toISOString(),
        ...(c ? { courseId: c.id, courseTitle: c.title } : {}),
      });
      setForm(null); notify('Запись добавлена');
    } catch { notify('Не удалось добавить запись', 'error'); } finally { setSaving(false); }
  };

  return (
    <div className="max-w-5xl mx-auto space-y-6 pb-16">
      <Toast isVisible={toast.visible} message={toast.message} type={toast.type} onClose={() => setToast({ ...toast, visible: false })} />
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <div className="text-xs text-muted">Обучение</div>
          <h1 className="text-2xl font-semibold tracking-tight text-text">Записи занятий</h1>
        </div>
        {staff && <button onClick={() => setForm({ title: '', courseId: '', url: '', date: new Date().toISOString().slice(0, 10) })} className="btn-primary"><Plus className="w-4 h-4" />Добавить запись</button>}
      </header>

      <div className="flex flex-wrap items-center gap-3">
        <select value={courseId} onChange={e => setCourseId(e.target.value)} className="bg-surface rounded-xl px-4 py-2.5 text-sm outline-none min-w-[220px]">
          <option value="">Все курсы</option>
          {myCourses.map(c => <option key={c.id} value={c.id}>{c.title}</option>)}
        </select>
        {courseId && <button onClick={() => setCourseId('')} className="btn-secondary !h-10">Сбросить</button>}
        <div className="ml-auto text-sm text-muted">Всего записей: <span className="font-semibold text-text">{visible.length}</span></div>
      </div>

      <div className="card !p-0 overflow-hidden divide-y divide-border">
        {visible.length === 0 && <div className="p-12 text-center text-sm text-muted">Записей пока нет.</div>}
        {visible.map((r, i) => {
          const locked = lockedFor(r);
          return (
            <div key={r.id} className="px-5 py-4 flex items-center gap-4">
              <div className="w-8 text-xs text-muted tabular-nums">{i + 1}</div>
              <div className="min-w-0 flex-1">
                <div className="text-sm font-medium text-text truncate">{r.title}</div>
                <div className="text-[11px] text-muted truncate">{r.courseTitle || 'Общее'}{r.teacherName ? ` · ${r.teacherName}` : ''} · {r.date ? new Date(r.date).toLocaleDateString('ru-RU') : ''}</div>
              </div>
              {locked ? (
                <button onClick={() => nav(`/payments?course=${r.courseId}`)} className="btn-secondary !px-4 text-brand-800"><Lock className="w-4 h-4" />Продлить обучение</button>
              ) : (
                <a href={safeUrl(r.url)} target="_blank" rel="noreferrer" className="btn-primary !px-4"><Play className="w-4 h-4" />Смотреть</a>
              )}
              {staff && <button onClick={async () => { if (window.confirm('Удалить запись?')) { await deleteDoc(doc(db, 'lesson_recordings', r.id)); notify('Запись удалена'); } }} className="text-muted hover:text-red-600 p-1"><Trash2 className="w-4 h-4" /></button>}
            </div>
          );
        })}
      </div>

      {form && (
        <div className="fixed inset-0 z-[600] bg-black/45 flex items-end sm:items-center justify-center sm:p-6 animate-fade-in" onClick={() => setForm(null)}>
          <div className="bg-surface w-full sm:max-w-md rounded-t-3xl sm:rounded-3xl shadow-lg p-6 space-y-4 animate-reveal" onClick={e => e.stopPropagation()}>
            <div className="flex items-center justify-between"><h2 className="text-lg font-semibold">Новая запись</h2><button onClick={() => setForm(null)}><X className="w-5 h-5 text-muted" /></button></div>
            <input value={form.title} onChange={e => setForm({ ...form, title: e.target.value })} placeholder="Название (например: Урок 5 — Махраджи)" className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <select value={form.courseId} onChange={e => setForm({ ...form, courseId: e.target.value })} className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none">
              <option value="">Без курса (для всех)</option>
              {courses.map(c => <option key={c.id} value={c.id}>{c.title}</option>)}
            </select>
            <input value={form.url} onChange={e => setForm({ ...form, url: e.target.value })} placeholder="Ссылка на видео (YouTube, Drive, Telegram…)" className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <input type="date" value={form.date} onChange={e => setForm({ ...form, date: e.target.value })} className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none" />
            <button onClick={save} disabled={!form.title.trim() || !form.url.trim() || saving} className="btn-primary w-full">{saving && <Loader2 className="w-4 h-4 animate-spin" />}Добавить</button>
          </div>
        </div>
      )}
    </div>
  );
};
