local plots,live,cooldown={},{},0
local target,taught

function init_garden()
  -- Five beds around an open centre. The southern bed meets the landing path.
  for b in all(number_rows([[0,46
-49,12
49,12
-27,-34
27,-34]])) do
    local x,y=unpack(b)
    for i=-24,24 do
      local h=min(15,36-abs(i))
      add(flower_isle.coast[x+i],{y-h,y+h,4})
    end
    for j=y-10,y+10,10 do
      for i=x-20,x+20,10 do add(plots,{x=i,y=j}) end
    end
  end
end

function tend()
  -- Time keeps passing even when the sailor is at sea.
  for p in all(live) do
    p.age+=1
    if p.age>=600 then
      p.age=nil
      del(live,p)
    end
  end
  if ashore!=flower_isle then return end
  cooldown=max(0,cooldown-1)
  target=nil
  for p in all(plots) do
    if not p.age and max(abs(px-p.x),abs(py-5-p.y))<=5 then
      target=p
      break
    end
  end
  if target and btn(5) and cooldown==0 then
    add(live,target)
    target.age,target.col=0,rnd{7,13,15,8}
    cooldown,taught,target=10,true,nil
  end
end

function draw_garden()
  for p in all(plots) do
    local x,y,t=p.x,p.y,p.age
    if t then
      -- Sprout, open, sway, then bow and scatter the petals.
      local frame=t<70 and 129+t/10 or t<510 and
        137.5+sin(t/64+x/32) or 139+(t-510)/18
      pal(7,p.col)
      spr(frame,x-3,y-6)
      pal(7,7)
    else
      spr(128,x-3,y-6)
      if p==target then
        oval(x-3,y-2,x+3,y+1,10)
        if not taught then
          print("\#1\151  ",x-7,y-12,10)
          spr(137,x+1,y-12)
        end
      end
    end
  end
end
