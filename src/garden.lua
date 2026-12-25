local bed_x,bed_y=460,-103
local plots,cooldown,bloom={},0
-- bloom is nil until the first planting and false after its one fade.
local fading,solo
for y=-10,10,10 do
  for x=-15,15,10 do
    add(plots,{x=x+bed_x,y=y+bed_y,age=690})
  end
end

function tend()
  fading=advance_hearts(fading)
  cooldown=max(0,cooldown-1)
  local oldest=0
  for p in all(plots) do
    -- Flowers keep aging while the sailor is away.
    if p.age<690 then
      p.age+=1
      if p.age==690 and bloom then
        fading,solo,bloom=3,bloom==1,false
      end
    elseif ashore==flower_isle and cooldown==0 and btn(5)
      and box_distance(flr(px)+steps\6-p.x,flr(py)+1-p.y)<=4 then
      p.age,p.col,cooldown=0,rnd{7,13,15,8},10
      if bloom==nil then bloom=1 end
    end
    oldest=max(oldest,p.age)
  end
  -- Qualify before wilting, then hold both hearts until a plot clears.
  if bloom==1 and oldest<600 then bloom=2 end
end

function draw_garden()
  rectfill(bed_x-21,bed_y-17,bed_x+21,bed_y+15,2)
  for p in all(plots) do
    local x,y,t=p.x,p.y,p.age
    rectfill(x-4,y-5,x+4,y+3,4)
    if t==690 then
      spr(128,x-3,y-6)
    else
      local frame=t<70 and 129+t/10 or t<600 and
        137.5+sin(t/64+x/32) or 139+(t-600)/18
      pal(7,p.col)
      spr(frame,x-3,y-6)
      pal(7,7)
    end
  end
  local stage=fading or bloom
  if not stage then return end
  if stage==1 or (fading and solo) then
    draw_hearts(bed_x,bed_y,stage,13,true)
  else
    heart_ink(stage)
    spr(148,bed_x-29,bed_y-46,4,4)
    -- Keep the sailor’s bubble clear of the fixed one when passing it.
    local dx,dy=px-bed_x,py-bed_y
    local x=dx-2
    if dy<15 and dy>-41 then
      x=dx<-13 and min(-62,dx-29) or max(4,x)
    end
    spr(148,bed_x+x,py-33,4,4,x>=dx-2)
    fillp()
    pal(1,1)
  end
end
