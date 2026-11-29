import dict from '../data/ruDict.json';
import { AZ_EXTRA } from '../data/azExtra';

const KEY = 'ui_lang';
const EVT = 'uilangchange';
const D = dict as Record<string, string>;

/** The platform is Russian-only. */
export type UiLang = 'ru' | 'az';

/** Interface language. Russian is the default; Azerbaijani is the second option. */
export const getUiLang = (): UiLang => {
  try { return localStorage.getItem(KEY) === 'az' ? 'az' : 'ru'; } catch { return 'ru'; }
};

export const setUiLang = (l: UiLang | null) => {
  try { localStorage.setItem(KEY, l === 'az' ? 'az' : 'ru'); } catch { /* ignore */ }
  try { document.documentElement.lang = l === 'az' ? 'az' : 'ru'; } catch { /* ignore */ }
  window.dispatchEvent(new Event(EVT));
};

export const onUiLangChange = (fn: () => void) => {
  window.addEventListener(EVT, fn);
  return () => window.removeEventListener(EVT, fn);
};

const MONTHS: Record<string, string> = { yanvar: 'января', fevral: 'февраля', mart: 'марта', aprel: 'апреля', may: 'мая', iyun: 'июня', iyul: 'июля', avqust: 'августа', sentyabr: 'сентября', oktyabr: 'октября', noyabr: 'ноября', dekabr: 'декабря' };
const WD: Record<string, string> = { 'bazar ertəsi': 'понедельник', 'çərşənbə axşamı': 'вторник', 'çərşənbə': 'среда', 'cümə axşamı': 'четверг', 'cümə': 'пятница', 'şənbə': 'суббота', 'bazar': 'воскресенье' };
const RULES: [RegExp, (m: RegExpMatchArray) => string][] = [
  [/^(\d+) dəq əvvəl$/, m => `${m[1]} мин назад`],
  [/^(\d+) saat əvvəl$/, m => `${m[1]} ч назад`],
  [/^(\d+) gün əvvəl$/, m => `${m[1]} дн. назад`],
  [/^indicə$/, () => 'только что'],
  [/^Növbəti rütbəyə (\d+) XP qalıb$/, m => `До следующего ранга осталось ${m[1]} XP`],
  [/^(\d{1,2}) ([a-zəıöüçşğ]+), ([a-zəıöüçşğ ]+)$/i, m => (MONTHS[m[2].toLowerCase()] && WD[m[3].toLowerCase()]) ? `${m[1]} ${MONTHS[m[2].toLowerCase()]}, ${WD[m[3].toLowerCase()]}` : m[0]],
  [/^(\d+) dərs$/, m => `${m[1]} урок.`],
  [/^Tələbə: (\d+)$/, m => `Ученик: ${m[1]}`],
  [/^«(.*)» imtahanı bütün şagirdlərə göndərilsin\? Müddət: (.*)$/s, m => `Отправить экзамен «${m[1]}» всем ученикам? Срок: ${m[2]}`],
  [/^«(.*)» imtahanı yenidən göndərilsin\? Müddət bu andan (.*)$/s, m => `Отправить экзамен «${m[1]}» снова? Срок с этого момента: ${m[2]}`],
  [/^«(.*)» imtahanı açıldı\. (.*)$/s, m => `Экзамен «${m[1]}» открыт. ${m[2]}`],
];

/** Translate one Azerbaijani UI string to Russian (exact match, or "Head: tail" / "Head tail" with a known head). */
export const toRu = (raw: string): string => {
  const trimmed = raw.trim();
  if (!trimmed) return raw;
  const lead = raw.slice(0, raw.length - raw.trimStart().length);
  const trail = raw.slice(raw.trimEnd().length);
  const hit = D[trimmed];
  if (hit) return lead + hit + trail;
  for (const [re, fn] of RULES) { const r = trimmed.match(re); if (r) return lead + fn(r) + trail; }
  // "Xəta: details" style
  const m = trimmed.match(/^([^:]{2,60}:)\s*(.*)$/s);
  if (m && D[m[1]]) return lead + D[m[1]] + ' ' + m[2] + trail;
  return raw;
};

// Russian → Azerbaijani: the dictionary read backwards, plus strings that were written directly in Russian.
const INV: Record<string, string> = (() => {
  const m: Record<string, string> = {};
  for (const k in D) if (!(D[k] in m)) m[D[k]] = k;
  return { ...m, ...AZ_EXTRA };
})();

