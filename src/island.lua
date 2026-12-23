function check_landing(isle)
  local x,y=island_offset(isle)
  if abs(x)<48 and abs(y)<48 and x*x+y*y<=48*48 then
    ashore=isle
    coast=isle.coast
    landing_input=btn()&15
    heading=isle.departure or atan2(-x,-y)
    foot_heading=0.25
    px,py=0,coast[0].s-9
    steps=0
    trail={}
    daylight(light+1)
    isle.visited=true
    if isle==home then
      meet_dog()
    else
      fetch=nil
      if isle==ghost_isle then gx,gy,following,ghost_gap=18,-12,false,10 end
    end
    speed,turn_rate=0,0
    wake={}
  end
end

function walk()
  fade_trail()
  if landing_input!=0 then
    if (btn()&15)==landing_input then return end
    landing_input=0
  end
  if ashore==lake_isle and fish() then return end
  local dx,dy=0,0
  if btn(0) then dx-=1 end
  if btn(1) then dx+=1 end
  if btn(2) then dy-=1 end
  if btn(3) then dy+=1 end
  if fetch=="held" and (btn(5) or charge>0) then
    if dx!=0 or dy!=0 then foot_heading=atan2(dx,dy) end
    steps=0
    return
  end
  local s=dx*dy==0 and 1 or 0.707
  local x,y=px+dx*s,py+dy*s
  if abs(x)<=5 and dy>0 and y>=coast[flr(x)].s then
    -- Start five units clear of the landing circle even after a boosted approach.
    bx=ashore.x+53*cos(heading)/sea_scale
    by=ashore.y+53*sin(heading)/sea_scale
    if ashore==flower_isle then light=3 end
    ashore=false
    daylight(light)
  else
    local ox,oy=px,py
    if walkable(x,py) then px=x end
    if walkable(px,y) then py=y end
    if px!=ox or py!=oy then stir(ox,oy) end
    if dx!=0 or dy!=0 then
      foot_heading=atan2(dx,dy)
      steps=(steps+1)%12
    else
      steps=0
    end
  end
end

function draw_shore()
  cls(3)
  local cx,cy=flr(px),flr(py)
  camera(cx-64,cy-64)
  draw_terrain(cx,cy)
  for i=4,130,4 do
    local x,y=i*113%561-280,i*61%421-210
    if abs(x-cx)<69 and abs(y-cy)<70 and ground(x,y)==2 then
      line(x-2,y,x+2,y,14)
      circfill(x,y-1,2,5)
      line(x-1,y-2,x,y-2,6)
    end
  end

  for i=1,18 do
    local x,y=i*79%451-225,i*37%305-152
    if ground(x,y)==2 then
      line(x,y,x+3,y,14)
      line(x,y,x+1,y-5,4)
      for j=-1,1,2 do
        line(x+1,y-6,x+1+j*4,y-4,14)
        line(x+1,y-7,x+1+j*3,y-5,11)
        line(x+1,y-6,x+1+j*2,y-8,14)
      end
    end
  end

  if ashore==flower_isle then draw_garden() end

  -- mooring and traveller
  local m=coast[0].s+6+sin(tick/96)
  ovalfill(-4,m-6,4,m+6,1)
  ovalfill(-3,m-5,3,m+5,9)
  for i=0,6 do line(0,m-5+i,-i,m-5+i,7) end
  line(0,m-5,0,m+3,4)
  pennant(0,m-6,4)

  for p in all(trail) do pset(p[1],p[2],p[6]) end
  if ashore==ghost_isle then draw_ghost() end
  pset(cx,cy-3,1)
  line(cx,cy-2,cx,cy-1,8)
  pset(cx+1,cy-1,8)
  pset(cx+(steps<6 and 0 or 1),cy,1)
  if ashore==home then draw_fetch() end
  if ashore==lake_isle then draw_fishing() end
  camera()
end
