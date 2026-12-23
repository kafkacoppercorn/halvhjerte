-- Halvhjerte: a moving boat with a full wake, then walking ashore.
-- The ocean reserves sprites 0..127 and the top-left 16x8 map.
-- omit src/fishing.lua
printh("budget reserve 128 16 8")
printh("budget expect sailing approach walking horizon meadow following markers")

function budget_scenes()
  local original=btn
  local key=2
  btn=function(i) return i==nil and 1<<key or i==key end
  for i=1,30 do _update() end
  budget_sample("sailing")
  by=-105/sea_scale
  budget_sample("approach")
  by=-115/sea_scale
  _update()
  key=0
  _update()
  if ashore then budget_sample("walking") end
  ashore,by,heading,speed,sailed,key=false,1500/sea_scale,0.75,1,1499,2
  _update()
  budget_sample("horizon")
  by=ghost_isle.y-47/sea_scale
  _update()
  if ashore==ghost_isle then budget_sample("meadow") end
  px,py=0,0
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
-- omit src/fetch.lua
printh("budget expect lake bite catch return_trip flowers planting garden night open_sea")

function budget_scenes()
  local original=btn
  local key=2
  btn=function(i) return i==nil and 1<<key or i==key end
  local function arrive(y,trip,isle)
    ashore,by,heading,speed,sailed,key=false,y,0.75,1,trip-1,2
    _update()
    by=isle.y-47/sea_scale
    _update()
  end
  home.visited=true
  arrive(1500/sea_scale,1500,ghost_isle)
  arrive(ghost_isle.y+2000/sea_scale,2000,lake_isle)
  if ashore==lake_isle then budget_sample("lake") end
  px,py=0,38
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
  if ashore==flower_isle then budget_sample("flowers") end
  py,key=61,5
  budget_sample("planting")
  -- Sample a dense mix from new shoots through shedding petals.
  for i=2,60 do
    local p=plots[i]
    if not p.age then
      p.age,p.col=i*10-1,13
      add(live,p)
    end
  end
  py,key=0,6
  budget_sample("garden")
  py,key=coast[0].s-1,3
  _update()
  if not ashore and light==3 then budget_sample("night") end
  bx,by,heading,speed,key=32767.95,1700,0,1,2
  budget_sample("open_sea")
  btn=original
end
