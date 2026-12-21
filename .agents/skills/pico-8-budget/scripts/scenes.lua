-- Halvhjerte: a moving boat with a full wake, then walking ashore.
-- The ocean reserves sprites 0..127 and the top-left 16x8 map.
printh("budget reserve 128 16 8")
printh("budget expect sailing approach walking")

function budget_scenes()
  local original=btn
  btn=function(i) return i==2 end
  for i=1,30 do _update() end
  budget_sample("sailing")
  by=1152-105
  budget_sample("approach")
  by=1152-115
  _update()
  if ashore then budget_sample("walking") end
  btn=original
end
