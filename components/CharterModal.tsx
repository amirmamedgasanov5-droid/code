import React from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { X, Check } from 'lucide-react';
import { CHARTER, CHARTER_TITLE, CHARTER_VERSION } from '../src/data/charter';

export const CharterContent: React.FC = () => (
  <div className="space-y-6">
    {CHARTER.map(s => (
      <section key={s.title} className="space-y-2">
        <h3 className="text-[15px] font-semibold text-text">{s.title}</h3>
        <ol className="space-y-2 list-decimal pl-5 marker:text-muted">
          {s.items.map((it, i) => <li key={i} className="text-sm text-neutral-700 leading-relaxed">{it}</li>)}
        </ol>
      </section>
    ))}
    <p className="text-xs text-muted pt-2">Редакция от {CHARTER_VERSION}</p>
  </div>
);

interface Props { open: boolean; onClose: () => void; onAccept?: () => void }

export const CharterModal: React.FC<Props> = ({ open, onClose, onAccept }) => (
  <AnimatePresence>
    {open && (
      <motion.div
        className="fixed inset-0 z-[3000] bg-black/45 flex items-end sm:items-center justify-center p-0 sm:p-6"
        initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }} transition={{ duration: 0.25 }}
        onClick={onClose}
      >
        <motion.div
          className="bg-surface w-full sm:max-w-2xl max-h-[92vh] rounded-t-3xl sm:rounded-3xl shadow-lg flex flex-col overflow-hidden"
          initial={{ y: 60, opacity: 0, scale: 0.98 }} animate={{ y: 0, opacity: 1, scale: 1 }} exit={{ y: 40, opacity: 0 }}
          transition={{ duration: 0.45, ease: [0.32, 0.72, 0, 1] }}
          onClick={e => e.stopPropagation()}
        >
          <div className="flex items-center justify-between px-6 py-4 border-b border-border">
            <h2 className="text-lg font-semibold tracking-tight text-text">{CHARTER_TITLE}</h2>
            <button onClick={onClose} className="p-1.5 text-muted hover:text-text" aria-label="Закрыть"><X className="w-5 h-5" /></button>
          </div>
          <div className="overflow-y-auto px-6 py-5 flex-1"><CharterContent /></div>
          <div className="px-6 py-4 border-t border-border flex gap-3">
            <button onClick={onClose} className="btn-secondary flex-1">Закрыть</button>
            {onAccept && <button onClick={() => { onAccept(); onClose(); }} className="btn-primary flex-1"><Check className="w-4 h-4" />Я согласен</button>}
          </div>
        </motion.div>
      </motion.div>
    )}
  </AnimatePresence>
);
