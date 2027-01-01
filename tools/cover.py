"""Rebuild the PICO-8 label from the original glitched river frame."""
from collections import Counter
from pathlib import Path
import subprocess

COVER_DIR = Path(__file__).resolve().parents[1] / 'design' / 'cover'
HEADER = 'pico-8 cartridge // http://www.pico-8.com\nversion 42\n__lua__\n__label__\n'

# The shore palette in display order. Extended colours use letters in a label.
SHORE = (
  '000000 1d2b53 00b543 065ab5 ab5236 5f574f c2c3c7 fff1e8 '
  'ff004d ffa300 f3ef7d a8e72e 29adff ff77a8 125359 ffccaa'
)
COLOURS = dict(zip(map(bytes.fromhex, SHORE.split()), '01rs456789nqcejf'))


def read_cover():
  try:
    image = subprocess.check_output([
      'ffmpeg', '-v', 'error', '-i', COVER_DIR / 'cover.png',
      '-frames:v', '1', '-f', 'image2pipe', '-c:v', 'ppm', '-pix_fmt', 'rgb24', '-'
    ])
  except FileNotFoundError:
    raise SystemExit('Install FFmpeg and put ffmpeg on PATH.')
  except subprocess.CalledProcessError:
    raise SystemExit('Could not decode design/cover/cover.png.')

  header, size, depth, pixels = image.split(b'\n', 3)
  if (header, size, depth) != (b'P6', b'384 384', b'255') or len(pixels) != 384 * 384 * 3:
    raise SystemExit('Expected a 384 × 384 cover image.')
  try:
    return ''.join(COLOURS[pixels[i:i+3]] for i in range(0, len(pixels), 3))
  except KeyError as error:
    raise SystemExit(f'Colour #{error.args[0].hex()} is outside the shore palette.')


def label_pixel(pixels, x, y):
  # Glitch streaks cut across the original 3×3 pixel blocks. Take the most
  # common colour, breaking ties by centre pixel, then first in reading order.
  start = 3 * y * 384 + 3 * x
  block = ''.join(pixels[i:i+3] for i in (start, start + 384, start + 768))
  counts = Counter(block)
  return max(counts, key=lambda colour: (counts[colour], colour == block[4]))


def main():
  pixels = read_cover()
  rows = [''.join(label_pixel(pixels, x, y) for x in range(128)) for y in range(128)]
  (COVER_DIR / 'cover.p8').write_text(HEADER + '\n'.join(rows) + '\n', encoding='ascii')


if __name__ == '__main__':
  main()
