import React, { useEffect, useMemo, useState } from 'react';
import { MapPin } from 'lucide-react';

const CITIES: { id: string; name: string; city: string; country: string }[] = [
  { id: 'moscow', name: 'Москва', city: 'Moscow', country: 'Russia' },
  { id: 'spb', name: 'Санкт-Петербург', city: 'Saint Petersburg', country: 'Russia' },
  { id: 'makhachkala', name: 'Махачкала', city: 'Makhachkala', country: 'Russia' },
  { id: 'grozny', name: 'Грозный', city: 'Grozny', country: 'Russia' },
  { id: 'kazan', name: 'Казань', city: 'Kazan', country: 'Russia' },
  { id: 'ufa', name: 'Уфа', city: 'Ufa', country: 'Russia' },
  { id: 'baku', name: 'Баку', city: 'Baku', country: 'Azerbaijan' },
  { id: 'astana', name: 'Астана', city: 'Astana', country: 'Kazakhstan' },
  { id: 'istanbul', name: 'Стамбул', city: 'Istanbul', country: 'Turkey' },
];
const NAMES: [string, string][] = [['Fajr', 'Фаджр'], ['Sunrise', 'Восход'], ['Dhuhr', 'Зухр'], ['Asr', 'Аср'], ['Maghrib', 'Магриб'], ['Isha', 'Иша']];
const HIJRI_MONTHS = ['Мухаррам', 'Сафар', 'Раби аль-авваль', 'Раби ас-сани', 'Джумада аль-уля', 'Джумада ас-сания', 'Раджаб', 'Шаабан', 'Рамадан', 'Шавваль', 'Зуль-када', 'Зуль-хиджа'];

interface Data { timings: Record<string, string>; hijri: string }
const toMin = (t: string) => { const m = t.match(/(\d{1,2}):(\d{2})/); return m ? +m[1] * 60 + +m[2] : 0; };

export const PrayerTimes: React.FC = () => {
  const [cityId, setCityId] = useState(() => { try { return localStorage.getItem('prayer_city') || 'moscow'; } catch { return 'moscow'; } });
  const [data, setData] = useState<Data | null>(null);
  const [error, setError] = useState(false);
  const [now, setNow] = useState(() => new Date());
  useEffect(() => { const t = setInterval(() => setNow(new Date()), 30000); return () => clearInterval(t); }, []);

  useEffect(() => {
    const c = CITIES.find(x => x.id === cityId) || CITIES[0];
    const day = new Date().toISOString().slice(0, 10);
    const key = `prayer_${c.id}_${day}`;
    try { const cached = localStorage.getItem(key); if (cached) { setData(JSON.parse(cached)); setError(false); return; } } catch {}
    let dead = false;
    setData(null); setError(false);
    fetch(`https://api.aladhan.com/v1/timingsByCity?city=${encodeURIComponent(c.city)}&country=${encodeURIComponent(c.country)}&method=3`)
      .then(r => r.json())
      .then(j => {
        if (dead) return;
        const h = j.data.date.hijri;
        const d: Data = { timings: j.data.timings, hijri: `${Number(h.day)} ${HIJRI_MONTHS[Number(h.month.number) - 1]} ${h.year} г. х.` };
        setData(d);
        try { localStorage.setItem(key, JSON.stringify(d)); } catch {}
      })
      .catch(() => !dead && setError(true));
    return () => { dead = true; };
  }, [cityId]);

  const cur = now.getHours() * 60 + now.getMinutes();
  const nextIdx = useMemo(() => {
    if (!data) return -1;
    const i = NAMES.findIndex(([k]) => k !== 'Sunrise' && toMin(data.timings[k]) > cur);
    return i === -1 ? 0 : i;
  }, [data, cur]);

  const nextIn = data && nextIdx >= 0 ? ((toMin(data.timings[NAMES[nextIdx][0]]) - cur + 1440) % 1440) : 0;

  return (
    <div className="card flex flex-col justify-between min-h-[190px]">
      <div className="flex items-start justify-between gap-3">
        <div>
          <div className="text-xs text-muted">Время намаза</div>
          <div className="text-sm font-medium text-text mt-0.5">{data?.hijri || ' '}</div>
        </div>
        <label className="relative inline-flex items-center gap-1.5 text-xs text-muted bg-background rounded-full pl-2.5 pr-2 py-1.5 cursor-pointer">
          <MapPin className="w-3.5 h-3.5" />
          <select
            value={cityId}
            onChange={e => { setCityId(e.target.value); try { localStorage.setItem('prayer_city', e.target.value); } catch {} }}
            className="bg-transparent outline-none text-text font-medium appearance-none pr-1 cursor-pointer"
          >
            {CITIES.map(c => <option key={c.id} value={c.id}>{c.name}</option>)}
          </select>
        </label>
      </div>

      {error ? <div className="text-sm text-muted py-6">Не удалось загрузить время намаза. Проверьте интернет.</div>
        : !data ? <div className="grid grid-cols-6 gap-2 mt-4">{NAMES.map(([k]) => <div key={k} className="skeleton h-14" />)}</div>
        : (
          <>
            <div className="grid grid-cols-6 gap-1.5 mt-4">
              {NAMES.map(([k, ru], i) => (
                <div key={k} className={`rounded-2xl py-2.5 text-center transition-colors ${i === nextIdx ? 'bg-brand-600 text-white' : 'bg-background text-text'}`}>
                  <div className={`text-[10px] ${i === nextIdx ? 'text-brand-100' : 'text-muted'}`}>{ru}</div>
                  <div className="text-[13px] font-semibold tabular-nums mt-0.5">{data.timings[k].slice(0, 5)}</div>
                </div>
              ))}
            </div>
            <div className="text-xs text-muted mt-3">
              Следующий — <span className="font-semibold text-text">{NAMES[nextIdx][1]}</span> через {Math.floor(nextIn / 60) > 0 ? `${Math.floor(nextIn / 60)} ч ` : ''}{nextIn % 60} мин
            </div>
          </>
        )}
    </div>
  );
};
