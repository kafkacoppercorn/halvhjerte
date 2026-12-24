-- Map rows 8-31 hold a room and two poses, packed as sprite pixels.
-- Borrow the ocean texture while indoors.
function enter_hut()
  inside=0
  memcpy(0,0x2400,3072)
  pal(split("1,128,129,4,5,134,7,8,9,10,132,140,13,143,15"),1)
end

function approach_table()
  inside=min(120,inside-axis(2))
  if inside<0 then
    inside=nil
    reload(0,0,3072)
    pal(shore_palette,1)
  end
end

function draw_room()
  local d=inside
  local w=128+d*0.6
  sspr(0,0,64,48,64-w/2,52-w*0.40625,w,w)

  -- The figure resolves out of the haze before she looks up.
  if d>15 then
    heart_ink(max(2,18-d\5))
    local s=28+d/2
    sspr(d<106 and 64 or 96,0,32,40,77-s/2,51-s*0.42,s,s*1.25)
    fillp()
    pal(1,1)
  end
  if d<88 then
    fillp(masks[6+d\9]+0.5)
    rectfill(0,0,127,127,13)
    fillp()
  end
  sspr(14,80,16,24,7,59+sin(d/16)*2,48,72)
end
