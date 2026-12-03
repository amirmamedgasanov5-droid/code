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
