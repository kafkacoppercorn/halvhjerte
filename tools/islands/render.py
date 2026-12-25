"""Render the five current shore maps into design/islands without editing the cart."""
from pathlib import Path
import os, shutil, struct, subprocess, tempfile, zlib
from concurrent.futures import ThreadPoolExecutor

here = Path(__file__).resolve().parent
root = here.parents[1]
exe = os.getenv('PICO8') or shutil.which('pico8') or next(
  app / 'Contents/MacOS/pico8' for app in (
    Path.home()/'Software/pico-8/PICO-8.app', Path('/Applications/PICO-8.app')
  ) if app.exists())
exe = Path(exe).expanduser().resolve()
if exe.is_dir():
  exe /= 'Contents/MacOS/pico8'
output = root/'design/islands'
output.mkdir(parents=True, exist_ok=True)
cart = (root/'halvhjerte.p8').read_text()
header, body = cart.split('__lua__\n', 1)
includes, tail = body.split('__gfx__\n', 1)
# Keep the cartridge's include order and leave room for the atlas in PICO-8.
skip = {'storm.lua', 'ending.lua', 'compass.lua', 'sailor.lua'}
modules = [root/line.split()[1] for line in includes.splitlines() if line.startswith('#include ')]
code = '\n'.join(path.read_text() for path in modules if path.name not in skip)
code += '\n' + (here/'atlas.lua').read_text()
# The game's shore display palette.
palette = bytes.fromhex('000000 1d2b53 00b543 065ab5 ab5236 5f574f c2c3c7 fff1e8 '
  'ff004d ffa300 f3ef7d a8e72e 29adff ff77a8 125359 ffccaa')
glyphs = dict(zip('ABCDEFGHIJ12345678',[
  '25755','65656','34443','65556','74647','74644','34553','55755','72227',
  '11152','26227','61247','61216','55711','74616','34652','71222','25252']))
def chunk(tag, data):
  return struct.pack('>I',len(data))+tag+data+struct.pack('>I',zlib.crc32(tag+data))
def render(index):
  with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/'survey.p8'
    path.write_text(header+'__lua__\n'+code+f'\natlas({index})\n_init=nil _update=nil _draw=nil\n__gfx__\n'+tail)
    result=subprocess.run([exe,'-home',tmp,'-x',path],cwd=tmp,capture_output=True,timeout=90)
    rows=[bytes.fromhex(r[6:].decode()) for r in result.stdout.splitlines() if r.startswith(b'atlas ')]
    if result.returncode or len(rows)!=80*128 or any(len(row)!=64 for row in rows):
      raise RuntimeError((len(rows),result.stdout[-350:],result.stderr[-350:]))
  # Frame each 128-pixel screen with marginal coordinates.
  width,height=1344,1088
  pixels=[bytearray([1])*width for _ in range(height)]
  def label(x,y,ch):
    for j,bits in enumerate(glyphs[ch]):
      for i in range(3):
        if int(bits)&(4>>i):
          for k in range(4):
            start=x-6+i*4
            pixels[y-10+4*j+k][start:start+4]=bytes([7])*4
  for i,ch in enumerate('ABCDEFGHIJ'):
    for y in (16,height-16): label(96+128*i,y,ch)
  for j,ch in enumerate('12345678'):
    for x in (16,width-16): label(x,96+128*j,ch)
  for t in range(11):
    for k in range(10):
      for y in (31-k,height-32+k): pixels[y][32+128*t]=6
      if t<9:
        for x in (31-k,width-32+k): pixels[32+128*t][x]=6
  pairs=[bytes((n&15,n>>4)) for n in range(256)]
  for i,row in enumerate(rows):
    x=32+128*((i//128)%10)
    y=32+128*(i//1280)+i%128
    pixels[y][x:x+128]=b''.join(pairs[n] for n in row)
  body=b''.join(b'\0'+row for row in pixels)
  png=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',width,height,8,3,0,0,0))
  png+=chunk(b'PLTE',palette)+chunk(b'IDAT',zlib.compress(body,9))+chunk(b'IEND',b'')
  (output/f'island-{index}.png').write_bytes(png)
with ThreadPoolExecutor(4) as pool:
  list(pool.map(render,range(1,6)))
