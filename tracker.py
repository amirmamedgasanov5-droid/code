#!/usr/bin/env python3
"""Автоматический трекинг игроков и мяча по видео реального матча (в т.ч. когда видны только ворота).

Установка:   pip install ultralytics opencv-python scikit-learn
Запуск:      python tracker.py match.mp4 --out events.json
             (первым кадром попросит выделить мышью зону ворот: ROI -> Enter)
Затем в index.html нажмите «Импорт авто-событий» и выберите events.json.

Что делает: YOLO + ByteTrack (люди и мяч) -> команда по цвету формы -> владение мячом ->
пасы / перехваты / удары / вероятные голы / сейвы вратаря. Фолы, офсайды и VAR автоматически
не определяются — их отмечают вручную в index.html.
Координаты в пикселях кадра (без калибровки поля — работает с любым ракурсом).
"""
import argparse, json, math
from collections import defaultdict
import cv2, numpy as np
from ultralytics import YOLO
from sklearn.cluster import KMeans

ap = argparse.ArgumentParser()
ap.add_argument("video"); ap.add_argument("--out", default="events.json")
ap.add_argument("--model", default="yolov8m.pt"); ap.add_argument("--conf", type=float, default=0.25)
ap.add_argument("--goal", help="x1,y1,x2,y2 — зона ворот в пикселях (иначе выделить мышью)")
ap.add_argument("--stride", type=int, default=1, help="обрабатывать каждый N-й кадр")
ap.add_argument("--imgsz", type=int, default=1280)
a = ap.parse_args()

cap = cv2.VideoCapture(a.video)
fps = cap.get(cv2.CAP_PROP_FPS) or 25.0
ok, first = cap.read()
if not ok: raise SystemExit("не открывается видео")
if a.goal: gx1, gy1, gx2, gy2 = map(int, a.goal.split(","))
else:
    x, y, w, h = cv2.selectROI("Выделите зону ворот (Enter)", first, False); cv2.destroyAllWindows()
    gx1, gy1, gx2, gy2 = x, y, x + w, y + h
gcx, gcy = (gx1 + gx2) / 2, (gy1 + gy2) / 2
in_goal = lambda p: p is not None and gx1 <= p[0] <= gx2 and gy1 <= p[1] <= gy2

model = YOLO(a.model)
ball = {}                       # frame -> (x, y, conf)
players = defaultdict(dict)     # id -> frame -> (foot_x, foot_y, h)
colors = defaultdict(list)      # id -> mean colour of torso
n = 0
for r in model.track(a.video, stream=True, persist=True, tracker="bytetrack.yaml", classes=[0, 32],
                     conf=a.conf, imgsz=a.imgsz, vid_stride=a.stride, verbose=False):
    n += a.stride; f = n
    if r.boxes is None or r.boxes.id is None and len(r.boxes) == 0: continue
    img = r.orig_img
    for b in r.boxes:
        x1, y1, x2, y2 = b.xyxy[0].tolist(); c = float(b.conf[0]); cls = int(b.cls[0])
        if cls == 32:
            if f not in ball or c > ball[f][2]: ball[f] = ((x1 + x2) / 2, (y1 + y2) / 2, c)
        elif b.id is not None:
            i = int(b.id[0]); players[i][f] = ((x1 + x2) / 2, y2, y2 - y1)
            if len(colors[i]) < 40 and (y2 - y1) > 30:
                t = img[int(y1 + .2 * (y2 - y1)):int(y1 + .5 * (y2 - y1)), int(x1 + .2 * (x2 - x1)):int(x2 - .2 * (x2 - x1))]
                if t.size: colors[i].append(t.reshape(-1, 3).mean(0))

# --- команды по цвету формы (2 кластера), вратарь = трек, чаще всего стоящий в зоне ворот ---
ids = [i for i in players if len(colors[i]) >= 5 and len(players[i]) >= 15]
team = {}
if len(ids) >= 2:
    km = KMeans(2, n_init=5).fit(np.array([np.mean(colors[i], 0) for i in ids]))
    team = {i: int(l) for i, l in zip(ids, km.labels_)}
share_goal = {i: np.mean([in_goal(p[:2]) or math.hypot(p[0] - gcx, p[1] - gcy) < 1.5 * (gx2 - gx1)
                          for p in players[i].values()]) for i in ids}
