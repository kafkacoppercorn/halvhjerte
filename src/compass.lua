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

local function chart(isle)
  cls(1)
  circfill(64,64,59,12)
  for r=20,60,20 do circ(64,64,r,1) end
  circ(64,64,61,9)
  for i=0,31 do
    local u,v=direction(i/32)
    line(64+59*u,64+59*v,64+56*u,64+56*v,1)
  end
  local x,y=isle.x-bx,isle.y-by
  local a=atan2(x,y)-heading+0.25
  local range=sqrt(min(64,abs(x))^2+min(64,abs(y))^2)
  local d=min(48,17+range*0.65)
  local u,v=direction(a)
  local ink=v<0 and abs(u)*range<0.7 and 10 or 8
  for i=0,3 do line(61+i,4+i,67-i,4+i,ink) end
  for i=11,d-7,4 do pset(64+u*i,64+v*i,7) end
  x,y=64+u*d,64+v*d
  circfill(x,y,6,9)
  circfill(x,y,5,2)
  print("?",x-1,y-2,7)
  spr(222,58,58,2,2)
  line(64,55,64,51,ink)
end

function draw_compass()
  local target
  for isle in all(route) do
    if not isle.visited then target=isle break end
  end
  if target and home.visited then
    if btn(4) then
      read_map=true
      chart(target)
      return
    end
    if not read_map then
      rectfill(36,117,91,125,1)
      print("hold z for map",37,119,7)
    end
  end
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
