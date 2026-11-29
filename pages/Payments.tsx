import React, { useEffect, useMemo, useRef, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import { Copy, Upload, CheckCircle2, Clock, XCircle, Loader2, ImagePlus } from 'lucide-react';
import { addDoc, collection, doc, onSnapshot, query, where } from 'firebase/firestore';
import { db } from '../firebase';
import { CourseEnrollment, ExtraCourse, Payment, PaymentSettings, User } from '../types';
import { Toast, ToastType } from '../components/Toast';
import { uploadImageToImgBB } from '../src/utils/imgbb';
import { DEFAULT_PAYMENT_SETTINGS, compressImage, monthKey, monthLabel, shiftMonth } from '../src/utils/payments';
import { fmtDate, isPaidCourse, paidState } from '../src/utils/courses';

const STATUS: Record<Payment['status'], { label: string; cls: string; Icon: React.ElementType }> = {
  pending: { label: 'Проверяется', cls: 'bg-amber-50 text-amber-700', Icon: Clock },
  confirmed: { label: 'Оплачено', cls: 'bg-brand-50 text-brand-700', Icon: CheckCircle2 },
  rejected: { label: 'Отклонено', cls: 'bg-red-50 text-red-600', Icon: XCircle },
};
const MONTH_OPTIONS = [1, 3, 6, 12];
const plural = (n: number) => (n === 1 ? 'месяц' : n < 5 ? 'месяца' : 'месяцев');

export const Payments: React.FC<{ user: User }> = ({ user }) => {
  const [params] = useSearchParams();
  const [settings, setSettings] = useState<PaymentSettings>(DEFAULT_PAYMENT_SETTINGS);
  const [payments, setPayments] = useState<Payment[]>([]);
  const [courses, setCourses] = useState<ExtraCourse[]>([]);
  const [enrolls, setEnrolls] = useState<CourseEnrollment[]>([]);
  const [target, setTarget] = useState<string>(params.get('course') || 'tuition');
  const [month, setMonth] = useState(monthKey());
  const [months, setMonths] = useState(1);
  const [file, setFile] = useState<File | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [comment, setComment] = useState('');
  const [busy, setBusy] = useState(false);
  const [toast, setToast] = useState({ visible: false, message: '', type: 'success' as ToastType });
  const input = useRef<HTMLInputElement>(null);
  const form = useRef<HTMLElement>(null);
  const notify = (message: string, type: ToastType = 'success') => setToast({ visible: true, message, type });

  useEffect(() => onSnapshot(doc(db, 'school_settings', 'payments'), s => s.exists() && setSettings({ ...DEFAULT_PAYMENT_SETTINGS, ...(s.data() as PaymentSettings) }), () => {}), []);
  useEffect(() => onSnapshot(
    query(collection(db, 'payments'), where('studentUid', '==', user.uid)),
    s => setPayments(s.docs.map(d => ({ ...d.data(), id: d.id } as Payment)).sort((a, b) => b.createdAt.localeCompare(a.createdAt))), () => {}
  ), [user.uid]);
  useEffect(() => onSnapshot(collection(db, 'extra_courses'), s => setCourses(s.docs.map(d => ({ ...d.data(), id: d.id } as ExtraCourse))), () => {}), []);
  useEffect(() => onSnapshot(
    query(collection(db, 'course_enrollments'), where('studentId', '==', user.uid)),
    s => setEnrolls(s.docs.map(d => ({ ...d.data(), id: d.id } as CourseEnrollment))), () => {}
  ), [user.uid]);

  const paidCourses = useMemo(() => enrolls.map(e => ({ e, c: courses.find(c => c.id === e.courseId) })).filter((x): x is { e: CourseEnrollment; c: ExtraCourse } => !!x.c && isPaidCourse(x.c)), [enrolls, courses]);
  const course = target === 'tuition' ? null : paidCourses.find(x => x.c.id === target)?.c || null;
  const enrollment = course ? paidCourses.find(x => x.c.id === course.id)!.e : null;

  const cur = monthKey();
  const monthsList = [shiftMonth(cur, -1), cur, shiftMonth(cur, 1)];
  const byMonth = useMemo(() => {
    const m: Record<string, Payment | undefined> = {};
    payments.filter(p => !p.courseId).forEach(p => { if (!m[p.month] || p.status === 'confirmed' || (p.status === 'pending' && m[p.month]!.status === 'rejected')) m[p.month] = p; });
    return m;
  }, [payments]);
  const current = byMonth[cur];
  const selected = byMonth[month];
  const locked = !course && !!selected && selected.status !== 'rejected';
  const amount = course ? (course.price || 0) * months : settings.price || 0;
  const pendingForCourse = course ? payments.find(p => p.courseId === course.id && p.status === 'pending') : null;

  const pick = (f: File | null) => { setFile(f); setPreview(f ? URL.createObjectURL(f) : null); };
  const copy = (text: string) => navigator.clipboard?.writeText(text).then(() => notify('Скопировано'), () => {});
  const choose = (id: string) => { setTarget(id); setTimeout(() => form.current?.scrollIntoView({ behavior: 'smooth', block: 'start' }), 50); };

  useEffect(() => { if (params.get('course')) setTimeout(() => form.current?.scrollIntoView({ behavior: 'smooth', block: 'start' }), 400); }, []);

  const submit = async () => {
    if (!file || busy) return;
    setBusy(true);
    try {
      const small = await compressImage(file);
      const blob = await (await fetch(small)).blob();
      const receiptUrl = await uploadImageToImgBB(new File([blob], 'receipt.jpg', { type: 'image/jpeg' }));
      await addDoc(collection(db, 'payments'), {
        studentUid: user.uid, studentName: user.name, ...(user.group ? { group: user.group } : {}),
        month: course ? cur : month, receiptUrl, amount, status: 'pending', comment: comment.trim(), createdAt: new Date().toISOString(),
        ...(course ? { courseId: course.id, courseTitle: course.title, months } : {}),
      });
      pick(null); setComment('');
      notify('Чек отправлен. Администратор проверит оплату.');
    } catch (e: any) { notify(e?.message || 'Не удалось отправить чек', 'error'); } finally { setBusy(false); }
  };

  const hasDetails = settings.cardNumber || settings.note;
  const label = (p: Payment) => p.courseTitle ? `${p.courseTitle} · ${p.months || 1} ${plural(p.months || 1)}` : monthLabel(p.month);

  return (
    <div className="max-w-3xl mx-auto space-y-6 pb-16">
      <Toast isVisible={toast.visible} message={toast.message} type={toast.type} onClose={() => setToast({ ...toast, visible: false })} />
      <header>
        <div className="text-xs text-muted">Обучение</div>
        <h1 className="text-2xl font-semibold tracking-tight text-text">Оплата</h1>
      </header>

      {paidCourses.length > 0 && (
        <section className="space-y-3">
          <h2 className="text-base font-semibold text-text">Мои курсы</h2>
          <div className="grid sm:grid-cols-2 gap-3">
            {paidCourses.map(({ e, c }) => {
              const st = paidState(e);
              return (
                <div key={c.id} className="card space-y-3">
                  <div className="flex items-start justify-between gap-3">
                    <div className="text-[15px] font-semibold leading-snug">{c.title}</div>
                    <span className="text-[11px] text-muted whitespace-nowrap">{c.tariffName || 'Тариф'}</span>
                  </div>
                  <div>
                    <div className="text-xs text-muted">{st === 'paid' ? 'оплачено до' : st === 'expired' ? 'оплата истекла' : 'не оплачено'}</div>
                    <div className={`text-lg font-semibold ${st === 'paid' ? 'text-brand-700' : 'text-red-600'}`}>{st === 'none' ? `${c.price} ₽ / мес` : fmtDate(e.paidUntil)}</div>
                  </div>
                  <button onClick={() => choose(c.id)} className={st === 'paid' ? 'btn-secondary w-full' : 'btn-primary w-full'}>Продлить обучение</button>
                </div>
              );
            })}
          </div>
        </section>
      )}

      {!course && (
        <section className="card space-y-1">
          <div className="text-xs text-muted">Общая оплата · {monthLabel(cur)}</div>
          {current?.status === 'confirmed' ? <div className="flex items-center gap-2 text-brand-700 font-semibold text-lg"><CheckCircle2 className="w-5 h-5" /> Оплачено</div>
            : current?.status === 'pending' ? <div className="flex items-center gap-2 text-amber-700 font-semibold text-lg"><Clock className="w-5 h-5" /> Чек на проверке</div>
            : <div className="text-lg font-semibold text-text">К оплате: {settings.price ? `${settings.price} ${settings.currency}` : '—'}</div>}
        </section>
      )}

      <section className="card space-y-4">
        <h2 className="text-base font-semibold text-text">Реквизиты</h2>
        {hasDetails ? (
          <div className="space-y-3 text-sm">
            {settings.bank && <div className="flex justify-between"><span className="text-muted">Банк</span><span className="font-medium">{settings.bank}</span></div>}
            {settings.cardNumber && (
              <div className="flex justify-between items-center gap-3">
                <span className="text-muted">Номер карты</span>
                <button onClick={() => copy(settings.cardNumber!)} className="font-medium tabular-nums flex items-center gap-2 hover:text-brand-700">{settings.cardNumber}<Copy className="w-4 h-4" /></button>
              </div>
            )}
            {settings.holder && <div className="flex justify-between"><span className="text-muted">Получатель</span><span className="font-medium">{settings.holder}</span></div>}
            {amount > 0 && <div className="flex justify-between"><span className="text-muted">К оплате</span><span className="font-semibold">{amount} {settings.currency}</span></div>}
            {settings.note && <p className="text-xs text-muted leading-relaxed pt-1">{settings.note}</p>}
          </div>
        ) : <p className="text-sm text-muted">Реквизиты ещё не добавлены администрацией.</p>}
      </section>

      <section ref={form} className="card space-y-4 scroll-mt-20">
        <h2 className="text-base font-semibold text-text">Отправить чек</h2>
        {paidCourses.length > 0 && (
          <select value={target} onChange={e => setTarget(e.target.value)} className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none">
            <option value="tuition">Общая оплата обучения</option>
            {paidCourses.map(({ c }) => <option key={c.id} value={c.id}>{c.title}</option>)}
          </select>
        )}

        {course ? (
          <div className="grid grid-cols-4 gap-2">
            {MONTH_OPTIONS.map(n => (
              <button key={n} onClick={() => setMonths(n)} className={`py-2.5 rounded-xl text-[13px] font-medium border transition-colors ${months === n ? 'bg-brand-600 text-white border-brand-600' : 'border-border text-muted hover:text-text'}`}>
                {n} {plural(n)}
              </button>
            ))}
          </div>
        ) : (
          <div className="grid grid-cols-3 gap-2">
            {monthsList.map(m => (
              <button key={m} onClick={() => setMonth(m)} className={`py-2.5 rounded-xl text-[13px] font-medium border transition-colors capitalize ${month === m ? 'bg-brand-600 text-white border-brand-600' : 'border-border text-muted hover:text-text'}`}>
                {monthLabel(m)}
              </button>
            ))}
          </div>
        )}

        {course && enrollment && <p className="text-xs text-muted">{enrollment.paidUntil ? `Сейчас оплачено до ${fmtDate(enrollment.paidUntil)}. Срок продлится после подтверждения чека.` : 'Срок обучения начнётся после подтверждения чека.'}</p>}

        {locked ? (
          <p className="text-sm text-muted">{selected!.status === 'confirmed' ? 'За этот месяц уже оплачено.' : 'Чек за этот месяц уже отправлен и проверяется.'}</p>
        ) : pendingForCourse ? (
          <p className="text-sm text-muted">Чек по этому курсу уже отправлен и проверяется.</p>
        ) : (
          <>
            {selected?.status === 'rejected' && !course && <p className="text-sm text-red-600">Прошлый чек отклонён{selected.rejectReason ? `: ${selected.rejectReason}` : ''}. Отправьте новый.</p>}
            <input ref={input} type="file" accept="image/*" className="hidden" onChange={e => pick(e.target.files?.[0] || null)} />
            {preview ? (
              <div className="relative">
                <img src={preview} alt="Чек" className="w-full max-h-80 object-contain rounded-2xl bg-background" />
                <button onClick={() => pick(null)} className="absolute top-2 right-2 bg-black/60 text-white rounded-full px-3 py-1 text-xs">Убрать</button>
              </div>
            ) : (
              <button onClick={() => input.current?.click()} className="w-full border-2 border-dashed border-border rounded-2xl py-10 flex flex-col items-center gap-2 text-muted hover:border-brand-400 hover:text-brand-700 transition-colors">
                <ImagePlus className="w-7 h-7" />
                <span className="text-sm font-medium">Загрузить фото или скриншот чека</span>
              </button>
            )}
            <input value={comment} onChange={e => setComment(e.target.value)} placeholder="Комментарий (необязательно)" className="w-full px-4 py-3 bg-background rounded-xl text-sm outline-none focus:ring-2 focus:ring-brand-500/30" />
            <button onClick={submit} disabled={!file || busy} className="btn-primary w-full">
              {busy ? <Loader2 className="w-4 h-4 animate-spin" /> : <Upload className="w-4 h-4" />}
              Отправить на проверку{amount > 0 ? ` · ${amount} ${settings.currency}` : ''}
            </button>
          </>
        )}
      </section>

      <section className="card !p-0 overflow-hidden">
        <div className="px-5 py-4 text-base font-semibold text-text">История платежей</div>
        {payments.length === 0 && <div className="px-5 pb-6 text-sm text-muted">Платежей пока нет.</div>}
        <div className="divide-y divide-border">
          {payments.map(p => {
            const S = STATUS[p.status] || STATUS.pending;
            return (
              <div key={p.id} className="px-5 py-3.5 flex items-center justify-between gap-3">
                <div>
                  <div className="text-sm font-medium text-text capitalize">{label(p)}</div>
                  <div className="text-[11px] text-muted">{new Date(p.createdAt).toLocaleDateString('ru-RU')}{p.amount ? ` · ${p.amount} ${settings.currency}` : ''}{p.rejectReason ? ` · ${p.rejectReason}` : ''}</div>
                </div>
                <span className={`inline-flex items-center gap-1.5 text-xs font-medium px-2.5 py-1 rounded-full ${S.cls}`}><S.Icon className="w-3.5 h-3.5" />{S.label}</span>
              </div>
            );
          })}
        </div>
      </section>
    </div>
  );
};
