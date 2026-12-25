-- Cliff colours in rim order, sunlit and shaded.
local light=split("1,14,5,13,6,13,5,14")
local shadow=split("1,1,14,5,13,5,14,1")

function init_land()
  islands={}
  -- Rows give x,y and either pine scale or peak radius,height,lean.
  local function island(data,departure)
    local rocks={}
    for row in all(number_rows(data)) do
      local x,y,r,h,lean=unpack(row)
      if h then
        local rim={}
        for i=0,7 do
          local a=i/8+0.021
          local w=r*(0.99+0.1*sin(i*0.39+y*0.13))
          add(rim,{x=cos(a)*w,y=sin(a)*w,h=h*(0.91+0.09*cos(i*0.31+x*0.17))})
        end
        add(rocks,{x=x,y=y,r=r,h=h,lean=lean,rim=rim})
      else
        add(rocks,{x=x,y=y,tree=r})
      end
    end
    return {rocks=rocks,departure=departure}
  end
  home=island([[-12,-13,22,58,-5
12,-15,18,40,4
-24,0,12,24,-3
16,0,15,16,3
-4,1,13,12,0
32,-10,6,23,1
-33,8,5,7,0
29,13,6,6,1
-17,19,1.1
18,20,0.88]])
  ghost_isle=island([[0,-5,25,72,6
-22,4,12,17,-4
23,9,10,11,2
18,19,1.2]],0)
  lake_isle=island([[-17,-6,16,63,-5
17,-6,16,63,5
21,16,1]],0.75)
  flower_isle=island([[-20,-6,14,30,-4
0,-9,16,65,0
20,-6,14,30,4
19,18,1]])
  final_isle=island([[-7,0,24,65,0
-19,18,1
6,13,0.8]])
  add(final_isle.rocks,{x=23,y=-10,hut=true})
  route={home,ghost_isle,lake_isle,flower_isle,final_isle}
  trips=split("100,1500,2000,2500,3000")
end

-- fill a projected triangle in two horizontal bands
function face(a,b,c,col)
  if b.y<a.y then a,b=b,a end
  if c.y<a.y then a,c=c,a end
  if c.y<b.y then b,c=c,b end
  if c.y<0 or a.y>127 then return end
  local slope=(c.x-a.x)/max(1,c.y-a.y)
  local function band(p,q,limit)
    local d=(q.x-p.x)/max(1,q.y-p.y)
    for y=max(0,p.y),limit do
      line(a.x+(y-a.y)*slope,y,p.x+(y-p.y)*d,y,col)
    end
  end
  band(a,b,b.y-1)
  band(b,c,c.y)
end

function draw_rock(o,u,v)
  local function project(dx,dy,h)
    local s=96/(o.z+dx*u+dy*v)
    return {x=flr(64.5+(o.side+dy*u-dx*v)*s),y=flr(44.5+(25-h)*s)}
  end
  local base,cap={},{}
  for p in all(o.rim) do
    add(base,project(p.x,p.y,2))
    add(cap,project(p.x*0.49+o.lean,p.y*0.49,p.h))
  end
  local top=project(o.lean,0,o.h*1.04)
  for i=1,8 do
    local j=i%8+1
    local a,b,c,d=base[i],base[j],cap[j],cap[i]
    if b.x>a.x then
      local shade=shadow[i]
      face(a,b,c,shade)
      face(a,c,d,light[i])
      if o.h>12 then
        local m,n=(d.x+c.x)/2,(d.y+c.y)/2
        local h=min(o.h*0.18,7)*(96/o.z)
        line(m,n,m-1,n+h,2)
        line(m+1,n,m,n+h*0.65,2)
        line(d.x,d.y,d.x,d.y+h*0.6,14)
        line(a.x,a.y,a.x+1,a.y-h,shade)
      end
      line(d.x,d.y+1,c.x,c.y+1,2)
      line(d.x,d.y,c.x,c.y,11)
      line(a.x,a.y,b.x,b.y,14)
    end
  end
  for i=1,8 do
    local a,b=cap[i],cap[i%8+1]
    if (b.x-a.x)*(top.y-a.y)<(top.x-a.x)*(b.y-a.y) then
      face(a,b,top,i<5 and 2 or 11)
    end
  end
