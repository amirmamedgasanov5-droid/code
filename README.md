<div align="center">

<img width="1200" height="475" alt="GHBanner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />

  <h1>Built with AI Studio</h2>

  <p>The fastest path from prompt to production with Gemini.</p>

  <a href="https://aistudio.google.com/apps">Start building</a>

</div>

## Авто-трекинг по видео (tracker.py)
`pip install ultralytics opencv-python scikit-learn`, затем `python tracker.py match.mp4 --out events.json` —
выделите зону ворот, получите события (пасы, перехваты, удары, голы, сейвы). В `index.html` → «🤖 Импорт авто-событий».
Работает в пикселях кадра, поэтому годится и для ракурса «видны только ворота». Фолы/офсайды/VAR — вручную.

## Live-режим (камера планшета)
Кнопка «📷 Камера (live)» в `index.html`: TensorFlow.js + COCO-SSD прямо в браузере (модель и библиотеки лежат в `models/` и `lib/`, интернет не нужен).
Ищет игроков и мяч, определяет команды по цвету формы, считает пасы, перехваты, удары, голы и предполагаемые фолы (падение игрока рядом с соперником, помечаются «проверить»).
Камера работает только на HTTPS или `localhost`: откройте страницу с HTTPS-хостинга (например GitHub Pages) или `python -m http.server` на самом устройстве.
Камеру ставьте высоко и сбоку так, чтобы было видно всё поле: координаты игроков берутся из положения в кадре.
