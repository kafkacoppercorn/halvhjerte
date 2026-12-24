local masks=split("-32768,-32736,-24544,-24416,-23392,-23391,-23135,-23131,-6747,-6731,-2635,-2571,-523,-521,-9")

-- Stage 1 shows the sailor alone, 2 shows both, 3-17 fade over 15 frames.
function advance_hearts(stage)
  if stage and stage>2 then
    if stage==17 then return nil end
    return stage+1
  end
  return stage
end

function heart_ink(stage)
  pal(1,0)
  if stage>2 then
    for i=0,15 do pal(i,i,2) end
    fillp(masks[stage-2]+0.75)
  end
end

function draw_hearts(x,y,stage,offset,solo)
  -- Mirror the bubble so both jigsaw tabs point inward.
  local function bubble(a,b,side)
    spr(148,a-16+offset*side,b-33,4,4,side>0)
  end
  heart_ink(stage)
  local side=sgn(px-x)
  bubble(px,py,side)
  if stage>=2 and not solo then bubble(x,y,-side) end
  fillp()
  pal(1,1)
end
