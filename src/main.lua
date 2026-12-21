function _init()
  pal(3,140,1)
  pal(6,134,1)
  tick=0
  init_sea()
  init_boat()
end

function _update()
  tick=(tick+1)%768
  move_boat()
end

function _draw()
  draw_sea()
  draw_boat()
end
