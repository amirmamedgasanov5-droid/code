#!/usr/bin/env python3
"""AWS Terrarium elevation tiles (SRTM-based, open) -> data/height.bin (Int16 LE, decimetres), 10 m grid over the game area."""
import io, math, struct, urllib.request, sys
from PIL import Image
LON0, LAT0 = 49.98568, 40.40449
KX = 111320 * math.cos(math.radians(LAT0)); KY = 110540
CX, CZ, SIZE, STEP = -1575, 1200, 5200, 10
Z = 14
def tile_xy(lon, lat):
    n = 2 ** Z
    return (lon + 180) / 360 * n, (1 - math.asinh(math.tan(math.radians(lat))) / math.pi) / 2 * n
def lonlat(x, z): return LON0 + x / KX, LAT0 - z / KY
x0, y0 = tile_xy(*lonlat(CX - SIZE / 2 - 50, CZ - SIZE / 2 - 50)); x1, y1 = tile_xy(*lonlat(CX + SIZE / 2 + 50, CZ + SIZE / 2 + 50))
tiles = {}
for ty in range(int(min(y0, y1)), int(max(y0, y1)) + 1):
    for tx in range(int(min(x0, x1)), int(max(x0, x1)) + 1):
        url = f'https://s3.amazonaws.com/elevation-tiles-prod/terrarium/{Z}/{tx}/{ty}.png'
        tiles[(tx, ty)] = Image.open(io.BytesIO(urllib.request.urlopen(url).read())).convert('RGB')
print('tiles', list(tiles))
def elev(lon, lat):
    fx, fy = tile_xy(lon, lat)
    tx, ty = int(fx), int(fy)
    im = tiles[(tx, ty)]
    px, py = (fx - tx) * 255, (fy - ty) * 255          # bilinear
    ix, iy = int(px), int(py); ax, ay = px - ix, py - iy
    def h(a, b):
        r, g, bb = im.getpixel((min(a, 255), min(b, 255))); return r * 256 + g + bb / 256 - 32768
    return (h(ix, iy) * (1 - ax) + h(ix + 1, iy) * ax) * (1 - ay) + (h(ix, iy + 1) * (1 - ax) + h(ix + 1, iy + 1) * ax) * ay
N = SIZE // STEP + 1
vals = []
for j in range(N):
    for i in range(N):
        x = CX - SIZE / 2 + i * STEP; z = CZ - SIZE / 2 + j * STEP
        vals.append(elev(*lonlat(x, z)))
# light smoothing (3x3) to remove SRTM stair-steps
sm = []
for j in range(N):
    for i in range(N):
        s = c = 0
        for dj in (-1, 0, 1):
            for di in (-1, 0, 1):
                a, b = i + di, j + dj
                if 0 <= a < N and 0 <= b < N: s += vals[b * N + a]; c += 1
        sm.append(s / c)
mn = min(sm); print('min/max m', mn, max(sm))
open('data/height.bin', 'wb').write(struct.pack('<%dh' % len(sm), *[int(round(v * 10)) for v in sm]))
print('grid', N)
