#!/usr/bin/env python3
"""Generate public/og.png (1200x630 share-card art) for halcyon-bakery-cafe-memphis.
Palette + type match the site: deep blue field, warm cream type, gold rule.
Shop-identity only — no builder names, no preview markers."""
from PIL import Image, ImageDraw, ImageFont

W, H = 1200, 630
FIELD = (35, 63, 79)      # --blue-dk
CREAM = (243, 238, 226)
GOLD = (168, 130, 61)
MUTE = (203, 183, 131)    # brass kicker

SERIF = "/System/Library/Fonts/Supplemental/Times New Roman Bold.ttf"
SERIF_IT = "/System/Library/Fonts/Supplemental/Times New Roman Italic.ttf"
SERIF_R = "/System/Library/Fonts/Supplemental/Times New Roman.ttf"

def F(path, size):
    try:
        return ImageFont.truetype(path, size)
    except OSError:
        for cand in ("/System/Library/Fonts/Supplemental/Georgia Bold.ttf",
                     "/System/Library/Fonts/Supplemental/Georgia.ttf",
                     "/System/Library/Fonts/Helvetica.ttc"):
            try:
                return ImageFont.truetype(cand, size)
            except OSError:
                continue
        return ImageFont.load_default()

img = Image.new("RGB", (W, H), FIELD)
d = ImageDraw.Draw(img)

# gold hairline frame
d.rectangle((26, 26, W - 27, H - 27), outline=GOLD, width=2)

def center(text, font, y, fill):
    wpx = d.textlength(text, font=font)
    d.text(((W - wpx) / 2, y), text, font=font, fill=fill)

# kicker
k = F(SERIF_R, 30)
center("FRENCH  PASTRY   ·   COFFEE   ·   MIDTOWN  MEMPHIS", k, 96, MUTE)

# brand wordmark, letterspaced
b = F(SERIF, 120)
center("HALCYON", b, 170, CREAM)

# rule
d.rectangle((W/2 - 140, 330, W/2 + 140, 333), fill=GOLD)

# lede
l = F(SERIF_IT, 44)
center("A little French, every morning.", l, 360, CREAM)

# bottom bar
n = F(SERIF_R, 30)
center("Halcyon Bakery & Café · 945 South Cooper Street · Cooper-Young · Memphis TN", n, 520, MUTE)

img.save("public/og.png", "PNG", optimize=True)
print("wrote public/og.png", img.size)
