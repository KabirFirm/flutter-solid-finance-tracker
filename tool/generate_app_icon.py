"""Draws the app icon and writes every Android and iOS launcher icon.

    python3 tool/generate_app_icon.py

Android: legacy mipmaps, plus an adaptive icon (API 26+) whose foreground
keeps the artwork inside the 66 dp safe zone, and a monochrome layer for
themed icons (Android 13+). iOS: every size listed in AppIcon.appiconset,
without alpha as the App Store requires. Requires Pillow.
"""
import json
import re
from pathlib import Path

from PIL import Image, ImageDraw

SS = 4  # supersampling for smooth edges
TEAL = (0, 105, 110)  # theme seed colour, lib/app/theme.dart
TEAL_LIGHT = (0, 138, 140)
GOLD = (255, 200, 87)
WHITE = (255, 255, 255)
CLEAR = (0, 0, 0, 0)

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / 'android/app/src/main/res'
IOS = ROOT / 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
DENSITIES = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}


def background(size):
    """Diagonal teal gradient."""
    img = Image.new('RGB', (size, size))
    px = img.load()
    for y in range(size):
        for x in range(size):
            t = (x + y) / (2 * (size - 1))
            px[x, y] = tuple(
                round(a + (b - a) * t) for a, b in zip(TEAL_LIGHT, TEAL))
    return img


def artwork(size, width_fraction, monochrome=False):
    """Wallet with rising bars, centred on a transparent canvas."""
    s = size * SS
    img = Image.new('RGBA', (s, s), CLEAR)
    d = ImageDraw.Draw(img)
    w = s * width_fraction
    h = w * 0.92
    ox, oy = (s - w) / 2, (s - h) / 2

    def box(x0, y0, x1, y1):
        return [ox + x0 * w, oy + y0 * h, ox + x1 * w, oy + y1 * h]

    bars = WHITE if monochrome else GOLD
    for x0, top in [(0.12, 0.30), (0.36, 0.15), (0.60, 0.0)]:
        d.rounded_rectangle(box(x0, top, x0 + 0.18, 0.6), radius=0.05 * w,
                            fill=bars)
    if monochrome:
        # A gap keeps the bars from merging into the wallet's silhouette.
        gap = 0.045
        d.rounded_rectangle(box(-gap, 0.40 - gap, 1.0 + gap, 1.0 + gap),
                            radius=(0.13 + gap) * w, fill=CLEAR)
    d.rounded_rectangle(box(0.0, 0.40, 1.0, 1.0), radius=0.13 * w, fill=WHITE)
    # The clasp is a cut-out in the monochrome layer.
    d.rounded_rectangle(box(0.62, 0.58, 1.0, 0.82), radius=0.12 * h,
                        fill=CLEAR if monochrome else TEAL)
    cx, cy, r = ox + 0.79 * w, oy + 0.70 * h, 0.045 * w
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=WHITE)
    return img.resize((size, size), Image.LANCZOS)


def full_icon(size):
    img = background(size).convert('RGBA')
    img.alpha_composite(artwork(size, 0.62))
    return img.convert('RGB')


def android():
    master = full_icon(1024)
    foreground = artwork(1024, 0.44)
    monochrome = artwork(1024, 0.44, monochrome=True)
    for name, scale in DENSITIES.items():
        folder = RES / f'mipmap-{name}'
        folder.mkdir(exist_ok=True)
        legacy, adaptive = round(48 * scale), round(108 * scale)
        master.resize((legacy, legacy), Image.LANCZOS).save(
            folder / 'ic_launcher.png')
        for layer, image in [('foreground', foreground),
                             ('monochrome', monochrome)]:
            image.resize((adaptive, adaptive), Image.LANCZOS).save(
                folder / f'ic_launcher_{layer}.png')
    anydpi = RES / 'mipmap-anydpi-v26'
    anydpi.mkdir(exist_ok=True)
    (anydpi / 'ic_launcher.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android='
        '"http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/ic_launcher_background"/>\n'
        '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
        '    <monochrome android:drawable="@mipmap/ic_launcher_monochrome"/>\n'
        '</adaptive-icon>\n')
    (RES / 'values/colors.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        '    <color name="ic_launcher_background">#00696E</color>\n'
        '</resources>\n')


def ios():
    master = full_icon(1024)
    for image in json.loads((IOS / 'Contents.json').read_text())['images']:
        points = float(image['size'].split('x')[0])
        pixels = round(points * int(re.match(r'\d', image['scale'])[0]))
        master.resize((pixels, pixels), Image.LANCZOS).save(
            IOS / image['filename'])


if __name__ == '__main__':
    android()
    ios()
