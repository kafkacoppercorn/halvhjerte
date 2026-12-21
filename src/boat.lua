function init_boat()
  bx,by,heading,speed=0,0,0.25,0
  turn_rate=0
  wake={}
  widths={0,1,2,2,3,4,4,5,5,5,5,5,5,5,5,4,4,4,3,3,3}
end

function move_boat()
  local rudder=0
  if btn(0) then rudder+=1 end
  if btn(1) then rudder-=1 end
  -- build up to a quarter turn per second
  local target=rudder/120
  turn_rate+=mid(-0.001,target-turn_rate,0.001)
  heading=(heading+turn_rate)%1
  if btn(2) then
    speed=min(1,speed+0.05)
  else
    speed=max(0,speed-0.035)
  end
  local u,v=cos(heading),sin(heading)
  local dx,dy=u*speed,v*speed
  bx,by=(bx+dx)%256,(by+dy)%256
  for p in all(wake) do
    p.x+=p.dx-dx
    p.y+=p.dy-dy
    p.life-=1
    if p.life<=0 then del(wake,p) end
  end
  if speed>0.15 then
    for side=-1,1,2 do
      local k=side*(5+rnd(1.5))
      add(wake,{x=64-u*5-v*k,y=64-v*5+u*k,
        dx=-v*k*0.04,dy=u*k*0.04,life=16+rnd(12)})
    end
  end
end

function draw_boat()
  for p in all(wake) do
    pset(p.x,p.y,p.life>15 and 7 or p.life>8 and 6 or 12)
  end
  local u,v=cos(heading),sin(heading)
  local bob=flr(0.5+sin(tick/96)*0.7)
  local function plank(d,r,c,offset)
    local x=64+u*d+0.5
    local y=64+v*d+0.5+offset
    line(x-v*r,y+u*r,x+v*r,y-u*r,c)
  end
  for i,r in ipairs(widths) do
    plank(11-i,r+1,1,2)
  end
  for i,r in ipairs(widths) do
    plank(11-i,r+0.5,4,bob)
    plank(11-i,r,9,bob-1)
    if r>=2 and i<#widths then
      plank(11-i,r-1,i==7 and 15 or 4,bob-1)
    end
  end
  local y=64+bob
  circfill(64,y,3,1)
  circfill(64,y,2,8)
  circfill(64,y-2,2,15)
  circfill(64,y-3,2,1)
  line(63,y-4,64,y-4,5)
end
