import React from 'react';
import { CharterContent } from '../components/CharterModal';
import { CHARTER_TITLE } from '../src/data/charter';

export const Charter: React.FC = () => (
  <div className="max-w-3xl mx-auto pb-16 space-y-6">
    <header>
      <div className="text-xs text-muted">Документы</div>
      <h1 className="text-2xl font-semibold tracking-tight text-text">{CHARTER_TITLE}</h1>
    </header>
    <div className="card"><CharterContent /></div>
  </div>
);
