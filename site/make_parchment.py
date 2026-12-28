#!/usr/bin/env python3
"""Create the aged parchment background once and store it as assets/parchment.jpg."""

import pathlib
import random

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageOps

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "assets" / "parchment.jpg"
W, H = 900, 1200


def small_noise(rng, size, lo, hi, blur=0.0):
    w, h = size
    raw = Image.frombytes("L", (w, h), bytes(rng.randrange(lo, hi) for _ in range(w * h)))
    if blur:
        raw = raw.filter(ImageFilter.GaussianBlur(blur))
    return raw


def main():
    rng = random.Random(19)
    base = Image.new("RGB", (W, H), "#f4e3bf")

    # low-frequency blotches
    blotch_small = small_noise(rng, (28, 36), 224, 255, blur=1.4)
    blotch = blotch_small.resize((W, H), Image.BICUBIC).filter(ImageFilter.GaussianBlur(6))
    base = ImageChops.multiply(base, Image.merge("RGB", (blotch, blotch, blotch)))

    # fine paper grain
    grain = Image.effect_noise((W, H), 26).convert("L").filter(ImageFilter.GaussianBlur(0.8))
    grain = grain.point(lambda v: 233 + v * 22 // 255)
    base = ImageChops.multiply(base, Image.merge("RGB", (grain, grain, grain)))

    # warm stains
    stains = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(stains)
    for _ in range(26):
        cx = rng.randint(-80, W + 80)
        cy = rng.randint(-80, H + 80)
        rx = rng.randint(40, 190)
        ry = rng.randint(30, 150)
        alpha = rng.randint(4, 12)
        d.ellipse((cx - rx, cy - ry, cx + rx, cy + ry), fill=(112, 78, 34, alpha))
    stains = stains.filter(ImageFilter.GaussianBlur(28))
    base = Image.alpha_composite(base.convert("RGBA"), stains).convert("RGB")

    # creases (vertical + horizontal, subtle)
    creases = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    dc = ImageDraw.Draw(creases)
    for _ in range(3):
        x = rng.randint(120, W - 120)
        for off, col, a in ((-1, (255, 248, 226), 20), (1, (92, 62, 28), 14), (2, (92, 62, 28), 6)):
            dc.line([(x + off, 0), (x + off + rng.randint(-12, 12), H)], fill=col + (a,), width=1)
    for _ in range(3):
        y = rng.randint(140, H - 140)
        for off, col, a in ((-1, (255, 248, 226), 18), (1, (92, 62, 28), 12), (2, (92, 62, 28), 5)):
            dc.line([(0, y + off), (W, y + off + rng.randint(-10, 10))], fill=col + (a,), width=1)
    creases = creases.filter(ImageFilter.GaussianBlur(1.6))
    base = Image.alpha_composite(base.convert("RGBA"), creases).convert("RGB")

    # edge burn / vignette
    vig = small_noise(rng, (18, 24), 0, 60, blur=0.6).resize((W, H), Image.BICUBIC)
    edge_mask = Image.new("L", (W, H), 0)
    em = ImageDraw.Draw(edge_mask)
    em.rectangle((16, 16, W - 16, H - 16), fill=255)
    edge_mask = ImageOps.invert(edge_mask.filter(ImageFilter.GaussianBlur(46)))
    dark = Image.new("RGB", (W, H), "#a37c48")
    base = Image.composite(dark, base, edge_mask.point(lambda v: int(v * 0.48)))

    # overall slight gradient toward bottom
    grad_top = small_noise(rng, (6, 10), 0, 16, blur=0.2).resize((W, H), Image.BICUBIC)
    base = ImageChops.multiply(base, Image.merge("RGB", (grad_top.point(lambda v: 255 - v), grad_top.point(lambda v: 255 - v), grad_top.point(lambda v: 255 - int(v * 1.2)))))

    base.save(str(OUT), "JPEG", quality=80, optimize=True)
    print("wrote %s (%.0f KB)" % (OUT.relative_to(ROOT), OUT.stat().st_size / 1024.0))


if __name__ == "__main__":
    main()
