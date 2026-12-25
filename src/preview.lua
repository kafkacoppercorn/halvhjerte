-- Temporary fetch playtest on the northeast beach.
local start=_init
function _init()
  start()
  explore(100)
  by=home.y+0.7
  check_landing(home)
  px,py=182,coast[182].n+12
end
