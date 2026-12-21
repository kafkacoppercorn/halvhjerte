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
  bx,by=(bx+dx)%1152,(by+dy)%1152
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
  local u,v=cos(heading),sin(heading)
  for p in all(wake) do
    local x,y=p.x-64,p.y-64
    local scale=90/(54+x*u+y*v)
    local sx=64+(y*u-x*v)*scale
    local sy=34+36*scale
    line(sx,sy,sx+scale,sy,p.life>15 and 7 or p.life>8 and 6 or 12)
  end

  -- project each cross section from keel to gunwale
  local bob=sin(tick/96)*0.7
  for i,r in ipairs(widths) do
    local scale=90/(65-i)
    local water=34+36*scale
    local rim=34+(32+bob)*scale
    local w=r*scale
    rectfill(64-w,rim,64+w,water,1)
    rectfill(64-w+1,rim,64+w-1,water-2,4)
  end
  for i,r in ipairs(widths) do
    local scale=90/(65-i)
    local y=34+(32+bob)*scale
    local w=r*scale
    rectfill(64-w,y,64+w,y+1,9)
    if r>=2 and i<#widths then
      rectfill(66-w,y,62+w,y+1,i==7 and 15 or 4)
    end
  end

  -- sailor seen from astern
  local y=flr(34+(32+bob)*90/54)
  circfill(64,y,4,1)
  circfill(64,y,3,8)
  line(61,y+1,67,y+1,8)
  circfill(64,y-5,3,15)
  circfill(64,y-6,3,1)
  line(62,y-7,64,y-8,5)
end
