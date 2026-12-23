function _init()
  pal(3,140,1)
  pal(2,139,1)
  pal(11,138,1)
  pal(14,131,1)
  tick=0
  init_sea()
  init_boat()
  init_land()
  init_shore()
  ashore=false
end

function _update()
  tick=(tick+1)%768
  if ashore then
    walk()
    play_fetch()
  else
    move_boat()
    check_landing()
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
