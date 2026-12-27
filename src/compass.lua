local bearings=split("e,ne,n,nw,w,sw,s,se")

local frame=sketch([[3,1,18,2,110,14
4,9,19,2,109,13
1,4,20,12,108,12
1,15,21,11,107,11]])
local needle=sketch([[1,8,62,1,66,1
1,8,62,13,66,13
1,8,63,2,65,2
1,8,63,12,65,12
1,8,64,3,64,3
1,8,64,11,64,11]])

local corners=sketch([[5,4,9,11,3
5,4,118,11,3
5,4,9,116,3
5,4,118,116,3]])

local function chart(isle)
  cls(1)
  for x=3,124 do
    local k=sin(x/19)*1.5+sin(x/7)
    line(x,4+k,x,124-k,4)
    line(x,5+k,x,122-k,15)
  end
  for i=1,82 do pset(5+i*79%118,7+i*i%114,9) end
  rect(7,9,120,118,4)
  rect(9,11,118,116,9)
  corners(0,0)
  for i=1,20 do spr(229,13+i*37%96,14+i*53%93) end
  local rose=bx<10 and by>28 and 96 or 15
  spr(190,rose,93,2,2)
  print("n",rose+6,86,4)

  -- North up. Widen the sheet only when the boat strays beyond the islands.
  local x,y=bx-34,by-15
  local s=45/max(36,box_distance(x,y))
  local a,b=57+(isle.x-34)*s,60+(isle.y-15)*s
  x,y=57+x*s,60+y*s
  if box_distance(x-a,y-b)<12 then
    spr(235,a+6,b+3)
    pset(x+7,y+4,1)
  else
    spr(254,a,b,2,1)
    spr(144,x,y,2,1)
    spr(249,a,b,2,1)
  end
end

function draw_compass()
  local pos=heading*160
  frame(0,0)
  clip(21,3,87,9)
  -- pico-8 angles increase to port, so east appears right of north
  for i=pos\5-9,pos\5+9 do
    local x=64+flr(pos-i*5+0.5)
    line(x,11,x,9+i%2,15)
    if i%4==0 then
      local label=bearings[1+(i/4)%8]
      print(label,x+1-2*#label,4,i%32==8 and 8 or 7)
    end
  end
  clip()
  needle(0,0)

  -- Sort by the signed bearing before clamping to the screen.
  local order,x={},3
  for i,isle in ipairs(route) do
    if isle==home or isle.visited then
      insert_by_depth(order,{
        z=80-(pos-atan2(isle.x-bx,isle.y-by)*160+80)%160,
        n=isle.visited and 150+i*2 or 184
      })
    end
  end
  pal(5,0)
  for i,o in ipairs(order) do
    -- Split a cluster's displacement across both sides of its bearings.
    local z=o.z
    for j=i+1,#order do
      z=max(z,order[j].z+12*(j-i))
    end
    x=mid(x+12,64.5-(o.z+z)/2,113-(#order-i)*12)
    if abs(o.z)>43 then
      for j=0,2 do
        local a=64-sgn(o.z)*(56+j)
        line(a,17+j,a,21-j,1)
      end
    end
    sspr(o.n%16*8,(o.n\16)*8,11,9,x-5,15)
  end
  pal(5,5)
end
