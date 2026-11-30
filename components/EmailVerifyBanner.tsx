import React, { useState } from 'react';
import { MailCheck } from 'lucide-react';
import { sendEmailVerification } from 'firebase/auth';
import { auth } from '../firebase';

/** The main administrator is recognised by a VERIFIED e-mail (see firestore.rules). */
export const EmailVerifyBanner: React.FC = () => {
  const [sent, setSent] = useState(false);
  const [busy, setBusy] = useState(false);
  const u = auth.currentUser;
  if (!u || u.emailVerified) return null;

  const send = async () => { setBusy(true); try { await sendEmailVerification(u); setSent(true); } catch { /* too many requests */ } finally { setBusy(false); } };
  const done = async () => { setBusy(true); try { await u.reload(); await u.getIdToken(true); window.location.reload(); } finally { setBusy(false); } };

  return (
    <div className="fixed bottom-20 lg:bottom-6 left-1/2 -translate-x-1/2 z-[900] w-[min(94vw,560px)] bg-surface rounded-2xl shadow-lg border border-border p-4 flex items-start gap-3 animate-reveal">
      <MailCheck className="w-5 h-5 text-brand-700 mt-0.5 shrink-0" />
      <div className="flex-1 text-sm">
        <div className="font-semibold text-text">Подтвердите почту администратора</div>
        <p className="text-muted text-xs mt-0.5 leading-relaxed">Права администратора работают только с подтверждённой почтой. {sent ? 'Письмо отправлено — откройте ссылку в нём и нажмите «Я подтвердил».' : ''}</p>
        <div className="flex gap-2 mt-3">
          <button onClick={send} disabled={busy} className="btn-secondary !h-9 !px-3 text-xs">Отправить письмо</button>
          <button onClick={done} disabled={busy} className="btn-primary !h-9 !px-3 text-xs">Я подтвердил</button>
        </div>
      </div>
    </div>
  );
};
