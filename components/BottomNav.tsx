import React from 'react';
import { NavLink } from 'react-router-dom';
import { Menu } from 'lucide-react';
import { NavItem } from './navItems';

/** iOS-style tab bar for phones: the four main sections + "Меню". */
export const BottomNav: React.FC<{ items: NavItem[]; onMenu: () => void }> = ({ items, onMenu }) => (
  <nav className="lg:hidden fixed bottom-0 inset-x-0 z-[105] glass border-t border-black/5 pb-[env(safe-area-inset-bottom)]">
    <div className="flex items-stretch justify-around h-16 px-2">
      {items.slice(0, 4).map(it => (
        <NavLink key={it.to} to={it.to} end={it.to === '/'} className={({ isActive }) => `flex-1 flex flex-col items-center justify-center gap-1 text-[10.5px] font-medium transition-colors ${isActive ? 'text-brand-700' : 'text-neutral-500'}`}>
          {({ isActive }) => (
            <>
              <span className={`flex items-center justify-center w-12 h-7 rounded-full transition-all duration-300 ${isActive ? 'bg-brand-100' : ''}`}><it.icon className="w-[21px] h-[21px]" /></span>
              <span className="leading-none truncate max-w-full">{it.label}</span>
            </>
          )}
        </NavLink>
      ))}
      <button onClick={onMenu} className="flex-1 flex flex-col items-center justify-center gap-1 text-[10.5px] font-medium text-neutral-500">
        <span className="flex items-center justify-center w-12 h-7"><Menu className="w-[21px] h-[21px]" /></span>
        <span className="leading-none">Меню</span>
      </button>
    </div>
  </nav>
);
