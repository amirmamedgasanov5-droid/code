# Коран и Сунна (ing.galgaev.quran) — восстановленный код

Восстановлено из опубликованного APK v2.51 (versionCode 135) на Aptoide.

- `java-src/` — декомпилированный Java-код (jadx), для чтения и правок логики.
- `project/` — apktool-проект (манифест, ресурсы, smali), из него пересобирается APK.
  Папки `assets/` и `lib/` не включены (тяжёлые): их берут из исходного APK.

Стек: нативный Android, Java, один classes.dex, appcompat/Material, AndroidX.
Точка входа: `ing.galgaev.quran.First_Main_Activity`.

## Брендинг и сборка

- Название и логотип: `python3 branding/apply_branding.py <apktool-проект> branding/logo.png "Название"`.
  Сейчас: «Нур Аят», логотип `branding/logo.png` — временный, замени своим (PNG 512×512, прозрачный фон).
- Логотип стоит по центру верхней панели главного меню (высота 34dp) вместо заголовка «Ислам».
- Пересборка: `apktool b` → `zipalign -p 4` → `apksigner sign`.
- Package id остался `ing.galgaev.quran`. APK подписан временным ключом: для обновления опубликованной версии нужен её исходный ключ.
