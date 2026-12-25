-- Temporary fishing start with the first three islands on the compass.
local start=_init
function _init()
  start()
  for i=1,3 do
    by-=trips[i]/64
    explore(trips[i])
    route[i].visited=true
  end
  by=lake_isle.y+0.7
  check_landing(lake_isle)
  px,py=fx-9,fy+2
end
