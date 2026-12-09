# Коран и Сунна (ing.galgaev.quran) — восстановленный код

Восстановлено из опубликованного APK v2.51 (versionCode 135) на Aptoide.

- `java-src/` — декомпилированный Java-код (jadx), для чтения и правок логики.
- `project/` — apktool-проект (манифест, ресурсы, smali), из него пересобирается APK.
  Папки `assets/` и `lib/` не включены (тяжёлые): их берут из исходного APK.

Стек: нативный Android, Java, один classes.dex, appcompat/Material, AndroidX.
Точка входа: `ing.galgaev.quran.First_Main_Activity`.
