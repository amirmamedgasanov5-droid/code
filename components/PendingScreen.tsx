import React, { useState } from 'react';
import { motion } from 'motion/react';
import { Clock, XCircle, RefreshCw, LogOut } from 'lucide-react';
import { Logo } from './Logo';
import { User } from '../types';
import { groupLabel } from '../constants';

interface Props {
  user: User;
  onLogout: () => void;
  /** For accounts whose profile is not live-synced (SQUWIZ): re-read the status. */
  onRefresh?: () => Promise<void>;
}

export const PendingScreen: React.FC<Props> = ({ user, onLogout, onRefresh }) => {
  const rejected = user.status === 'rejected';
  const [busy, setBusy] = useState(false);
  const wants = user.requestedRole === 'teacher' ? 'Учитель' : 'Ученик';

  return (
    <div className="fixed inset-0 z-[400] bg-background flex items-center justify-center p-6">
      <motion.div
        initial={{ opacity: 0, y: 24, scale: 0.97 }}
        animate={{ opacity: 1, y: 0, scale: 1 }}
        transition={{ duration: 0.6, ease: [0.32, 0.72, 0, 1] }}
        className="w-full max-w-md bg-surface rounded-3xl shadow-md p-8 text-center space-y-6"
      >
        <Logo className="w-16 h-16 mx-auto" />
        <div className={`w-14 h-14 rounded-full mx-auto flex items-center justify-center ${rejected ? 'bg-red-50 text-red-600' : 'bg-brand-50 text-brand-700'}`}>
          {rejected ? <XCircle className="w-7 h-7" /> : <Clock className="w-7 h-7" />}
        </div>
        <div className="space-y-2">
          <h1 className="text-xl font-semibold tracking-tight text-text">
            {rejected ? 'Заявка отклонена' : 'Заявка отправлена'}
          </h1>
          <p className="text-sm text-muted leading-relaxed">
            {rejected
              ? 'Администратор не подтвердил регистрацию. Если это ошибка, свяжитесь с администрацией медресе.'
              : 'Администратор проверит заявку и откроет доступ. Эта страница обновится сама, когда решение будет принято.'}
          </p>
        </div>
        <div className="rounded-2xl bg-background px-4 py-3 text-left text-[13px] space-y-1">
          <div className="flex justify-between"><span className="text-muted">Имя</span><span className="font-medium text-text">{user.name}</span></div>
          <div className="flex justify-between"><span className="text-muted">Роль</span><span className="font-medium text-text">{wants}</span></div>
          {user.group && <div className="flex justify-between"><span className="text-muted">Класс</span><span className="font-medium text-text">{groupLabel(user.group)}</span></div>}
          <div className="flex justify-between"><span className="text-muted">Почта</span><span className="font-medium text-text truncate ml-4">{user.email}</span></div>
        </div>
        <div className="flex gap-3">
          {onRefresh && !rejected && (
            <button
              onClick={async () => { setBusy(true); try { await onRefresh(); } finally { setBusy(false); } }}
              disabled={busy}
              className="btn-secondary flex-1"
            >
              <RefreshCw className={`w-4 h-4 ${busy ? 'animate-spin' : ''}`} />
              Проверить
            </button>
          )}
          <button onClick={onLogout} className="btn-primary flex-1">
            <LogOut className="w-4 h-4" />
            Выйти
          </button>
        </div>
      </motion.div>
    </div>
  );
};
