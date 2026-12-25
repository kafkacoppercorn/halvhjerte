-- Map rows 8-23 replace the ocean with bubbles for this final scene.
-- Rows 24-31 hold the two walking tracks made by tools/ending.py.
function meet()
  if not scene then
    scene=0
    memcpy(0,0x2400,2048)
  elseif scene<50 then
    scene+=0.375
  elseif scene<80 then
    local d=axis(0)
    if d==0 then ready=true end
    if ready then scene=max(50,scene+d/2) end
  else
    scene=min(127,scene+0.3125)
  end
end

function clearing()
  local t=flr(scene)
  local pan=min(1,scene/16)
  local x,y=flr(304+24*pan),flr(py-(174+py)*pan)
  camera(x-64,y-64)
  draw_terrain(x,y)
  draw_hut()
  for a=0x2c00+t*8,0x2c04+t*8,4 do
    local u,v,k,s=peek(a,4)
    spr(s,256+u,-v+(py+155)*k/128)
  end
  pal(1,0)
  local h=py-33
  if t>=50 and t<80 then
    spr(148,225+t,h,4,4)
    spr(0,335,h,4,4)
  elseif t>=80 and t<98 then
    spr(4,308,h,7,4)
    local gap=max(0,89-t)
    spr(11,327-gap,h+4,2,2)
    spr(13,336+gap,h+4,2,2)
  end
  pal(1,1)
  camera()
end
