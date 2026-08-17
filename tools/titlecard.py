"""Render a clip's toast title card as a transparent PNG.

  titlecard.py <out.png> <width> <height> <month> <event>

ffmpeg here is built without libfreetype, so drawtext is not available and the
card is drawn ahead of time and composited as an overlay instead.
"""
import sys

from PIL import Image, ImageDraw, ImageFont

FONTS = ['/System/Library/Fonts/Supplemental/Arial Bold.ttf',
         '/System/Library/Fonts/Supplemental/Arial.ttf',
         '/Library/Fonts/Arial.ttf']


def font(size):
    for path in FONTS:
        try:
            return ImageFont.truetype(path, size)
        except OSError:
            continue
    return ImageFont.load_default()


def main():
    out, width, height, month, event = (sys.argv[1], int(sys.argv[2]),
                                        int(sys.argv[3]), sys.argv[4], sys.argv[5])
    card = Image.new('RGBA', (width, height), (0, 0, 0, 0))
    draw = ImageDraw.Draw(card)

    # Sized so the longest event name in the almanac, "Beginning of an Ocean
    # Rain Storm", still clears the right-hand edge.
    small, large = font(height // 52), font(height // 32)
    pad = height // 60
    wm = draw.textbbox((0, 0), month.upper(), font=small)
    we = draw.textbbox((0, 0), event, font=large)
    textw = max(wm[2] - wm[0], we[2] - we[0])
    texth = (wm[3] - wm[1]) + (we[3] - we[1]) + pad

    x0, y0 = pad * 2, height - texth - pad * 5
    x1, y1 = x0 + textw + pad * 3, y0 + texth + pad * 3
    draw.rounded_rectangle([x0, y0, x1, y1], radius=pad, fill=(0, 0, 0, 150))

    tx, ty = x0 + pad * 3 // 2, y0 + pad * 3 // 2
    draw.text((tx, ty), month.upper(), font=small, fill=(190, 205, 230, 255))
    draw.text((tx, ty + (wm[3] - wm[1]) + pad), event, font=large,
              fill=(255, 255, 255, 255))
    card.save(out)


if __name__ == '__main__':
    main()
