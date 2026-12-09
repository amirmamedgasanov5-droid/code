"""Рисует временный логотип (полумесяц и звезда на изумрудном круге). Замени branding/logo.png своим."""
import math, sys
from PIL import Image, ImageDraw

S, OUT = 2048, 512
im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(im)
d.ellipse((0, 0, S - 1, S - 1), fill=(14, 124, 90, 255))
d.ellipse((60, 60, S - 61, S - 61), outline=(255, 255, 255, 255), width=36)
cx, cy, r = S * 0.46, S * 0.5, S * 0.30
d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=(255, 255, 255, 255))
r2 = r * 0.82
d.ellipse((cx - r2 + r * 0.38, cy - r2, cx + r2 + r * 0.38, cy + r2), fill=(14, 124, 90, 255))
sx, sy, R, rr = S * 0.66, S * 0.5, S * 0.085, S * 0.034
pts = [(sx + (R if i % 2 == 0 else rr) * math.cos(-math.pi / 2 + i * math.pi / 5),
        sy + (R if i % 2 == 0 else rr) * math.sin(-math.pi / 2 + i * math.pi / 5)) for i in range(10)]
d.polygon(pts, fill=(255, 255, 255, 255))
im.resize((OUT, OUT), Image.LANCZOS).save(sys.argv[1] if len(sys.argv) > 1 else "logo.png")
