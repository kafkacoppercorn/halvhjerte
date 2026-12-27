sea_palette=split("1,139,140,4,5,6,7,8,9,10,138,12,13,131,15")
shore_palette=split("1,139,140,4,5,6,7,8,9,135,138,12,14,131,15")

function _init()
  debug_mode=false
  menuitem(0x301,"debug mode: off",function()
    debug_mode=not debug_mode
    menuitem(nil,"debug mode: "..(debug_mode and "on" or "off"))
    return true
  end)
  pal(sea_palette,1)
  tick,intro,ashore=0,0,false

  -- Wrap the 16x8 ocean map.
  poke(0x5f38,16,8)
  clouds={}
  for i=1,10 do
    add(clouds,{x=i*80+rnd(28),y=18+rnd(16),r=4+rnd(6)})
  end

  bx,by,heading,speed,turn_rate,wake=0,0,0.25,0,0,{}
  widths=split("0,1,2,3,3.8,4.4,5,5.4,5.8,6,6.2,6.4,6.5,6.5,6.5,6.4,6.3,6.2,6,5.8,5.6,5.4,5")
  init_land()
  for i,isle in ipairs(route) do build_shore(isle,i) end
end

function _update()
  chart_isle=nil
  if home.visited and not ashore and btn(4) then
    for isle in all(route) do
      if not isle.visited then chart_isle=isle return end
    end
  end
  tick=(tick+1)%768
  if intro<1274 then
    intro+=1
    if intro==826 then sfx(10) end
    local n=thunder[intro]
    if n then
      if n<6 then flash,bolt=intro,bolt+4 end
      sfx(n)
      sfx(n+1)
    end
    return
  end
  if ashore then
    if ashore==final_isle and flr(px)==304 and abs(py+175)<36 then
      meet()
    else
      walk()
    end
    if ashore==home then play_fetch() end
    if ashore==ghost_isle then follow_ghost() end
    if ashore==lake_isle then update_fisherman() end
  else
    move_boat()
    foreach(route,check_landing)
  end
  tend()
end

function _draw()
  if chart_isle then
    chart(chart_isle)
  elseif intro<1274 then
    storm(intro)
  elseif ashore then
    if scene then clearing() else draw_shore() end
  else
    draw_sea()
  end
end
