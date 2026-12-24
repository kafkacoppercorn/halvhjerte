local bearings=split("e,ne,n,nw,w,sw,s,se")

local function mark_island(isle,icon,rows)
  local delta=(heading-atan2(isle.x-bx,isle.y-by)+0.5)%1-0.5
  local x=64+mid(-43,flr(delta*160+0.5),43)
  -- Stack close markers without shifting either bearing.
  local dy=0
  while rows[x+dy*16] do dy+=10 end
  for i=x-11,x+11 do rows[i+dy*16]=true end
  if abs(delta)*160>43 then
    local s=sgn(delta)
    for i=0,2 do
      line(x+s*(7+i),17+i+dy,x+s*(7+i),21-i+dy,1)
    end
  end
  -- Slot 5 carries black details so colour 0 stays transparent.
  pal(5,0)
  -- The hut roof begins immediately below the ninth row.
  local n=isle.visited and 150+icon*2 or 184
  sspr(n%16*8,(n\16)*8,11,9,x-5,15+dy)
  pal(5,5)
end

function draw_compass()
  local pos=heading*160
  rectfill(18,2,110,14,1)
  rect(19,2,109,13,9)
  line(20,12,108,12,4)
  clip(21,3,87,9)
  line(21,11,107,11,15)
  -- pico-8 angles increase to port, so east appears right of north
  for i=flr(pos/5)-9,flr(pos/5)+9 do
    local x=64+flr(pos-i*5+0.5)
    line(x,11,x,9+i%2,15)
    if i%4==0 then
      local label=bearings[1+(i/4)%8]
      print(label,x+1-2*#label,4,i%32==8 and 8 or 7)
    end
  end
  clip()
  for i=0,2 do
    line(62+i,i+1,66-i,i+1,8)
    line(62+i,13-i,66-i,13-i,8)
  end
  local rows={}
  for i,isle in ipairs(islands) do
    mark_island(isle,i,rows)
  end
end
