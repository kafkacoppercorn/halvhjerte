-- One tile per screen. Emit rows in packed PICO-8 pixel order.
local hex={}
for i=0,255 do hex[i]=sub(tostr(i,true),5,6) end
function atlas(index)
  _init()
  local isle=route[index]
  isle.x,isle.y=bx,by+0.5
  check_landing(isle)

  -- The camera follows the sailor. Hide his standing sprite on the map.
  local sprite=spr
  spr=function(n,...)
    if n!=240 then sprite(n,...) end
  end
  for j=0,7 do
    for i=0,9 do
      px,py=i*128-576,j*128-448
      draw_shore()
      for y=0,127 do
        local row=""
        for a=0x6000+y*64,0x603f+y*64 do row..=hex[peek(a)] end
        printh("atlas "..row)
      end
    end
  end
end