end

function beach(side,z)
  -- intersect each row of water with concentric rings of surf and sand
  local surf=42+sin(tick/64)
  for y=max(45,44+2400\(z+46)),min(127,44+2400/max(1,z-46)) do
    local s=(y-44)/25
    local dz=96/s-z
    local x=64+side*s
    local function strip(r,c)
      if abs(dz)<r then
        local w=sqrt(r*r-dz*dz)*s
        line(x-w,y,x+w,y,c)
      end
    end
    strip(46,12)
    strip(surf,7)
    strip(40,9)
    strip(39,15)
    strip(31,11)
    strip(27,2)
  end
end

function island_offset(isle)
  -- Clamp beyond the horizon before scaling up for local geometry.
  return mid(-16,isle.x-bx,16)*sea_scale,mid(-16,isle.y-by,16)*sea_scale
end

-- Count sailing, including coasting, but never the push off the beach.
function explore(distance)
  local n=#islands+1
  local dest=route[n]
  if not dest or n>1 and not route[n-1].visited then return end
  sailed+=distance
  if sailed<trips[n] then return end
  sailed=0

  -- Prefer straight ahead. Check both sides if a previous island blocks it.
  local a,best=heading,-1
  for turn in all({0,0.07,-0.07,0.035,-0.035}) do
    local b=heading+turn
    local u,v=direction(b)
    local gap=1000
    for isle in all(islands) do
      local x,y=island_offset(isle)
      local z=x*u+y*v
      if z>0 then
        local clearance=max(abs(y*u-x*v),z-530)
        if z<410 then clearance=max(120,clearance) end
        gap=min(gap,clearance)
      end
    end
    if gap>best then a,best=b,gap end
    if best>=160 then break end
  end
  dest.rotation=a-0.25
  local dx,dy=direction(a,530)
  dest.x,dest.y=bx+dx/sea_scale,by+dy/sea_scale
  add(islands,dest)
end

local function insert_by_depth(order,o)
  local k=1
  while order[k] and order[k].z>o.z do k+=1 end
  add(order,o,k)
end

local function draw_isle(isle)
  local z,side=isle.z,isle.side
  if z<1 or z>575 or abs(side)>z*0.67+58 then return end
  -- keep the beach clear of the stern as the camera passes over it
  side+=sgn(side)*max(0,30-z)*2
  -- Let the summit clear the horizon first, independent of the viewing angle.
  local drop=0
  if isle!=home or not home.visited then
    local d=sqrt(((z-44)/8)^2+(side/8)^2)*8
    if d>531 then return end
    drop=max(0,(d-430)\10)
    if drop>0 then
      clip(0,0,128,49)
      camera(0,-drop)
    end
  end
  beach(side,z)
  -- View each island in the frame fixed at discovery.
  local u,v=direction(heading-isle.rotation)
  local order={}
  for o in all(isle.rocks) do
    o.z=z+o.x*u+o.y*v
    o.side=side+o.y*u-o.x*v
    if o.z>25 and abs(o.side)<o.z*0.67+(o.r or 12)*1.25 then
      insert_by_depth(order,o)
    end
  end
  for o in all(order) do
    local s=96/o.z
    if o.hut then
      sspr(80,81,32,23,64+(o.side-11)*s,44+9*s,22*s,16*s)
    elseif o.tree then
      local h=18*s*o.tree
      sspr(96,112,13,16,64+o.side*s-h*0.4,44+24*s-h,h*0.8,h)
    else
      draw_rock(o,u,v)
    end
  end
  if drop>0 then
    camera()
    clip()
  end
end

function draw_land()
  local u,v=direction(heading)
  local order={}
  for isle in all(islands) do
    local i,j=island_offset(isle)
    isle.z,isle.side=44+i*u+j*v,j*u-i*v
    insert_by_depth(order,isle)
  end
  for isle in all(order) do draw_isle(isle) end
end
