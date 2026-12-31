-- omit src/storm.lua
-- Halvhjerte: a moving boat with a full wake, then walking ashore.
-- omit src/fishing.lua
printh("budget expect sailing approach walking horizon meadow following markers")

function budget_scenes()
  intro=1274
  local original=btn
  local key=5
  btn=function(i) return i==nil and 1<<key or i==key end
  for i=1,30 do _update() end
  budget_sample("sailing")
  explore(100)
  by=home.y+55/sea_scale
  budget_sample("approach")
  by=home.y+45/sea_scale
  _update()
  key=0
  _update()
  if ashore then budget_sample("walking") end
  ashore,by,heading,speed,sailed,key=false,1500/sea_scale,0.75,1,1499,5
  _update()
  budget_sample("horizon")
  by=ghost_isle.y-47/sea_scale
  _update()
  if ashore==ghost_isle then budget_sample("meadow") end
  px,py=gx+18,gy
  landing_input=0
  _update()
  if following then budget_sample("following") end
  ashore=false
  by=ghost_isle.y+100/sea_scale
  heading=0.25
  budget_sample("markers")
  btn=original
end

-- next probe
-- omit src/storm.lua
-- omit src/fetch.lua
printh("budget expect lake bite catch return_trip fourth_island departure fifth_island hut hut_approach open_sea")

function budget_scenes()
  intro=1274
  local original=btn
  local key=5
  btn=function(i) return i==nil and 1<<key or i==key end
  local function arrive(y,trip,isle)
    ashore,by,heading,speed,sailed,key=false,y,0.75,1,trip-1,5
    _update()
    by=isle.y-47/sea_scale
    _update()
  end
  explore(100)
  home.visited=true
  arrive(1500/sea_scale,1500,ghost_isle)
  arrive(ghost_isle.y+2000/sea_scale,2000,lake_isle)
  key=6 -- Release X after sailing before pressing it to fish.
  if ashore==lake_isle then budget_sample("lake") end
  px,py=fx-9,fy+2
  encounter=134
  _update() -- Finish the greeting before casting.
  key=5
  _update()
  key=6
  for i=1,6 do _update() end
  bite=20
  budget_sample("bite")
  key=5
  _update()
  key=6
  if caught then budget_sample("catch") end
  ashore=false
  by=lake_isle.y+100/sea_scale
  heading=0.25
  budget_sample("return_trip")
  arrive(lake_isle.y+2500/sea_scale,2500,flower_isle)
  if ashore==flower_isle then budget_sample("fourth_island") end
  py,key=coast[0].s-1,3
  _update()
  if not ashore then budget_sample("departure") end
  arrive(flower_isle.y+3000/sea_scale,3000,final_isle)
  if ashore==final_isle then
    budget_sample("fifth_island")
    px,py,key=hut_x,hut_y+12,6
    budget_sample("hut")
  end
  ashore,by,heading=false,final_isle.y-55/sea_scale,0.75
  budget_sample("hut_approach")
  bx,by,heading,speed,key=32767.95,1700,0,1,5
  budget_sample("open_sea")
  btn=original
end

-- next probe
-- omit src/fetch.lua
-- omit src/fishing.lua
printh("budget expect lightning mist clearing greeting reunion cabin fade title")
function budget_scenes()
  intro=23
  budget_sample("lightning")
  intro=1048
  budget_sample("mist")
  intro=1274
  for i=1,5 do
    by-=trips[i]/64
    explore(trips[i])
    route[i].visited=true
  end
  by=final_isle.y+0.7
  check_landing(final_isle)
  px,py=304,-175
  budget_sample("clearing")
  scene=50
  budget_sample("greeting")
  scene=89
  budget_sample("reunion")
  scene=120
  budget_sample("cabin")
  scene=161
  budget_sample("fade")
  scene=199
  budget_sample("title")
end
