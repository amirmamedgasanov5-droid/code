import { safeUrl } from '../src/utils/url';
import React, { useEffect, useState } from 'react';
import { Video, Clock, MapPin } from 'lucide-react';
import { Lesson } from '../types';

const startMinutes = (time: string): number | null => {
  const m = (time || '').match(/(\d{1,2})[:.](\d{2})/);
  return m ? Number(m[1]) * 60 + Number(m[2]) : null;
};

const fmt = (mins: number) => {
  if (mins <= 0) return 'идёт сейчас';
  const h = Math.floor(mins / 60), m = mins % 60;
  return h > 0 ? `через ${h} ч ${m} мин` : `через ${m} мин`;
};

export const NextLessonCard: React.FC<{ lessons: Lesson[] }> = ({ lessons }) => {
  const [now, setNow] = useState(() => new Date());
  useEffect(() => { const t = setInterval(() => setNow(new Date()), 20000); return () => clearInterval(t); }, []);
  const cur = now.getHours() * 60 + now.getMinutes();

  const upcoming = lessons
    .map(l => ({ l, at: startMinutes(l.time) }))
    .filter((x): x is { l: Lesson; at: number } => x.at !== null)
    .sort((a, b) => a.at - b.at);
  // a lesson is "current" for 60 minutes after its start
  const next = upcoming.find(x => x.at + 60 > cur);
  const diff = next ? next.at - cur : 0;
  const live = !!next && diff <= 0;

  return (
    <div className="relative overflow-hidden rounded-3xl bg-brand-700 text-white p-6 flex flex-col justify-between min-h-[190px]">
      <img src="/logo.png" alt="" aria-hidden className="absolute -right-10 -bottom-10 w-56 h-56 object-contain opacity-[0.12] pointer-events-none select-none" />
      <div className="relative">
        <div className="inline-flex items-center gap-2 text-xs font-medium text-brand-100">
          {live ? <span className="w-2 h-2 rounded-full bg-red-400 shadow-[0_0_0_4px_rgba(248,113,113,0.25)]" /> : <Clock className="w-3.5 h-3.5" />}
          {next ? (live ? 'Урок идёт сейчас' : 'Ближайший урок') : 'Сегодня'}
        </div>
        {next ? (
          <>
            <div className="mt-3 text-2xl font-semibold tracking-tight leading-tight">{next.l.subject}</div>
            <div className="mt-1 text-sm text-brand-100">{next.l.teacherName}</div>
          </>
        ) : (
          <div className="mt-3 text-2xl font-semibold tracking-tight leading-tight">Уроков больше нет</div>
        )}
      </div>
      <div className="relative flex flex-wrap items-center justify-between gap-3 mt-5">
        {next ? (
          <>
            <div className="text-sm">
              <div className="font-semibold tabular-nums">{next.l.time}</div>
              <div className="text-brand-100 text-xs flex items-center gap-1.5">
                {fmt(diff)}{next.l.room ? <><span>·</span><MapPin className="w-3 h-3" />{next.l.room}</> : null}
              </div>
            </div>
            {next.l.lessonLink && (
              <a href={safeUrl(next.l.lessonLink)} target="_blank" rel="noreferrer" className="inline-flex items-center gap-2 bg-white text-brand-800 font-semibold text-sm rounded-xl px-5 h-11 hover:bg-brand-50 transition active:scale-95">
                <Video className="w-4 h-4" /> Войти в урок
              </a>
            )}
          </>
        ) : <div className="text-sm text-brand-100">Отдыхайте и повторяйте пройденное.</div>}
      </div>
    </div>
  );
};
