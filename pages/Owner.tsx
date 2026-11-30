import { safeUrl } from '../src/utils/url';
import React, { useEffect, useMemo, useState } from 'react';
import { Users, Wallet, Clock, AlertCircle, Check, X, Copy, Bell, Loader2, Save } from 'lucide-react';
import { addDoc, collection, doc, getDocs, onSnapshot, query, setDoc, updateDoc, where } from 'firebase/firestore';
import { db } from '../firebase';
import { CourseEnrollment, ExtraCourse, Payment, PaymentSettings, User } from '../types';
import { addMonthsISO, fmtDate, isPaidCourse, paidState } from '../src/utils/courses';
import { isAdminUser } from '../src/utils/roles';
import { GROUPS, groupLabel } from '../constants';
import { Toast, ToastType } from '../components/Toast';
import { DEFAULT_PAYMENT_SETTINGS, monthKey, monthLabel, shiftMonth } from '../src/utils/payments';

type Tab = 'receipts' | 'debtors' | 'courses' | 'all' | 'settings';

export const Owner: React.FC<{ user: User }> = ({ user }) => {
  const [users, setUsers] = useState<User[]>([]);
  const [payments, setPayments] = useState<Payment[]>([]);
  const [courses, setCourses] = useState<ExtraCourse[]>([]);
  const [enrolls, setEnrolls] = useState<CourseEnrollment[]>([]);
  const [settings, setSettings] = useState<PaymentSettings>(DEFAULT_PAYMENT_SETTINGS);
  const [draft, setDraft] = useState<PaymentSettings>(DEFAULT_PAYMENT_SETTINGS);
  const [tab, setTab] = useState<Tab>('receipts');
  const [month, setMonth] = useState(monthKey());
  const [group, setGroup] = useState<'all' | 'sisters' | 'brothers'>('all');
  const [receipt, setReceipt] = useState<{ p: Payment; data: string | null } | null>(null);
  const [saving, setSaving] = useState(false);
  const [toast, setToast] = useState({ visible: false, message: '', type: 'success' as ToastType });
  const notify = (message: string, type: ToastType = 'success') => setToast({ visible: true, message, type });

  useEffect(() => onSnapshot(collection(db, 'users'), s => setUsers(s.docs.map(d => ({ ...d.data(), uid: d.id } as User))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'payments'), s => setPayments(s.docs.map(d => ({ ...d.data(), id: d.id } as Payment)).sort((a, b) => b.createdAt.localeCompare(a.createdAt))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'extra_courses'), s => setCourses(s.docs.map(d => ({ ...d.data(), id: d.id } as ExtraCourse))), () => {}), []);
  useEffect(() => onSnapshot(collection(db, 'course_enrollments'), s => setEnrolls(s.docs.map(d => ({ ...d.data(), id: d.id } as CourseEnrollment))), () => {}), []);
  useEffect(() => onSnapshot(doc(db, 'school_settings', 'payments'), s => {
    const v = { ...DEFAULT_PAYMENT_SETTINGS, ...(s.exists() ? (s.data() as PaymentSettings) : {}) };
    setSettings(v); setDraft(v);
  }, () => {}), []);

  const students = useMemo(
    () => users.filter(u => u.role === 'student' && !isAdminUser(u) && u.status !== 'pending' && u.status !== 'rejected')
      .filter(u => group === 'all' || u.group === group),
    [users, group]
  );
  const paidSet = useMemo(() => new Set(payments.filter(p => p.month === month && p.status === 'confirmed').map(p => p.studentUid)), [payments, month]);
  const pendingSet = useMemo(() => new Set(payments.filter(p => p.month === month && p.status === 'pending').map(p => p.studentUid)), [payments, month]);
  const debtors = students.filter(u => !paidSet.has(u.uid));
  const toReview = payments.filter(p => p.status === 'pending' && (group === 'all' || p.group === group));
  const income = payments.filter(p => p.month === month && p.status === 'confirmed' && (group === 'all' || p.group === group)).reduce((s, p) => s + (p.amount || 0), 0);

  const openReceipt = (p: Payment) => setReceipt({ p, data: p.receiptUrl || '' });

  const tell = (userId: string, title: string, message: string, type: 'info' | 'success' | 'warning') =>
    addDoc(collection(db, 'notifications'), { userId, title, message, type, read: false, createdAt: new Date().toISOString() }).catch(() => {});

  const confirm = async (p: Payment) => {
    await updateDoc(doc(db, 'payments', p.id), { status: 'confirmed', reviewedAt: new Date().toISOString() });
    let until = '';
    if (p.courseId) {
      // a course payment extends "paid until" of the student's enrollment
      const snap = await getDocs(query(collection(db, 'course_enrollments'), where('studentId', '==', p.studentUid)));
      const en = snap.docs.find(d => d.data().courseId === p.courseId);
      if (en) { until = addMonthsISO(en.data().paidUntil, p.months || 1); await updateDoc(doc(db, 'course_enrollments', en.id), { paidUntil: until }); }
    }
    await tell(p.studentUid, 'Оплата подтверждена', p.courseId ? `Курс «${p.courseTitle}» оплачен${until ? ` до ${fmtDate(until)}` : ''}. Спасибо!` : `Оплата за ${monthLabel(p.month)} принята. Спасибо!`, 'success');
    setReceipt(null); notify(`Принято: ${p.studentName}`);
  };
  const reject = async (p: Payment) => {
    const reason = window.prompt('Причина отказа (увидит ученик):', 'Чек нечитаем или сумма не совпадает');
    if (reason === null) return;
    await updateDoc(doc(db, 'payments', p.id), { status: 'rejected', rejectReason: reason, reviewedAt: new Date().toISOString() });
    await tell(p.studentUid, 'Чек отклонён', `${p.courseTitle ? `Курс «${p.courseTitle}»` : `Оплата за ${monthLabel(p.month)}`}: ${reason}. Отправьте чек ещё раз.`, 'warning');
    setReceipt(null); notify('Чек отклонён');
  };

  const reminderText = (u: User) =>
    `Ассаляму алейкум, ${u.firstName || u.name}! Напоминаем об оплате за ${monthLabel(month)}${settings.price ? ` — ${settings.price} ${settings.currency}` : ''}.` +
    (settings.cardNumber ? ` Карта: ${settings.cardNumber}${settings.holder ? ` (${settings.holder})` : ''}.` : '') +
    ' После оплаты загрузите чек в разделе «Оплата» на платформе.';

  const remind = async (u: User) => {
    await tell(u.uid, 'Напоминание об оплате', `Оплата за ${monthLabel(month)}${settings.price ? ` — ${settings.price} ${settings.currency}` : ''}. Загрузите чек в разделе «Оплата».`, 'warning');
    notify(`Напоминание отправлено: ${u.name}`);
  };
  const remindAll = async () => {
    await Promise.all(debtors.filter(u => !pendingSet.has(u.uid)).map(u => tell(u.uid, 'Напоминание об оплате', `Оплата за ${monthLabel(month)}${settings.price ? ` — ${settings.price} ${settings.currency}` : ''}. Загрузите чек в разделе «Оплата».`, 'warning')));
    notify('Напоминания отправлены');
  };

  const saveSettings = async () => {
    setSaving(true);
    try { await setDoc(doc(db, 'school_settings', 'payments'), { ...draft, price: Number(draft.price) || 0 }, { merge: true }); notify('Настройки сохранены'); }
    catch { notify('Не удалось сохранить', 'error'); }
    finally { setSaving(false); }
  };

  const tabs: { id: Tab; label: string; n?: number }[] = [
    { id: 'receipts', label: 'Чеки', n: toReview.length },
    { id: 'debtors', label: 'Должники', n: debtors.length },
    { id: 'courses', label: 'Курсы' },
    { id: 'all', label: 'Платежи' },
    { id: 'settings', label: 'Реквизиты и тариф' },
  ];

  const Stat = ({ icon: I, label, value }: { icon: React.ElementType; label: string; value: React.ReactNode }) => (
    <div className="card flex items-center gap-4">
      <div className="w-11 h-11 rounded-2xl bg-brand-50 text-brand-700 flex items-center justify-center shrink-0"><I className="w-5 h-5" /></div>
      <div><div className="text-2xl font-semibold tracking-tight tabular-nums">{value}</div><div className="text-xs text-muted">{label}</div></div>
    </div>
  );

  return (
    <div className="max-w-5xl mx-auto space-y-6 pb-16">
      <Toast isVisible={toast.visible} message={toast.message} type={toast.type} onClose={() => setToast({ ...toast, visible: false })} />
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <div className="text-xs text-muted">Только владелец</div>
          <h1 className="text-2xl font-semibold tracking-tight text-text">Консоль владельца</h1>
        </div>
        <div className="flex items-center gap-2">
          <div className="flex items-center rounded-xl bg-surface border border-border">
            <button onClick={() => setMonth(shiftMonth(month, -1))} className="px-3 py-2 text-muted hover:text-text">‹</button>
            <span className="px-2 text-sm font-medium capitalize min-w-[8.5rem] text-center">{monthLabel(month)}</span>
            <button onClick={() => setMonth(shiftMonth(month, 1))} className="px-3 py-2 text-muted hover:text-text">›</button>
          </div>
          <select value={group} onChange={e => setGroup(e.target.value as any)} className="bg-surface border border-border rounded-xl px-3 py-2 text-sm outline-none">
            <option value="all">Все классы</option>
            {GROUPS.map(g => <option key={g.id} value={g.id}>{g.label}</option>)}
          </select>
        </div>
      </header>

      <div className="grid grid-cols-2 lg:grid-cols-4 gap-3">
        <Stat icon={Users} label="Учеников" value={students.length} />
        <Stat icon={Wallet} label="Оплатили" value={`${students.length - debtors.length} из ${students.length}`} />
        <Stat icon={Clock} label="Чеков на проверке" value={toReview.length} />
        <Stat icon={AlertCircle} label={`Поступило · ${settings.currency}`} value={income} />
      </div>

      <div className="flex gap-1 p-1 bg-black/[0.05] rounded-xl w-fit max-w-full overflow-x-auto">
        {tabs.map(t => (
          <button key={t.id} onClick={() => setTab(t.id)} className={`px-4 py-2 rounded-lg text-[13px] font-medium whitespace-nowrap transition-all ${tab === t.id ? 'bg-surface text-text shadow-sm' : 'text-muted hover:text-text'}`}>
            {t.label}{t.n ? <span className="ml-1.5 text-[11px] bg-brand-600 text-white rounded-full px-1.5 py-0.5">{t.n}</span> : null}
          </button>
        ))}
      </div>

      {tab === 'receipts' && (
        <div className="card !p-0 divide-y divide-border overflow-hidden">
          {toReview.length === 0 && <div className="p-10 text-center text-sm text-muted">Новых чеков нет.</div>}
          {toReview.map(p => (
            <div key={p.id} className="px-5 py-3.5 flex items-center justify-between gap-3">
              <div className="min-w-0">
                <div className="text-sm font-medium text-text truncate">{p.studentName}</div>
                <div className="text-[11px] text-muted">{groupLabel(p.group)} · {p.courseTitle ? `курс «${p.courseTitle}», ${p.months || 1} мес.` : `за ${monthLabel(p.month)}`} · {new Date(p.createdAt).toLocaleDateString('ru-RU')}{p.comment ? ` · ${p.comment}` : ''}</div>
              </div>
              <button onClick={() => openReceipt(p)} className="btn-primary !px-4">Проверить чек</button>
            </div>
          ))}
        </div>
      )}

      {tab === 'debtors' && (
        <div className="space-y-3">
          {debtors.length > 0 && <div className="flex justify-end"><button onClick={remindAll} className="btn-secondary"><Bell className="w-4 h-4" />Напомнить всем</button></div>}
          <div className="card !p-0 divide-y divide-border overflow-hidden">
            {debtors.length === 0 && <div className="p-10 text-center text-sm text-muted">Все оплатили за {monthLabel(month)} 🎉</div>}
            {debtors.map(u => (
              <div key={u.uid} className="px-5 py-3.5 flex flex-wrap items-center justify-between gap-3">
                <div className="min-w-0">
                  <div className="text-sm font-medium text-text truncate">{u.name}</div>
                  <div className="text-[11px] text-muted">{groupLabel(u.group) || u.className || ''} · {u.email}</div>
                </div>
                <div className="flex items-center gap-2">
                  {pendingSet.has(u.uid) ? <span className="text-xs px-2.5 py-1 rounded-full bg-amber-50 text-amber-700">Чек на проверке</span> : (
                    <>
                      <button onClick={() => navigator.clipboard?.writeText(reminderText(u)).then(() => notify('Текст скопирован — вставьте в Telegram'))} className="btn-secondary !px-3"><Copy className="w-4 h-4" />Текст</button>
                      <button onClick={() => remind(u)} className="btn-primary !px-3"><Bell className="w-4 h-4" />Напомнить</button>
                    </>
                  )}
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {tab === 'courses' && (
        <div className="card !p-0 divide-y divide-border overflow-hidden">
          {(() => {
            const rows = enrolls
              .map(e => ({ e, c: courses.find(c => c.id === e.courseId) }))
              .filter((x): x is { e: CourseEnrollment; c: ExtraCourse } => !!x.c && isPaidCourse(x.c))
              .filter(x => group === 'all' || users.find(u => u.uid === x.e.studentId)?.group === group)
              .sort((a, b) => Number(paidState(a.e) === 'paid') - Number(paidState(b.e) === 'paid'));
            if (!rows.length) return <div className="p-10 text-center text-sm text-muted">Нет учеников на платных курсах.</div>;
            return rows.map(({ e, c }) => {
              const st = paidState(e);
              return (
                <div key={e.id} className="px-5 py-3.5 flex flex-wrap items-center justify-between gap-3">
                  <div className="min-w-0">
                    <div className="text-sm font-medium text-text truncate">{e.studentName}</div>
                    <div className="text-[11px] text-muted">{c.title}{c.tariffName ? ` · ${c.tariffName}` : ''} · {c.price} {settings.currency}/мес</div>
                  </div>
                  <div className="flex items-center gap-3">
                    <span className={`text-xs font-medium px-2.5 py-1 rounded-full ${st === 'paid' ? 'bg-brand-50 text-brand-700' : 'bg-red-50 text-red-600'}`}>{st === 'paid' ? `до ${fmtDate(e.paidUntil)}` : st === 'expired' ? `истекло ${fmtDate(e.paidUntil)}` : 'не оплачено'}</span>
                    {st !== 'paid' && <button onClick={async () => { await tell(e.studentId || e.studentUid, 'Напоминание об оплате', `Продлите обучение на курсе «${c.title}» в разделе «Оплата».`, 'warning'); notify(`Напоминание отправлено: ${e.studentName}`); }} className="btn-secondary !px-3"><Bell className="w-4 h-4" />Напомнить</button>}
                  </div>
                </div>
              );
            });
          })()}
        </div>
      )}

      {tab === 'all' && (
        <div className="card !p-0 divide-y divide-border overflow-hidden">
          {payments.filter(p => p.month === month && (group === 'all' || p.group === group)).length === 0 && <div className="p-10 text-center text-sm text-muted">Платежей за этот месяц нет.</div>}
          {payments.filter(p => p.month === month && (group === 'all' || p.group === group)).map(p => (
            <div key={p.id} className="px-5 py-3.5 flex items-center justify-between gap-3">
              <div><div className="text-sm font-medium text-text">{p.studentName}</div><div className="text-[11px] text-muted">{groupLabel(p.group)} · {new Date(p.createdAt).toLocaleDateString('ru-RU')}</div></div>
              <div className="flex items-center gap-3">
                <span className="text-sm tabular-nums">{p.amount ? `${p.amount} ${settings.currency}` : ''}</span>
                <span className={`text-xs font-medium px-2.5 py-1 rounded-full ${p.status === 'confirmed' ? 'bg-brand-50 text-brand-700' : p.status === 'pending' ? 'bg-amber-50 text-amber-700' : 'bg-red-50 text-red-600'}`}>
                  {p.status === 'confirmed' ? 'Оплачено' : p.status === 'pending' ? 'Проверяется' : 'Отклонено'}
                </span>
                {p.status !== 'confirmed' && <button onClick={() => openReceipt(p)} className="text-xs text-brand-700 font-medium">Чек</button>}
              </div>
            </div>
          ))}
        </div>
      )}

      {tab === 'settings' && (
        <div className="card space-y-4 max-w-xl">
          <div className="grid grid-cols-3 gap-3">
            <label className="col-span-2 text-xs text-muted space-y-1">Цена за месяц
              <input type="number" value={draft.price || ''} onChange={e => setDraft({ ...draft, price: Number(e.target.value) })} className="w-full px-4 py-3 bg-background rounded-xl text-sm text-text outline-none focus:ring-2 focus:ring-brand-500/30" /></label>
            <label className="text-xs text-muted space-y-1">Валюта
              <input value={draft.currency} onChange={e => setDraft({ ...draft, currency: e.target.value })} className="w-full px-4 py-3 bg-background rounded-xl text-sm text-text outline-none focus:ring-2 focus:ring-brand-500/30" /></label>
          </div>
          {([['bank', 'Банк'], ['cardNumber', 'Номер карты'], ['holder', 'Получатель (имя на карте)']] as const).map(([k, l]) => (
            <label key={k} className="block text-xs text-muted space-y-1">{l}
              <input value={(draft as any)[k] || ''} onChange={e => setDraft({ ...draft, [k]: e.target.value })} className="w-full px-4 py-3 bg-background rounded-xl text-sm text-text outline-none focus:ring-2 focus:ring-brand-500/30" /></label>
          ))}
          <label className="block text-xs text-muted space-y-1">Примечание для учеников
            <textarea value={draft.note || ''} onChange={e => setDraft({ ...draft, note: e.target.value })} rows={3} className="w-full px-4 py-3 bg-background rounded-xl text-sm text-text outline-none focus:ring-2 focus:ring-brand-500/30" /></label>
          <button onClick={saveSettings} disabled={saving} className="btn-primary w-full">{saving ? <Loader2 className="w-4 h-4 animate-spin" /> : <Save className="w-4 h-4" />}Сохранить</button>
        </div>
      )}

      {receipt && (
        <div className="fixed inset-0 z-[600] bg-black/50 flex items-center justify-center p-4 animate-fade-in" onClick={() => setReceipt(null)}>
          <div className="bg-surface rounded-3xl shadow-lg w-full max-w-lg max-h-[92vh] overflow-y-auto p-6 space-y-4 animate-reveal" onClick={e => e.stopPropagation()}>
            <div className="flex items-start justify-between gap-3">
              <div><div className="text-base font-semibold text-text">{receipt.p.studentName}</div><div className="text-xs text-muted">{groupLabel(receipt.p.group)} · за {monthLabel(receipt.p.month)}</div></div>
              <button onClick={() => setReceipt(null)} className="p-1 text-muted hover:text-text"><X className="w-5 h-5" /></button>
            </div>
            {receipt.data === null ? <div className="py-16 flex justify-center"><Loader2 className="w-6 h-6 animate-spin text-muted" /></div>
              : receipt.data ? <a href={safeUrl(receipt.data)} target="_blank" rel="noreferrer"><img src={safeUrl(receipt.data)} alt="Чек" className="w-full rounded-2xl bg-background" /></a>
              : <div className="py-10 text-center text-sm text-muted">Фото чека не найдено.</div>}
            {receipt.p.comment && <p className="text-sm text-muted">Комментарий: {receipt.p.comment}</p>}
            {receipt.p.status !== 'confirmed' && (
              <div className="flex gap-3">
                <button onClick={() => reject(receipt.p)} className="btn-secondary flex-1"><X className="w-4 h-4" />Отклонить</button>
                <button onClick={() => confirm(receipt.p)} className="btn-primary flex-1"><Check className="w-4 h-4" />Подтвердить</button>
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
};
