/** Only plain web links may reach href / src. Blocks javascript:, data:, vbscript: and similar. */
export const safeUrl = (u?: string | null): string => {
  const v = (u || '').trim();
  if (!v) return '#';
  try {
    const p = new URL(v, window.location.origin);
    return ['http:', 'https:', 'mailto:', 'tel:'].includes(p.protocol) ? v : '#';
  } catch {
    return '#';
  }
};

export const escapeHtml = (s: string) =>
  s.replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c] as string));

/** Styles of the running app, copied into print windows (instead of loading a third-party script). */
export const pageStyles = () =>
  Array.from(document.querySelectorAll('link[rel="stylesheet"], style')).map(n => n.outerHTML).join('\n');
