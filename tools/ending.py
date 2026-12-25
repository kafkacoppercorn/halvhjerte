"""Pack the clearing artwork and walking tracks into halvhjerte.p8."""
from pathlib import Path

cart = Path(__file__).resolve().parents[1] / 'halvhjerte.p8'
head, data = cart.read_text().split('__gfx__\n')
pixels, data = data.split('__map__\n')
rows, audio = data.split('__sfx__\n')
gfx = [list(row) for row in pixels.splitlines()]
atlas = [['0'] * 128 for _ in range(32)]

# Mirror the original bubble. Carve the exact negative of the boy's tab
# from the girl's half. Keep the highlight on the left lobe only.
for y in range(28):
  source = gfx[72+y][32:64]
  right = source[::-1]
  if 4 <= y <= 18:
    right[8:23] = ['a'] * 15
    for x in range(15):
      left = source[9+x]
      match = '8' if x < 9 and source[17-x] != 'a' and source[18+x] != '8' else '0'
      atlas[y-4][88+x] = '0' if left == 'a' else left
      atlas[y-4][104+x] = match
      if match != '0':
        right[11+x] = match
  atlas[y][:32] = right

  # Join the outer curves under a single rim with a central speech tail.
  if y <= 22:
    edge = source[:8] if y < 19 else gfx[72+22-y][32:40]
    if y >= 19:
      edge = ['a' if c == '7' else c for c in edge]
    middle = {0:'1', 1:'9', 21:'9', 22:'1'}.get(y,'a')
    atlas[y][32:88] = edge + [middle]*40 + edge[::-1]
  if y >= 20:
    tail = ['aaaaaaaa','aaaaaaaa','9aaaaaa9','19aaaa91','019aa910','00199100','00011000','00000000']
    atlas[y][56:64] = list(tail[y-20])

# Sprite origins are at head height. Alternate feet every few samples.
poses = [
  ['010','080','088','010'], ['010','080','088','001'],
  ['044','0f4','777','040'], ['044','0f4','777','400'],
  ['040','0f4','777','040'], ['040','0f4','777','004'],
  ['010','080','880','010'], ['010','080','880','100'],
]
for i, pose in enumerate(poses):
  for j, line in enumerate(pose):
    gfx[120+j][i*8:i*8+3] = line

# Each four-byte sample gives x relative to 256, negative screen y in
# world space at a reference foot row of -155, the fraction of the
# player's actual row offset to add, and a sprite (248 is empty).
def actor(x, foot, fraction, sprite):
  return bytes([round(x)-257, 3-round(foot), round(128*fraction), sprite])

def girl(step, returning=False):
  if step < 0:
    return actor(358,-165,0,248)
  stride = int(step//2)%2
  sprite = (244 if returning else 242) + stride
  if step < 6:
    return actor(358,-165+step*10/6,0,sprite)
  if step < 17:
    return actor(358-(step-6)*20/11,-155,0,sprite)
  return actor(338,-155,min(1,(step-17)/15),sprite if step<32 else 242)

def walk(t):
  if t < 98:
    advance = max(0,min(30,t-50))
    boy = actor(304+advance,-155,1,240+(advance//4)%2)
    return boy + girl(t-17)
  # Walk south around the wall, cross the porch, then enter in single file.
  step = t-98
  lead = girl(32-step*1.35,True)
  follow = max(0,step-4)
  if follow < 11:
    boy = actor(334,-155,1-follow/11,240+(follow//2)%2)
  elif follow < 21:
    boy = actor(334+(follow-11)*2.4,-155,0,240+(follow//2)%2)
  elif follow < 25:
    boy = actor(358,-155-(follow-21)*2.5,0,246+follow%2)
  else:
    boy = actor(358,-165,0,248)
  return boy + lead

art = bytes(int(row[x+1]+row[x],16) for row in atlas for x in range(0,128,2))
data = art + b''.join(walk(t) for t in range(128))
packed = rows.splitlines()[:8] + [data[i:i+128].hex() for i in range(0,len(data),128)]
cart.write_text(head+'__gfx__\n'+''.join(''.join(r)+'\n' for r in gfx)
                +'__map__\n'+'\n'.join(packed)+'\n__sfx__\n'+audio)