gk = max(share_goal, key=share_goal.get) if share_goal and max(share_goal.values()) > .3 else None

# --- интерполяция мяча по коротким пропускам (≤ 0.4 с) ---
fr = sorted(ball); bpos = {}
for k, f in enumerate(fr):
    bpos[f] = ball[f][:2]
    if k + 1 < len(fr) and 1 < fr[k + 1] - f <= fps * .4:
        g = fr[k + 1]
        for m in range(f + 1, g):
            t = (m - f) / (g - f); bpos[m] = tuple(np.add(np.multiply(ball[f][:2], 1 - t), np.multiply(ball[g][:2], t)))

# --- владение: ближайший игрок к мячу (расстояние < 0.6 роста), устойчиво ≥ 3 кадров ---
def holder(f):
    b = bpos.get(f)
    if b is None: return None
    best, bd = None, 1e9
    for i in ids:
        p = players[i].get(f)
        if not p: continue
        d = math.hypot(p[0] - b[0], p[1] - b[1] - p[2] * .1) / max(p[2], 1)
        if d < bd: best, bd = i, d
    return best if bd < .6 else None

events, cur, cand, cc, last_f = [], None, None, 0, None
for f in range(1, n + 1, a.stride):
    h = holder(f)
    if h is None: continue
    if h == cur: cand, cc = None, 0; last_f = f; continue
    if h == cand: cc += 1
    else: cand, cc = h, 1
    if cc >= 3:
        if cur is not None and last_f is not None and f - last_f < fps * 3:
            t = round(last_f / fps, 2)
            same = team.get(cur) == team.get(h)
            events.append({"t": t, "type": "pass", "a": cur, "b": h, "ok": same})
        cur, cand, cc, last_f = h, None, 0, f

# --- удары / голы / сейвы по движению мяча к воротам ---
spd = lambda f, g: None if f not in bpos or g not in bpos else math.hypot(bpos[g][0] - bpos[f][0], bpos[g][1] - bpos[f][1]) / ((g - f) / fps)
shots, w = [], int(fps * .25) or 1
for f in sorted(bpos):
    if f - w in bpos and f + w in bpos:
        v = spd(f - w, f + w)
        d0 = math.hypot(bpos[f - w][0] - gcx, bpos[f - w][1] - gcy); d1 = math.hypot(bpos[f + w][0] - gcx, bpos[f + w][1] - gcy)
        fast = v and v > 0.5 * (gx2 - gx1) * 4        # быстрее ~2 ширин ворот в секунду
        if fast and d1 < d0 * .8 and (not shots or f / fps - shots[-1] > 2):
            shots.append(f / fps)
for t in shots:
    f0 = int(t * fps); shooter = None
    for g in range(f0, max(f0 - int(fps * 2), 0), -1):
        h = holder(g)
        if h: shooter = h; break
    if shooter is None or team.get(shooter) is None: continue
    reach = [g for g in range(f0, f0 + int(fps * 2)) if in_goal(bpos.get(g))]
    keeper_touch = gk is not None and any((p := players[gk].get(g)) and bpos.get(g) and
        math.hypot(p[0] - bpos[g][0], p[1] - bpos[g][1]) < p[2] * .6 for g in range(f0, f0 + int(fps * 2)))
    if reach and not keeper_touch:
        gone = all(g not in bpos for g in range(reach[-1] + int(fps * .5), reach[-1] + int(fps * 1.5)))
        events.append({"t": round(t, 2), "type": "goal" if gone else "shot_on", "a": shooter, "review": bool(gone)})
    elif reach and keeper_touch:
        events.append({"t": round(t, 2), "type": "shot_on", "a": shooter})
        events.append({"t": round(t + .3, 2), "type": "save", "a": gk})
    else:
        events.append({"t": round(t, 2), "type": "shot_off", "a": shooter})

events.sort(key=lambda e: e["t"])
json.dump({"fps": fps, "goal_roi": [gx1, gy1, gx2, gy2],
           "tracks": {str(i): {"team": team.get(i), "gk": i == gk, "frames": len(players[i])} for i in ids},
           "events": events}, open(a.out, "w"), ensure_ascii=False, indent=1)
print(f"готово: {len(events)} событий, {len(ids)} игроков, мяч найден в {len(ball)} кадрах -> {a.out}")
