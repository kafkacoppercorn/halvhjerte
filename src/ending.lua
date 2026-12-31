-- Hold pose 97 while the bubble fades and the heart stays.
function meet()
  if not scene then
    music(-1)
    scene=0
    memcpy(0,0x2400,2048)
  elseif scene<50 then
    scene+=0.375
  elseif scene<80 then
    local d=axis(0)
    if d==0 then ready=true end
    if ready then scene=max(50,scene+d/2) end
  else
    scene=min(233,scene+0.3125)
    if scene>=89 and scene<89.3125 then music(21) end
  end
end

function title()
  print("\^j8c\f7\^:604e3101e618080b\^:00000000b0494949\^:0008040444a48484\^:008040404bc44444\^:00400000a5524242\^:0000000018a43c04\^:00000080cd928282\^:000001006390f010\^j8e\^:0986402060000000\^:6994000000000000\^:844a000000000000\^:44a3000080000000\^:4242425120000000\^:241a000000000000\^:8a05000000000000\^:9269000000000000\^j8i\f6kafka coppercorn")
end

function clearing()
  if scene>=227 then
    cls()
    if scene>=233 then title() end
    return
  end
  local t=min(161,flr(scene))
  local pan=min(1,scene/16)
  draw_terrain(flr(304+24*pan),flr(py-(174+py)*pan))
  draw_hut()
  for a=0,4,4 do
    local u,v,k,s=peek(0x2c00+mid(t,97,t-34)*8+a,4)
    spr(s,256+u,-v+(py+155)*k/128)
  end
  pal(1,0)
  local h=py-33
  if t>=50 and t<80 then
    spr(148,225+t,h,4,4)
    spr(0,335,h,4,4)
  elseif t>=80 and t<132 then
    if t<113 then
      heart_ink(t-95)
      spr(4,308,h,7,4)
      fillp()
    end
    local gap=max(0,89-t)
    spr(11,327-gap,h+4,2,2)
    spr(13,336+gap,h+4,2,2)
  end
  pal(1,1)
  camera()
  if scene>=167 then
    fillp(masks[15-(scene-167)\4]+0.5)
    rectfill(0,0,127,127,0)
    fillp()
  end
end
