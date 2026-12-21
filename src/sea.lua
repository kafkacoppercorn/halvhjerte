function init_sea()
  -- build a repeating sheet of water in sprite memory
  cls(3)
  for i=1,130 do
    local x,y=flr(rnd(128)),flr(rnd(128))
    local r=flr(1+rnd(5))
    line(x,y,x+r,y,12)
    if i<=38 then
      line(x+r,y,x+r+2,y-1,12)
      line(x+1,y-1,x+r,y-1,5+i%3)
      pset(x-2,y,6)
    end
  end
  memcpy(0,0x6000,8192)
  for y=0,15 do
    for x=0,15 do
      mset(x,y,max(1,x+y*16))
    end
  end
  poke(0x5f38,16,16)
  clouds={}
  for i=1,12 do
    add(clouds,{x=i*80+rnd(32),y=14+rnd(17),r=2+rnd(5)})
  end
end

function draw_sea()
  cls(12)
  rectfill(0,24,127,33,6)
  for c in all(clouds) do
    local x=(c.x+(heading-0.25)*960+32)%960-32
    if x<160 then
      ovalfill(x-2*c.r,c.y-c.r/2,x+2*c.r,c.y,7)
      circfill(x,c.y-c.r/2,c.r,7)
      circfill(x+c.r,c.y-c.r/2,c.r*0.6,7)
    end
  end
  rectfill(0,34,127,127,3)
  local u,v=cos(heading),sin(heading)
  -- camera 54 units astern, 36 above water, focal length 90
  local cx,cy=bx-54*u,by-54*v
  for i=5,7 do
    local h=sin(tick/96+i/3)
    pal(i,h>0.4 and 7 or h> -0.5 and 6 or 12)
  end
  for y=40,127 do
    local step=36/(y-34)/8
    local x0=cx/8+(90*u+64*v)*step
    local y0=cy/8+(90*v-64*u)*step
    tline(0,y,127,y,x0,y0,-v*step,u*step)
  end
  pal(5,5)
  pal(6,6)
  pal(7,7)
end
