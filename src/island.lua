local diagonal_phase

function check_landing(isle)
  local x,y=island_offset(isle)
  if abs(x)<48 and abs(y)<48 and x*x+y*y<=2304 then
    ashore=isle
    coast=isle.coast
    landing_input=btn()&15
    heading=isle.departure or atan2(-x,-y)
    foot_heading=0.25
    px,py=0,coast[0].s-9
    steps=0
    diagonal_phase=0.4
    trail={}
    pal(shore_palette,1)
    isle.visited=true
    if isle==home then
      meet_dog()
    else
      fetch=nil
      if isle==lake_isle then encounter,next_bite=-1,nil end
      if isle==ghost_isle then
        gx,gy,following,ghost_gap=18,-12,false,10
        ghost_hearts=2
      end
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
  local dx,dy=axis(0),axis(2)
  local moving=dx!=0 or dy!=0
  if moving then foot_heading=atan2(dx,dy) end
  if fetch=="held" and (btn(5) or charge>0) then
    steps=0
    return
  end
  -- Offset the two pixel crossings so the camera never skips both.
  if dx*dy!=0 then
    local phase=diagonal_phase+0.707
    dx*=flr(phase)
    dy*=flr(phase+0.5)-flr(diagonal_phase+0.5)
    diagonal_phase=phase%1
  end
  local x,y=px+dx,py+dy
  if abs(x)<=5 and dy>0 and y>=coast[flr(x)].s then
    -- Start five units clear of the landing circle even after a boosted approach.
    bx=ashore.x+53*cos(heading)/sea_scale
    by=ashore.y+53*sin(heading)/sea_scale
    ashore=false
    pal(sea_palette,1)
  else
    local ox,oy=px,py
    if walkable(x,py) then px=x end
    if walkable(px,y) then py=y end
    if px!=ox or py!=oy then stir(ox,oy) end
    steps=moving and (steps+1)%12 or 0
  end
end

-- Use the same stepping foot as the overhead figure.
function foot_x()
  return flr(px)+(steps<6 and 0 or 1)
end

local function draw_hut()
  spr(186,hut_x-8,hut_y-11,2,2)
end

function draw_shore()
  cls(3)
  local cx,cy=flr(px),flr(py)
  camera(cx-64,cy-64)
  draw_terrain(cx,cy)
  local hut=ashore==final_isle
  if not hut then
    for i=4,130,4 do
      local x,y=i*113%561-280,i*61%421-210
      if abs(x-cx)<69 and abs(y-cy)<70 and ground(x,y)==2 then
        spr(218,x-3,y-5)
      end
    end
  end

  if ashore==flower_isle then draw_garden() end

  -- mooring and traveller
  local m=coast[0].s+6+sin(tick/96)
  spr(222,-6,m-6,2,2)
  pennant(0,m-6,4)

  for p in all(trail) do pset(p[1],p[2],p[6]) end
  if ashore==ghost_isle then draw_ghost() end
  -- The roof hides the sailor when he passes behind the hut.
  if hut and cy>=hut_y then draw_hut() end
  pset(cx,cy-3,1)
  line(cx,cy-2,cx,cy-1,8)
  pset(cx+1,cy-1,8)
  pset(foot_x(),cy,1)
  if hut and cy<hut_y then draw_hut() end
  if ashore==home then draw_fetch() end
  if ashore==lake_isle then draw_fishing() end
  camera()
end
