"""Replace Android launcher icons (mipmap-*/ic_launcher.png) with a
resized copy of assets/icon/icon.png at each density. Bypasses
flutter_launcher_icons (which is broken on this machine due to a pub
cache resolution bug).

Run: python set_icon.py
"""
import os
from PIL import Image

SRC = 'assets/icon/icon.png'
RES = 'android/app/src/main/res'

# Standard Android launcher icon sizes per density.
DENSITIES = {
    'mipmap-mdpi':    48,
    'mipmap-hdpi':    72,
    'mipmap-xhdpi':   96,
    'mipmap-xxhdpi':  144,
    'mipmap-xxxhdpi': 192,
}

src = Image.open(SRC).convert('RGBA')

# The provided owl PNG has the "tangent" wordmark at the bottom ~20%.
# Crop to just the owl portion (top 80%) so launcher masking doesn't
# truncate the word awkwardly. Square it by taking the central square
# of that crop.
w, h = src.size
crop_h = int(h * 0.78)         # drop the wordmark band
top_band = src.crop((0, 0, w, crop_h))
side = min(w, crop_h)
left = (w - side) // 2
top = (crop_h - side) // 2
square = top_band.crop((left, top, left + side, top + side))

for folder, size in DENSITIES.items():
    out_path = os.path.join(RES, folder, 'ic_launcher.png')
    resized = square.resize((size, size), Image.LANCZOS)
    resized.save(out_path, optimize=True)
    print(f'wrote {out_path}  ({size}x{size})')

print('done.')
