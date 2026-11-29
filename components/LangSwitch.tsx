import React, { useEffect, useRef, useState } from 'react';
import { Globe, Check, ChevronDown } from 'lucide-react';
import { getUiLang, onUiLangChange, setUiLang, UiLang } from '../src/utils/uiLang';

const LANGS: { id: UiLang; short: string; name: string }[] = [
  { id: 'ru', short: 'RU', name: 'Русский' },
  { id: 'az', short: 'AZ', name: 'Azərbaycan' },
];

/** Interface language selector (top bar / sign-in). */
export const LangSwitch: React.FC<{ className?: string }> = ({ className = '' }) => {
  const [lang, setLang] = useState<UiLang>(getUiLang());
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);
  useEffect(() => onUiLangChange(() => setLang(getUiLang())), []);
  useEffect(() => {
    if (!open) return;
    const h = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    document.addEventListener('mousedown', h);
    return () => document.removeEventListener('mousedown', h);
  }, [open]);
  const cur = LANGS.find(l => l.id === lang)!;
  return (
    <div ref={ref} data-no-translate className={`relative ${className}`}>
      <button
        type="button"
        onClick={() => setOpen(o => !o)}
        aria-label="Language"
        className="flex items-center gap-1.5 h-10 px-3 rounded-full text-text text-[13px] font-semibold hover:bg-black/5 transition-colors"
      >
        <Globe className="w-[17px] h-[17px]" />
        {cur.short}
        <ChevronDown className={`w-3.5 h-3.5 text-muted transition-transform duration-300 ${open ? 'rotate-180' : ''}`} />
      </button>
      {open && (
        <div className="absolute right-0 top-12 w-44 bg-surface rounded-2xl shadow-lg border border-border p-1.5 z-[400] animate-reveal origin-top-right">
          {LANGS.map(l => (
            <button
              key={l.id}
              type="button"
              onClick={() => { setUiLang(l.id); setOpen(false); }}
              className="w-full flex items-center justify-between px-3 py-2.5 rounded-xl text-sm text-text hover:bg-black/5 transition-colors"
            >
              <span className={lang === l.id ? 'font-semibold' : ''}>{l.name}</span>
              {lang === l.id && <Check className="w-4 h-4 text-brand-600" />}
            </button>
          ))}
        </div>
      )}
    </div>
  );
};
