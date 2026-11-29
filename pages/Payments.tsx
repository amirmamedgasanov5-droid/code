import React, { useEffect, useMemo, useRef, useState } from 'react';
import { Copy, Upload, CheckCircle2, Clock, XCircle, Loader2, ImagePlus } from 'lucide-react';
import { addDoc, collection, doc, onSnapshot, query, where } from 'firebase/firestore';
import { db } from '../firebase';
import { Payment, PaymentSettings, User } from '../types';
import { Toast, ToastType } from '../components/Toast';
import { uploadImageToImgBB } from '../src/utils/imgbb';
import { DEFAULT_PAYMENT_SETTINGS, compressImage, monthKey, monthLabel, shiftMonth } from '../src/utils/payments';

const STATUS: Record<Payment['status'], { label: string; cls: string; Icon: React.ElementType }> = {
  pending: { label: 'Проверяется', cls: 'bg-amber-50 text-amber-700', Icon: Clock },
  confirmed: { label: 'Оплачено', cls: 'bg-brand-50 text-brand-700', Icon: CheckCircle2 },
  rejected: { label: 'Отклонено', cls: 'bg-red-50 text-red-600', Icon: XCircle },
};

export const Payments: React.FC<{ user: User }> = ({ user }) => {
  const [settings, setSettings] = useState<PaymentSettings>(DEFAULT_PAYMENT_SETTINGS);
  const [payments, setPayments] = useState<Payment[]>([]);
  const [month, setMonth] = useState(monthKey());
  const [file, setFile] = useState<File | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [comment, setComment] = useState('');
  const [busy, setBusy] = useState(false);
  const [toast, setToast] = useState({ visible: false, message: '', type: 'success' as ToastType });
  const input = useRef<HTMLInputElement>(null);
  const notify = (message: string, type: ToastType = 'success') => setToast({ visible: true, message, type });

  useEffect(() => onSnapshot(doc(db, 'school_settings', 'payments'), s => s.exists() && setSettings({ ...DEFAULT_PAYMENT_SETTINGS, ...(s.data() as PaymentSettings) }), () => {}), []);
  useEffect(() => onSnapshot(
    query(collection(db, 'payments'), where('studentUid', '==', user.uid)),
    s => setPayments(s.docs.map(d => ({ ...d.data(), id: d.id } as Payment)).sort((a, b) => b.createdAt.localeCompare(a.createdAt))),
    () => {}
  ), [user.uid]);

  const cur = monthKey();
  const months = [shiftMonth(cur, -1), cur, shiftMonth(cur, 1)];
  const byMonth = useMemo(() => {
    const m: Record<string, Payment | undefined> = {};
    payments.forEach(p => { if (!m[p.month] || p.status === 'confirmed' || (p.status === 'pending' && m[p.month]!.status === 'rejected')) m[p.month] = p; });
    return m;
  }, [payments]);
  const current = byMonth[cur];
  const selected = byMonth[month];
  const locked = !!selected && selected.status !== 'rejected';

  const pick = (f: File | null) => {
    setFile(f);
    setPreview(f ? URL.createObjectURL(f) : null);
  };

  const copy = (text: string) => navigator.clipboard?.writeText(text).then(() => notify('Скопировано'), () => {});

  const submit = async () => {
    if (!file || busy) return;
    setBusy(true);
    try {
      // The receipt is hosted on ImgBB (like the other photos on the platform); only the link is stored.
      const small = await compressImage(file);
      const blob = await (await fetch(small)).blob();
      const receiptUrl = await uploadImageToImgBB(new File([blob], 'receipt.jpg', { type: 'image/jpeg' }));
      await addDoc(collection(db, 'payments'), {
        studentUid: user.uid,
        studentName: user.name,
        ...(user.group ? { group: user.group } : {}),
        month,
        receiptUrl,
        amount: settings.price || 0,
        status: 'pending',
        comment: comment.trim(),
        createdAt: new Date().toISOString(),
      });
      pick(null); setComment('');
      notify('Чек отправлен. Администратор проверит оплату.');
    } catch (e: any) {
      notify(e?.message || 'Не удалось отправить чек', 'error');
    } finally { setBusy(false); }
  };

  const hasDetails = settings.cardNumber || settings.note;

  return (
    <div className="max-w-3xl mx-auto space-y-6 pb-16">
      <Toast isVisible={toast.visible} message={toast.message} type={toast.type} onClose={() => setToast({ ...toast, visible: false })} />
      <header>
        <div className="text-xs text-muted">Обучение</div>
        <h1 className="text-2xl font-semibold tracking-tight text-text">Оплата</h1>
      </header>

      <section className="card space-y-1">
        <div className="text-xs text-muted">Текущий месяц · {monthLabel(cur)}</div>
        {current?.status === 'confirmed' ? (
          <div className="flex items-center gap-2 text-brand-700 font-semibold text-lg"><CheckCircle2 className="w-5 h-5" /> Оплачено</div>
        ) : current?.status === 'pending' ? (
          <div className="flex items-center gap-2 text-amber-700 font-semibold text-lg"><Clock className="w-5 h-5" /> Чек на проверке</div>
        ) : (
          <div className="text-lg font-semibold text-text">К оплате: {settings.price ? `${settings.price} ${settings.currency}` : '—'}</div>
        )}
      </section>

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
            {settings.price > 0 && <div className="flex justify-between"><span className="text-muted">Сумма за месяц</span><span className="font-semibold">{settings.price} {settings.currency}</span></div>}
            {settings.note && <p className="text-xs text-muted leading-relaxed pt-1">{settings.note}</p>}
          </div>
        ) : <p className="text-sm text-muted">Реквизиты ещё не добавлены администрацией.</p>}
      </section>

      <section className="card space-y-4">
        <h2 className="text-base font-semibold text-text">Отправить чек</h2>
        <div className="grid grid-cols-3 gap-2">
          {months.map(m => (
            <button key={m} onClick={() => setMonth(m)} className={`py-2.5 rounded-xl text-[13px] font-medium border transition-colors capitalize ${month === m ? 'bg-brand-600 text-white border-brand-600' : 'border-border text-muted hover:text-text'}`}>
              {monthLabel(m)}
            </button>
          ))}
        </div>

        {locked ? (
          <p className="text-sm text-muted">{selected!.status === 'confirmed' ? 'За этот месяц уже оплачено.' : 'Чек за этот месяц уже отправлен и проверяется.'}</p>
        ) : (
          <>
            {selected?.status === 'rejected' && <p className="text-sm text-red-600">Прошлый чек отклонён{selected.rejectReason ? `: ${selected.rejectReason}` : ''}. Отправьте новый.</p>}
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
              Отправить на проверку
            </button>
          </>
        )}
      </section>

      <section className="card !p-0 overflow-hidden">
        <div className="px-5 py-4 text-base font-semibold text-text">История</div>
        {payments.length === 0 && <div className="px-5 pb-6 text-sm text-muted">Платежей пока нет.</div>}
        <div className="divide-y divide-border">
          {payments.map(p => {
            const S = STATUS[p.status] || STATUS.pending;
            return (
              <div key={p.id} className="px-5 py-3.5 flex items-center justify-between gap-3">
                <div>
                  <div className="text-sm font-medium text-text capitalize">{monthLabel(p.month)}</div>
                  <div className="text-[11px] text-muted">{new Date(p.createdAt).toLocaleDateString('ru-RU')}{p.rejectReason ? ` · ${p.rejectReason}` : ''}</div>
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
