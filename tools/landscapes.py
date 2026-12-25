"""Pack the first three islands' patches beside the 16-column sea texture."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
source = (root / 'design/islands/landscapes.lua').read_text()
cart = root / 'halvhjerte.p8'
head, tail = cart.read_text().split('__map__\n')
data, audio = tail.split('__sfx__\n')
rows = [bytearray.fromhex(row) for row in data.splitlines()]
index = 0
for group in re.findall(r'\[\[(.*?)\]\]', source, re.S)[:3]:
  print('Patch range begins at', index)
  for patch in group.splitlines():
    x,y,w,h,k = map(int,patch.split(','))
    x,y = x+512,y+512
    if not (0 <= x < 1024 and 0 <= y < 1024 and 0 <= k < 16 and index < 176):
      raise ValueError(patch)
    row, slot = divmod(index,22)
    offset = 16+5*slot
    rows[row][offset:offset+5] = bytes([x%256,y%256,w,h,k*16+x//256*4+y//256])
    index += 1
print('End',index)
cart.write_text(head+'__map__\n'+''.join(row.hex()+'\n' for row in rows)+'__sfx__\n'+audio)
