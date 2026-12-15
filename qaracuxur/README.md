# Qaraçuxur · Əhmədli · Razin — 3D Drive

Браузерная/Android 3D-игра на Three.js: езда по посёлку Гарачухур (Баку), включая 16-ю улицу
(OSM way 186251227). Дождь, мокрый асфальт, лужи с планарными отражениями и рябью, ночные фонари, фары.

## Данные
- Улицы, названия, заведения, знаки — OpenStreetMap (© OpenStreetMap contributors, ODbL): `data/osm_*.osm`.
- Контуры зданий (~7 800 в зоне игры) и заведения — Overture Maps (Microsoft ML Buildings, OSM, Meta/Microsoft places): `data/ov_*.json`.
- `tools/convert2.py` собирает всё в `data/world.json`.
Этажность и фасады оценочные; фонари, деревья и припаркованные машины расставлены автоматически. Рельеф реальный (SRTM через AWS Terrarium, сетка 10 м): `tools/fetch_height.py` → `data/height.bin`.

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

## Mapillary
Фонари, столбы, знаки, вывески, урны и светофоры — реальные точки Mapillary (CC BY-SA 4.0), `tools/fetch_mapillary.py` (токен через переменную `MLY_TOKEN`, в репозиторий не кладётся). Покрытие района: 1 032 фото 2019 года, на самой 16-й улице фото нет.

## Область
5,2×5,2 км: Карачухур, Разин, Əhmədli (~22 000 зданий, ~2 500 заведений, 5 000 дорог). `tools/fetch_osm.py`, `fetch_height.py`, `fetch_mapillary.py`, `convert2.py`. Весь Баку в эту архитектуру не помещается: нужна потоковая подгрузка тайлов.
