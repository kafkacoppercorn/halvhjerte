-- Temporary start west of the clearing.
local start=_init
function _init()
  start()
  for i=1,5 do
    by-=trips[i]/64
    explore(trips[i])
    route[i].visited=true
  end
  by=final_isle.y+0.7
  check_landing(final_isle)
  px,py=276,-175
end
