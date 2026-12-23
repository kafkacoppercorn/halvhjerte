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
  tick=0
  init_sea()
  init_boat()
  init_land()
  sailed=0
  init_shore(home,304)
  init_shore(ghost_isle,120)
  init_shore(lake_isle,120)
  init_shore(flower_isle,120)
  init_garden()
  ashore=false
end

function _update()
  tick=(tick+1)%768
  if ashore then
    walk()
    if ashore==home then play_fetch() end
    if ashore==ghost_isle then follow_ghost() end
  else
    explore(move_boat())
    for isle in all(islands) do check_landing(isle) end
  end
  tend()
end

function _draw()
  if ashore then
    draw_shore()
  else
    draw_sea()
    draw_land()
    draw_boat()
    draw_compass()
  end
end
