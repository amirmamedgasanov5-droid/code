import { PaymentSettings } from '../../types';

export const DEFAULT_PAYMENT_SETTINGS: PaymentSettings = { price: 0, currency: '₽', bank: '', cardNumber: '', holder: '', note: '' };

export const monthKey = (d: Date = new Date()) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`;

const RU_MONTHS = ['январь', 'февраль', 'март', 'апрель', 'май', 'июнь', 'июль', 'август', 'сентябрь', 'октябрь', 'ноябрь', 'декабрь'];
export const monthLabel = (key: string) => {
  const [y, m] = (key || monthKey()).split('-').map(Number);
  return `${RU_MONTHS[(m || 1) - 1]} ${y}`;
};

export const shiftMonth = (key: string, delta: number) => {
  const [y, m] = key.split('-').map(Number);
  return monthKey(new Date(y, (m - 1) + delta, 1));
};

/** Shrinks a receipt photo so it fits comfortably into a Firestore document (≈100–250 KB). */
export const compressImage = (file: File): Promise<string> =>
  new Promise((resolve, reject) => {
    const img = new Image();
    const url = URL.createObjectURL(file);
    img.onload = () => {
      URL.revokeObjectURL(url);
      const attempt = (maxSide: number, quality: number) => {
        const k = Math.min(1, maxSide / Math.max(img.width, img.height));
        const c = document.createElement('canvas');
        c.width = Math.round(img.width * k);
        c.height = Math.round(img.height * k);
        c.getContext('2d')!.drawImage(img, 0, 0, c.width, c.height);
        return c.toDataURL('image/jpeg', quality);
      };
      let out = attempt(1200, 0.75);
      if (out.length > 650_000) out = attempt(900, 0.6);
      if (out.length > 650_000) out = attempt(700, 0.5);
      out.length > 900_000 ? reject(new Error('Фото слишком большое')) : resolve(out);
    };
    img.onerror = () => { URL.revokeObjectURL(url); reject(new Error('Не удалось прочитать изображение')); };
    img.src = url;
  });
