local plots,cooldown={},0
for y=-10,10,10 do
  for x=-15,15,10 do
    add(plots,{x=x,y=y,age=600})
  end
end

function tend()
  cooldown=max(0,cooldown-1)
  for p in all(plots) do
    -- Flowers keep aging while the sailor is away.
    p.age=min(600,p.age+1)
    if ashore==flower_isle and p.age==600 and cooldown==0 and btn(5)
      and max(abs(px-p.x),abs(py-5-p.y))<=5 then
      p.age,p.col,cooldown=0,rnd{7,13,15,8},10
    end
  end
end

function draw_garden()
  local full=true
  rectfill(-21,-17,21,15,2)
  for p in all(plots) do
    local x,y,t=p.x,p.y,p.age
    rectfill(x-4,y-5,x+4,y+3,4)
    if t>=510 then full=false end
    if t==600 then
      spr(128,x-3,y-6)
    else
      local frame=t<70 and 129+t/10 or t<510 and
        137.5+sin(t/64+x/32) or 139+(t-510)/18
      pal(7,p.col)
      spr(frame,x-3,y-6)
      pal(7,7)
    end
  end
  if full then
    pal(1,0)
    spr(148,-16,-46,4,4)
    pal(1,1)
  end
end
