function init_sea()
  -- a loose net of broken wave crests, tiled at both edges
  cls(3)
  for i=1,24 do
    local x,y=(i%6+rnd(0.7))*21,flr((i-1)/6)*16+rnd(12)
    local w,h=6+rnd(11),4+rnd(7)
    local phase=rnd()
    for j=0,34 do
      local a=phase+j/48
      local dx=x+cos(a)*w
      local dy=y+sin(a)*h+sin(a*3+phase)
      local c=5+i%3
      pset(dx%128,dy%64,12)
      pset((dx+1)%128,dy%64,12)
      if j>6 and j<24 then
        pset(dx%128,(dy+1)%64,12)
        if j>10 and j<20 then
          pset(dx%128,dy%64,c)
        end
      end
    end
  end
  for i=1,46 do
    local x,y=rnd(128),rnd(64)
    line(x,y,x+rnd(4),y,12)
    pset(x-1,y,5+i%3)
  end
  memcpy(0,0x6000,4096)
  for y=0,7 do
    for x=0,15 do
      mset(x,y,max(1,x+y*16))
    end
  end
  poke(0x5f38,16,8)
  clouds={}
  for i=1,10 do
    add(clouds,{x=i*80+rnd(28),y=18+rnd(16),r=4+rnd(6)})
  end
end

function draw_sky()
  cls(12)
  rectfill(0,0,127,4,3)
  fillp(0x5a5a)
  rectfill(0,5,127,8,0xc3)
  fillp(0x8020)
  rectfill(0,9,127,13,0x3c)
  fillp()
  for c in all(clouds) do
    local x=(c.x+(heading-0.25)*800+32)%800-32
    if x<160 then
      local y,r=c.y,c.r
      ovalfill(x-2*r,y-r/2,x+2.6*r,y+1,6)
      circfill(x,y-r,r,7)
      circfill(x+r,y-r*0.6,r*0.65,7)
      circfill(x-r,y-r*0.45,r*0.45,7)
      ovalfill(x-2*r,y-r*0.6,x+2*r,y,7)
    end
  end
  -- Project fixed bearings through the same lens as the islands.
  for i=0,23 do
    local a=i/24-heading
    local z=cos(a)
    if z>0.75 then
      local x=64+96*sin(a)/z
      local h=3+sin(i*0.42)*2
      ovalfill(x-10,42-h*0.4,x+15,44,7)
      circfill(x,41,h,7)
      circfill(x+5,41,h*0.8,7)
      line(x-10,41-h*0.65,x-3,41-h*0.65,7)
    end
  end
  rectfill(0,43,127,43,6)
end

function draw_sea()
  draw_sky()
  rectfill(0,44,127,48,3)
  local u,v=cos(heading),sin(heading)
  -- camera 44 astern, 25 above water, 96 pixel focal length
  local cx,cy=bx%2*sea_scale-44*u,by%2*sea_scale-44*v
  for i=5,7 do
    local h=sin(tick/96+i/3)
    pal(i,h>0.62 and 7 or h>0 and 6 or 12)
  end
  for y=48,127 do
    local step=25/(y-44)/8
    local swell=sin(tick/64+y/28)*0.45
    local x0=(cx+swell)/8+(96*u+64*v)*step
    local y0=cy/8+(96*v-64*u)*step
    tline(0,y,127,y,x0,y0,-v*step,u*step)
  end
  pal(0)
  -- low, bright glints between the larger crests
  for i=1,38 do
    local x=(i*57+heading*384)%192-32
    local h=sin(i*0.17+tick/48)
    if h>0 then
      local y=46+(i%13)^2*0.43
      line(x,y,x+h*(y-36)/13,y,7)
      if h>0.85 and y>70 then pset(x+1,y-1,7) end
    end
  end
end
