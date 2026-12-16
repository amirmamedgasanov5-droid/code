#!/usr/bin/env python3
"""Download OSM map data for the game area in small tiles (auto-splits if the API says too many nodes)."""
import os, sys, time, urllib.request, urllib.error
LON_A, LON_B, LAT_A, LAT_B = 49.9360, 50.0010, 40.4180, 40.4295
os.makedirs('data/osm2', exist_ok=True)
def fetch(a, b, c, d, depth=0):
    f = f'data/osm2/osm_{a:.4f}_{b:.4f}.osm'
    if os.path.exists(f) and os.path.getsize(f) > 100: return
    for att in range(6):
        try:
            r = urllib.request.Request(f'https://api.openstreetmap.org/api/0.6/map?bbox={a:.5f},{b:.5f},{c:.5f},{d:.5f}', headers={'User-Agent': 'geo-game/1.0'})
            open(f, 'wb').write(urllib.request.urlopen(r, timeout=120).read()); time.sleep(1.2); return
        except urllib.error.HTTPError as e:
            if e.code == 400 and depth < 3:   # too many nodes -> split in 4
                ma, mb = (a + c) / 2, (b + d) / 2
                for (x0, y0, x1, y1) in [(a, b, ma, mb), (ma, b, c, mb), (a, mb, ma, d), (ma, mb, c, d)]: fetch(x0, y0, x1, y1, depth + 1)
                return
            time.sleep(8 * (att + 1))
        except Exception:
            time.sleep(5 * (att + 1))
    print('FAILED', a, b, flush=True)
x = LON_A
while x < LON_B:
    y = LAT_A
    while y < LAT_B:
        fetch(x, y, min(x + 0.009, LON_B), min(y + 0.007, LAT_B)); y += 0.007
    x += 0.009
print('done', len(os.listdir('data/osm2')))
