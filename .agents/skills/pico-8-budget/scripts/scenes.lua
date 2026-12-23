-- Halvhjerte: a moving boat with a full wake, then walking ashore.
-- The ocean reserves sprites 0..127 and the top-left 16x8 map.
printh("budget reserve 128 16 8")
printh("budget expect sailing approach walking horizon meadow following markers lake return_trip")

function budget_scenes()
  local original=btn
  btn=function(i) return i==nil and 4 or i==2 end
  for i=1,30 do _update() end
  budget_sample("sailing")
  by=8192-105
  budget_sample("approach")
  by=8192-115
  _update()
  btn=function(i) return i==nil and 1 or i==0 end
  _update()
  if ashore then budget_sample("walking") end
  ashore=false
  by=1500
  heading=0.75
  speed=1
  sailed=1499
  btn=function(i) return i==nil and 4 or i==2 end
  _update()
  budget_sample("horizon")
  by=ghost_isle.y-47
  _update()
  if ashore==ghost_isle then budget_sample("meadow") end
  px,py=0,0
  landing_input=0
  _update()
  if following then budget_sample("following") end
  ashore=false
  by=ghost_isle.y+100
  heading=0.25
  budget_sample("markers")
  by=ghost_isle.y+2000
  heading=0.75
  speed=1
  sailed=1999
  _update()
  by=lake_isle.y-47
  _update()
  if ashore==lake_isle then budget_sample("lake") end
  ashore=false
  by=lake_isle.y+100
  heading=0.25
  budget_sample("return_trip")
  btn=original
end
