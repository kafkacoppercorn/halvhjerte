-- Trace the arrival bearing from open water onto the overhead beach.
function find_beach(a)
  local u,v=cos(a),sin(a)
  for r=170,85,-1 do
    local x,y=flr(r*u+0.5),flr(r*v+0.5)
    local c=coast[x]
    if c and y>=c.n and y<=c.s then
      -- Reject a river mouth or a strip too narrow to walk back.
      for i=3,9 do
        if not walkable(x-i*u+0.5,y-i*v+0.5) then return false end
      end
      shore_x,shore_y=x,y
      px,py=flr(x-9*u+0.5),flr(y-9*v+0.5)
      moor_x,moor_y=x+6*u,y+6*v
      foot_heading=(a+0.5)%1
      return true
    end
  end
end

-- island centre is 160 units north of the starting boat
function check_landing()
  local x,y=(bx+576)%1152-576,(by+736)%1152-576
  if abs(x)<48 and abs(y)<48 and x*x+y*y<=48*48 then
    ashore=true
    landing_input=btn()&15
    heading=atan2(x,y)
    local offset=0
    while not find_beach(heading+offset) do
      offset=offset>0 and -offset or 1/128-offset
    end
    steps=0
    pal(10,135,1)
    meet_dog()
    speed,turn_rate=0,0
    wake={}
  end
end

function walk()
  if landing_input!=0 then
    if (btn()&15)==landing_input then return end
    landing_input=0
  end
  local dx,dy=0,0
  if btn(0) then dx-=1 end
  if btn(1) then dx+=1 end
  if btn(2) then dy-=1 end
  if btn(3) then dy+=1 end
  if fetch=="held" and (btn(5) or charge>0) then
    if dx!=0 or dy!=0 then foot_heading=atan2(dx,dy) end
    steps=0
    return
  end
  local s=dx*dy==0 and 1 or 0.707
  local x,y=px+dx*s,py+dy*s
  local u,v=x-shore_x,y-shore_y
  if abs(u)<=5 and abs(v)<=5 and u*u+v*v<=25 and
    dx*(moor_x-px)+dy*(moor_y-py)>0 and not walkable(x,y) then
    pal(10,10,1)
    -- push off beyond the landing radius, facing out
    bx=(bx+5*cos(heading))%1152
    by=(by+5*sin(heading))%1152
    ashore=false
  else
    if walkable(x,py) then px=x end
    if walkable(px,y) then py=y end
    if dx!=0 or dy!=0 then
      foot_heading=atan2(dx,dy)
      steps=(steps+1)%12
    else
      steps=0
    end
  end
end

-- vertical spans shared by drawing and collision
function init_shore()
  coast={}
  for x=-152,152 do
    local h=sqrt(1-(x/153)^2)*116
    local a=sin(x/81)*9+sin(x/34)*3+sin(x/13)
    local b=sin(x/108)*11+cos(x/52)*5+sin(x/9)
    local c={n=flr(-h+a),s=flr(h+b)}
    local inset=19+sin(x/62)*5
    c.g=flr(c.n+inset+4*cos(x/43))
    c.t=flr(c.s-inset+4*sin(x/48))
    -- lake and winding outflow to the east
    if x>=-57 and x<148 then
      local y=25+sin(x/104)*12+cos(x/42)*3
      local r=5+sin(x/27)*2
      if x<5 then
        local f=(x+26)/32
        r=max(r,26*sqrt(1-f*f)+sin(x/31)*2)
        y=25+sin(x/51)*4
      end
      if abs(x-38)<=6 then
        y,r=16,6
      end
      if x>126 then
        y+=max(0,x-136)*0.7
        r+=max(0,x-136)*0.3
      end
      c.a=flr(y-r)
      c.b=min(c.s+5,flr(y+r))
      if x>=143 then c.b=c.s+5 end
    end
    coast[x]=c
  end
end

function walkable(x,y)
  x,y=flr(x),flr(y)
  local c=coast[x]
  if not c or y<c.n+1 or y>c.s-1 then return false end
  return not c.a or y<c.a or y>c.b or abs(x-38)<=3
end

function terrain(x,c)
  line(x,c.n-5,x,c.s+5,12)
  line(x,c.n-1,x,c.s+1,7)
  line(x,c.n,x,c.s,10)
  if c.g<c.t and abs(x)<148 then
    line(x,c.g-2,x,c.t+2,11)
    line(x,c.g,x,c.t,2)
  end
  if c.a then
    line(x,c.a-1,x,c.b+1,11)
    line(x,c.a,x,c.b,12)
    if c.b-c.a>16 then line(x,c.a+4,x,c.b-4,3) end
    if abs(x-38)<=3 then
      line(x,8,x,24,4)
      if abs(x-38)<3 then
        for y=8,23,3 do line(x,y,x,y+1,9) end
      end
    end
  end
end

function draw_shore()
  cls(3)
  local cx,cy=flr(px),flr(py)
  camera(cx-64,cy-64)
  for x=max(-152,cx-64),min(152,cx+63) do
    terrain(x,coast[x])
  end
  -- scattered marks stay attached to the ground
  for x=flr(cx/8)*8-64,cx+64,8 do
    for y=flr(cy/8)*8-64,cy+64,8 do
      local i=x+flr(y/8)%2*4
      local j=y+sin(x/36)*2
      local c=coast[i]
      if not c or j<c.n-5 or j>c.s+5 or
        (c.a and j>=c.a and j<=c.b and abs(i-38)>5) then
        local k=sin(i/41+j/31+tick/96)
        if k>0.25 then line(i,j,i+4*k,j,7) end
      elseif j>=c.g and j<c.t then
        pset(i,j,11)
      elseif j>c.n and j<c.s then
        pset(i,j,9)
      end
    end
  end
  for i=1,130 do
    local x,y=i*113%281-140,i*61%211-105
    local c=coast[x]
    if abs(x-cx)<69 and abs(y-cy)<70 and y>c.g and y<c.t and walkable(x,y) then
      if i%4==0 then
        line(x-2,y,x+2,y,14)
        circfill(x,y-1,2,5)
        line(x-1,y-2,x,y-2,6)
      else
        line(x,y,x-2,y-2,14)
        line(x,y,x+1,y-2,11)
        if i%3==0 then pset(x-1,y-3,7) end
      end
    end
  end

  for i=1,18 do
    local x,y=i*79%225-112,i*37%102-49
    if (y<0 or y>39) and walkable(x,y) then
      line(x,y,x+3,y,14)
      line(x,y,x+1,y-5,4)
      for j=-1,1,2 do
        line(x+1,y-6,x+1+j*4,y-4,14)
        line(x+1,y-7,x+1+j*3,y-5,11)
        line(x+1,y-6,x+1+j*2,y-8,14)
      end
    end
  end

  -- mooring and traveller
  camera(cx-64-flr(moor_x),cy-64)
  local m=moor_y+sin(tick/96)
  ovalfill(-4,m-6,4,m+6,1)
  ovalfill(-3,m-5,3,m+5,9)
  for i=0,6 do line(0,m-5+i,-i,m-5+i,7) end
  line(0,m-5,0,m+3,4)
  pennant(0,m-6,0.25,4,1)
  camera(cx-64,cy-64)

  pset(cx,cy-3,1)
  line(cx,cy-2,cx,cy-1,8)
  pset(cx+1,cy-1,8)
  pset(cx+(steps<6 and 0 or 1),cy,1)
  draw_fetch()
  camera()
end
