local mooring

function check_landing(isle)
  local x,y=island_offset(isle)
  if box_distance(x,y)<48 and x*x+y*y<=2304 then
    ashore,coast,landing_input=isle,isle.coast,btn()&15
    heading,foot_heading=isle.departure or atan2(-x,-y),0.25
    mooring=isle==ghost_isle and -276 or 0
    px,py=mooring,coast[mooring].s-9
    steps,trail,speed,turn_rate,wake=0,{},0,0,{}
    music(-1)
    sounding=false
    pal(shore_palette,1)
    isle.visited=true
    if isle==home then
      meet_dog()
    else
      fetch=nil
      if isle==lake_isle then encounter,next_bite=-1 end
      if isle==ghost_isle then
        gx,gy,following,ghost_gap,ghost_hearts=-222,-246,false,10,2
      end
    end
  end
end

function walk()
  drift(trail,0,0)
  if landing_input!=0 and (btn()&15)==landing_input then return end
  landing_input=0
  local dx,dy=axis(0),axis(2)
  if ashore==lake_isle and fish(dx,dy) then return end
  local moving=dx!=0 or dy!=0
  if moving then foot_heading=atan2(dx,dy) end
  if fetch=="held" and (btn(5) or charge>0) then
    steps=0
    return
  end
  local s=dx*dy==0 and 1 or 0.707
  local x,y=px+dx*s,py+dy*s
  if abs(x-mooring)<=5 and dy>0 and y>=coast[flr(x)].s then
    -- Clear the landing radius.
    local u,v=direction(heading,53)
    bx,by=ashore.x+u/sea_scale,ashore.y+v/sea_scale
    ashore=false
    pal(sea_palette,1)
  else
    local ox,oy=px,py
    if walkable(x,py) then px=x end
    if walkable(px,y) then py=y end
    local moved=px!=ox or py!=oy
    if moved then
      stir(ox,oy)
      if steps%9==0 then
        local k=ground(px,py)
        if ashore==flower_isle and abs(px-bed_x)<=19 and abs(py-bed_y+1)<=14 then k=5 end
        sfx(7+2*k+steps\9%2,3)
      end
    end
    steps=moving and (steps+1)%36 or 0
    return moved
  end
end

function draw_hut()
  sspr(80,81,32,23,hut_x-16,hut_y-14)
end

function draw_shore()
  cls(3)
  local cx,cy=flr(px),flr(py)
  draw_terrain(cx,cy)
  local hut=ashore==final_isle
  if not hut then
    for i=4,130,4 do
      local x,y=i*226%1122-560,i*122%842-420
      if abs(x-cx)<69 and abs(y-cy)<70 and ground(x,y)==2 then
        spr(218,x-3,y-5)
      end
    end
  end

  if ashore==flower_isle then draw_garden() end

  local m=coast[mooring].s+sin(tick/96)
  spr(222,mooring-6,m,2,2)
  pennant(mooring,m,4)

  for p in all(trail) do pset(p[1],p[2],p[6]) end
  if ashore==ghost_isle then draw_ghost() end
  if hut and cy>=hut_y then draw_hut() end
  spr(240+steps\6%2,cx-1,cy-3)
  if hut and cy<hut_y then draw_hut() end
  if ashore==home then draw_fetch() end
  if ashore==lake_isle then draw_fishing() end
  camera()
end
