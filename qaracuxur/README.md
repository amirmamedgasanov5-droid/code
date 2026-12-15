# Qaraçuxur · 16-cı küç. — 3D Drive

Браузерная/Android 3D-игра на Three.js: езда по посёлку Гарачухур (Баку), включая 16-ю улицу
(OSM way 186251227). Дождь, мокрый асфальт, лужи с планарными отражениями и рябью, ночные фонари, фары.

## Данные
Планировка улиц — OpenStreetMap (© OpenStreetMap contributors, ODbL). `data/map.osm` → `tools/convert.py` → `data/world.json`.
В OSM для района почти нет контуров зданий, поэтому дома, заборы, ворота, фонари и деревья
сгенерированы процедурно вдоль реальных улиц. Это не копия каждого дома.

## Запуск
    npm install
    npm run dev          # http://127.0.0.1:5173
    npm run build

## APK
    npm run build && npx cap sync android
    cd android && ANDROID_HOME=<sdk> ./gradlew assembleDebug
Готовый debug-APK: `release/Qaracuxur-Drive-debug.apk` (Android 7.0+).

## Управление
W/S/A/D или стрелки, Пробел — ручник, V камера, T погода/время, H фары, C цвет, R старт, M звук.
На телефоне — экранные кнопки.
