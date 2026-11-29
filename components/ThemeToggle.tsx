import React, { useEffect, useState } from 'react';
import { Moon, Sun } from 'lucide-react';
import { motion, AnimatePresence } from 'motion/react';
import { getActiveTheme, getPersonalMode, setPersonalMode } from '../src/utils/theme';

/** Light / dark switch for the top bar. */
export const ThemeToggle: React.FC<{ className?: string }> = ({ className = '' }) => {
  const [dark, setDark] = useState(() => getActiveTheme() === 'dark' || getPersonalMode() === 'dark');
  useEffect(() => {
    const sync = () => setDark(getActiveTheme() === 'dark');
    window.addEventListener('ui-theme-applied', sync);
    return () => window.removeEventListener('ui-theme-applied', sync);
  }, []);
  return (
    <button
      type="button"
      onClick={() => setPersonalMode(dark ? 'light' : 'dark')}
      aria-label={dark ? 'Светлая тема' : 'Тёмная тема'}
      title={dark ? 'Светлая тема' : 'Тёмная тема'}
      className={`relative w-10 h-10 rounded-full flex items-center justify-center text-text hover:bg-black/5 transition-colors ${className}`}
    >
      <AnimatePresence mode="wait" initial={false}>
        <motion.span
          key={dark ? 'moon' : 'sun'}
          initial={{ rotate: -90, opacity: 0, scale: 0.6 }}
          animate={{ rotate: 0, opacity: 1, scale: 1 }}
          exit={{ rotate: 90, opacity: 0, scale: 0.6 }}
          transition={{ duration: 0.3, ease: [0.32, 0.72, 0, 1] }}
          className="absolute"
        >
          {dark ? <Moon className="w-[18px] h-[18px]" /> : <Sun className="w-[18px] h-[18px]" />}
        </motion.span>
      </AnimatePresence>
    </button>
  );
};
