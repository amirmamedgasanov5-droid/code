import React from 'react';
import { Eye, LogOut } from 'lucide-react';
import { User } from '../types';
import { stopViewAs } from '../src/utils/viewAs';

export const ViewAsBanner: React.FC<{ target: User }> = ({ target }) => (
  <div className="fixed top-3 left-1/2 -translate-x-1/2 z-[1200] w-[min(94vw,520px)] bg-neutral-900 text-white rounded-2xl shadow-lg px-4 py-2.5 flex items-center gap-3 animate-reveal" data-no-translate>
    <Eye className="w-4 h-4 shrink-0 text-amber-300" />
    <div className="flex-1 min-w-0 text-[13px] leading-tight">
      <div className="font-semibold truncate">Вы вошли как: {target.name}</div>
      <div className="text-neutral-400 text-[11px]">Режим администратора · действия записываются в журнал</div>
    </div>
    <button onClick={stopViewAs} className="shrink-0 flex items-center gap-1.5 bg-white text-neutral-900 text-xs font-semibold rounded-xl px-3 h-9 hover:bg-neutral-100 transition active:scale-95">
      <LogOut className="w-3.5 h-3.5" />Вернуться
    </button>
  </div>
);
