function init_sea()
  -- Wrap the 16x8 ocean map.
  poke(0x5f38,16,8)
  clouds={}
  for i=1,10 do
    add(clouds,{x=i*80+rnd(28),y=18+rnd(16),r=4+rnd(6)})
  end
end

local cumulus=sketch([[2,6,-2,0.5,2.6,0,0,1
6,7,0,1,1
6,7,1,0.6,0.65
6,7,-1,0.45,0.45
2,7,-2,0.6,2,0]])
local bank=sketch([[2,7,-10,0.4,15,0,1,3
6,7,0,0,1
6,7,5,0,0.8
1,7,-10,0.65,-3,0.65]])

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
    if x<160 then cumulus(x,c.y,nil,nil,nil,-c.r,c.r) end
  end
  for i=0,23 do
    local a=i/24-heading
    local z=cos(a)
    if z>0.75 then
      bank(64+96*sin(a)/z,41,nil,nil,nil,-1,3+sin(i*0.42)*2)
    end
  end
  rectfill(0,43,127,43,6)
end

function draw_sea()
  draw_sky()
  rectfill(0,44,127,48,3)
  local u,v=direction(heading)
  -- Camera 44 astern, 25 high, focal length 96.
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