const RU_MONTHS = ['января', 'февраля', 'марта', 'апреля', 'мая', 'июня', 'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'];
const AZ_MONTHS = ['yanvar', 'fevral', 'mart', 'aprel', 'may', 'iyun', 'iyul', 'avqust', 'sentyabr', 'oktyabr', 'noyabr', 'dekabr'];
const RU_DAYS = ['воскресенье', 'понедельник', 'вторник', 'среда', 'четверг', 'пятница', 'суббота'];
const AZ_DAYS = ['bazar', 'bazar ertəsi', 'çərşənbə axşamı', 'çərşənbə', 'cümə axşamı', 'cümə', 'şənbə'];

export const toAz = (raw: string): string => {
  const trimmed = raw.trim();
  if (!trimmed) return raw;
  const lead = raw.slice(0, raw.length - raw.trimStart().length);
  const trail = raw.slice(raw.trimEnd().length);
  const hit = INV[trimmed];
  if (hit) return lead + hit + trail;
  const dt = trimmed.match(/^(\d{1,2}) ([а-я]+), ([а-я ]+)$/);
  if (dt) {
    const mo = RU_MONTHS.indexOf(dt[2]), wd = RU_DAYS.indexOf(dt[3]);
    if (mo >= 0 && wd >= 0) return `${lead}${dt[1]} ${AZ_MONTHS[mo]}, ${AZ_DAYS[wd]}${trail}`;
  }
  const m = trimmed.match(/^([^:]{2,60}:)\s*(.*)$/s);
  if (m && INV[m[1]]) return lead + INV[m[1]] + ' ' + m[2] + trail;
  return raw;
};

let translate: (s: string) => string = toRu;

const ATTRS = ['placeholder', 'title', 'aria-label', 'alt'];
const textOrig = new WeakMap<Node, string>();
const attrOrig = new WeakMap<Element, Record<string, string>>();

const doText = (n: Text) => {
  const cur = n.nodeValue || '';
  const base = textOrig.get(n);
  // text changed by React after we translated it: treat the new value as the original
  const src = base !== undefined && translate(base) === cur ? base : cur;
  const out = translate(src);
  if (out !== cur) { textOrig.set(n, src); n.nodeValue = out; }
  else if (base === undefined) textOrig.set(n, cur);
};

const doEl = (el: Element) => {
  for (const a of ATTRS) {
    const v = el.getAttribute(a);
    if (!v) continue;
    const map = attrOrig.get(el) || {};
    const src = map[a] !== undefined && translate(map[a]) === v ? map[a] : v;
    const out = translate(src);
    if (out !== v) { map[a] = src; attrOrig.set(el, map); el.setAttribute(a, out); }
  }
};

const walk = (root: Node) => {
  if (root.nodeType === Node.TEXT_NODE) { doText(root as Text); return; }
  if (root.nodeType !== Node.ELEMENT_NODE) return;
  const el = root as Element;
  if (el.closest('[data-no-translate]') || el.tagName === 'SCRIPT' || el.tagName === 'STYLE') return;
  doEl(el);
  el.childNodes.forEach(walk);
};

const revert = (root: Node) => {
  if (root.nodeType === Node.TEXT_NODE) {
    const o = textOrig.get(root);
    // only undo what we translated ourselves; if React has written a fresh value since, keep it
    if (o !== undefined && (root as Text).nodeValue === translate(o)) (root as Text).nodeValue = o;
    return;
  }
  if (root.nodeType !== Node.ELEMENT_NODE) return;
  const el = root as Element;
  const m = attrOrig.get(el);
  if (m) for (const a in m) if (el.getAttribute(a) === translate(m[a])) el.setAttribute(a, m[a]);
  el.childNodes.forEach(revert);
};

let observer: MutationObserver | null = null;
let origConfirm: typeof window.confirm | null = null;
let origAlert: typeof window.alert | null = null;

export const startTranslator = (lang: UiLang) => {
  translate = lang === 'az' ? toAz : toRu;
  if (observer) return;
  walk(document.body);
  observer = new MutationObserver(muts => {
    observer?.disconnect();
    for (const m of muts) {
      if (m.type === 'characterData') doText(m.target as Text);
      else if (m.type === 'attributes') doEl(m.target as Element);
      else m.addedNodes.forEach(walk);
    }
    observer?.observe(document.body, OPTS);
  });
  observer.observe(document.body, OPTS);
  origConfirm = window.confirm; origAlert = window.alert;
  window.confirm = (msg?: string) => origConfirm!.call(window, translate(msg || ''));
  window.alert = (msg?: any) => origAlert!.call(window, translate(String(msg ?? '')));
};

const OPTS: MutationObserverInit = { childList: true, subtree: true, characterData: true, attributes: true, attributeFilter: ATTRS };

export const stopTranslator = () => {
  observer?.disconnect(); observer = null;
  revert(document.body);
  if (origConfirm) window.confirm = origConfirm;
  if (origAlert) window.alert = origAlert;
};
