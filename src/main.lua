-- Display colours 1..15 in pairs: sea, then shore. Keep the red shirt visible.
local palettes=split([[1,139,140,4,5,6,7,8,9,10,138,12,13,131,15
1,139,140,4,5,6,7,8,9,135,138,12,14,131,15
1,3,140,4,5,134,15,8,9,135,139,143,13,131,15
1,3,140,4,5,134,15,8,9,15,139,12,143,131,15
129,3,1,4,133,134,15,8,137,15,139,13,5,131,143
129,3,1,4,133,134,15,8,137,134,139,140,142,131,143
129,131,1,133,5,13,6,8,4,134,3,140,5,1,134
129,131,1,133,5,13,6,8,4,13,3,140,134,1,134
0,131,129,130,133,5,13,8,4,134,3,1,5,1,134
0,131,129,130,133,5,13,8,4,5,3,1,134,1,134]], "\n",false)

function daylight(i)
  pal(split(palettes[i]),1)
end

function _init()
  debug_mode=false
  menuitem(0x301,"debug mode: off",function()
    debug_mode=not debug_mode
    menuitem(nil,"debug mode: "..(debug_mode and "on" or "off"))
    return true
  end)
  light=1
  daylight(light)
  tick=0
  init_sea()
  init_boat()
  init_land()
  sailed=0
  init_shore(home,304)
  init_shore(ghost_isle,120)
  init_shore(lake_isle,120)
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
