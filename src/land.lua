-- local coordinates in the island's east/south plane
function init_land()
  rocks={}
  local shades={1,14,5,13,6,13,5,14}
  local function peak(x,y,r,h,lean)
    local rim={}
    for i=0,7 do
      local a=i/8+0.021
      local w=r*(0.99+0.1*sin(i*0.39+y*0.13))
      local dx,dy=cos(a)*w,sin(a)*w
      add(rim,{x=dx,y=dy,h=h*(0.91+0.09*cos(i*0.31+x*0.17)),
        c=shades[i+1]})
    end
    add(rocks,{x=x,y=y,r=r,h=h,lean=lean,rim=rim})
  end
  peak(-12,-13,22,58,-5)
  peak(12,-15,18,40,4)
  peak(-24,0,12,24,-3)
  peak(16,0,15,16,3)
  peak(-4,1,13,12,0)
  peak(32,-10,6,23,1)
  peak(-33,8,5,7,0)
  peak(29,13,6,6,1)
  add(rocks,{x=-17,y=19,tree=1.1})
  add(rocks,{x=18,y=20,tree=0.88})
end

-- fill a projected triangle in two horizontal bands
function face(a,b,c,col)
  if b[2]<a[2] then a,b=b,a end
  if c[2]<a[2] then a,c=c,a end
  if c[2]<b[2] then b,c=c,b end
  if c[2]<0 or a[2]>127 then return end
  local slope=(c[1]-a[1])/max(1,c[2]-a[2])
  local function band(p,q,limit)
    local d=(q[1]-p[1])/max(1,q[2]-p[2])
    for y=max(0,p[2]),limit do
      line(a[1]+(y-a[2])*slope,y,p[1]+(y-p[2])*d,y,col)
    end
  end
  band(a,b,b[2]-1)
  band(b,c,c[2])
end

function draw_rock(o,u,v)
  local function project(dx,dy,h)
    local s=96/(o.z+dx*u+dy*v)
    return {flr(64+(o.side+dy*u-dx*v)*s+0.5),flr(44+(25-h)*s+0.5)}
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
    if b[1]>a[1] then
      local col=o.rim[i].c
      local shade=col==6 and 13 or col==13 and 5 or col==5 and 14 or 1
      face(a,b,c,shade)
      face(a,c,d,col)
      local depth=96/o.z
      local m=(d[1]+c[1])/2
      local n=(d[2]+c[2])/2
      if o.h>12 then
        local h=min(o.h*0.18,7)*depth
        line(m,n,m-1,n+h,2)
        line(m+1,n,m,n+h*0.65,2)
        line(d[1],d[2],d[1],d[2]+h*0.6,14)
        line(a[1],a[2],a[1]+1,a[2]-h,shade)
      end
      line(d[1],d[2]+1,c[1],c[2]+1,2)
      line(d[1],d[2],c[1],c[2],11)
      line(a[1],a[2],b[1],b[2],14)
    end
  end
  for i=1,8 do
    local a,b=cap[i],cap[i%8+1]
    if (b[1]-a[1])*(top[2]-a[2])<(top[1]-a[1])*(b[2]-a[2]) then
      face(a,b,top,i<5 and 2 or 11)
    end
  end
end

function beach(side,z)
  -- intersect each row of water with concentric rings of surf and sand
  local surf=42+sin(tick/64)
  for y=max(45,flr(44+2400/(z+46))),min(127,44+2400/max(1,z-46)) do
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

function palm(x,y,s)
  local a,b=x+3*s,y-15*s
  line(x,y,a,b,4)
  line(x+s,y,a+s,b,9)
  for i=-1,1,2 do
    for j=-1,1 do
      local h=b+j*4*s
      local t=a+i*(9-abs(j)*3)*s
      line(a,b,t,h,14)
      line(a,b-s,t,h-s,2)
      line(a,b-s*2,t,h-s,11)
      line(t,h-s,t+i*2*s,h+2*s,11)
      line(t,h,t+i*s,h+3*s,14)
    end
  end
  circfill(a,b,s,4)
end

function island_offset()
  return (576-bx)%1152-576,(416-by)%1152-576
end

function draw_land()
  local u,v=cos(heading),sin(heading)
  local i,j=island_offset()
  local z,side=44+i*u+j*v,j*u-i*v
  if z<1 or z>575 or abs(side)>z*0.67+58 then return end
  -- keep the beach clear of the stern as the camera passes over it
  local back=sgn(side)*max(0,30-z)*2
  side+=back
  beach(side,z)
  local order={}
  for o in all(rocks) do
    o.z=z+o.x*u+o.y*v
    o.side=side+o.y*u-o.x*v
    if o.z>25 and abs(o.side)<o.z*0.67+(o.r or 12)*1.25 then
      local k=1
      while order[k] and order[k].z>o.z do k+=1 end
      add(order,o,k)
    end
  end
  for o in all(order) do
    if o.tree then
      local s=96/o.z
      palm(64+o.side*s,44+24*s,s*o.tree)
    else
      draw_rock(o,u,v)
    end
  end
end
