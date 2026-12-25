-- Temporary fetch playtest just north of the eastern pines.
local start=_init
function _init()
  start()
  explore(100)
  by=home.y+0.7
  check_landing(home)
  px,py,dogx,dogy=216,-83,234,-83
end
