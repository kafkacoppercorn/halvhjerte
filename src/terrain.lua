-- centre, radii, ground colour
local patches=number_rows([[-98,146,91,46,9
86,146,86,54,11
-16,173,46,35,11
-206,46,47,83,11
136,-97,98,57,9
-80,-147,75,38,11
7,83,47,38,4
194,66,61,41,4
-164,-55,74,60,14
-92,-60,47,34,14
74,-31,47,48,14
216,-12,39,47,14
-202,114,34,31,14]])

-- Each column is a stack of coloured spans, back to front.
-- Sand 10, grass 2, flowers 11, wheat 9, mud 4, pines 14,
-- river 12, lake 3 and the plank crossing 6.
function init_shore(isle,radius)
  isle.coast={}
  for x=-radius,radius do
    local h=sqrt(1-(x/306)^2)*232
    local n=flr(-h+sin(x/162)*18+sin(x/68)*6+sin(x/26)*2)
    local s=flr(h+sin(x/216)*22+cos(x/104)*10+sin(x/18)*2)
    if isle!=home then
      h=sqrt(1-(x/121)^2)*105
      n,s=flr(-h+sin(x/86)*9),flr(h+cos(x/63)*6)
    end
    local c={n=n,s=s}
    isle.coast[x]=c
    local function span(a,b,k)
      if a<=b then add(c,{flr(a),flr(b),k}) end
    end
    span(n,s,10)
    local inset=24+sin(x/124)*7
    local g,t=n+inset+6*cos(x/86),s-inset+6*sin(x/96)
    if isle==lake_isle or isle==flower_isle then
      if abs(x)<108 then span(g,t,2) end
      if isle==lake_isle and abs(x)<54 then
        local r=sqrt(1-(x/54)^2)*36
        span(-r,r,3)
      end
    elseif isle!=home then
      if abs(x)<108 then
        span(g,t,11)
        span(g+12,t-32,2)
      end
    else
      if abs(x)<294 then span(g,t,2) end
      -- irregular meadows, marsh and woodland
      for p in all(patches) do
        local f=(x-p[1])/p[3]
        if abs(f)<1 then
          local y=p[2]+5*sin(x/63)+2*cos(x/17)
          local r=p[4]*sqrt(1-f*f)+4*sin(x/43)+sin(x/9)
          span(max(g,y-r),min(t,y+r),p[5])
        end
      end
      if x>=-48 and x<296 then
        local y=50+sin(x/208)*24+cos(x/84)*6+max(0,x-272)*0.7
        local r=12+sin(x/54)*4
        local bend=mid(0,(abs(x-76)-4)/16,1)
        y,r=32+(y-32)*bend,12+(r-12)*bend
        span(y-r,min(s,x>=286 and s or y+r),12)
        if abs(x-76)<=3 then span(19,45,6) end
      end
      local f=(x+52)/64
      if abs(f)<1 then
        local y=50+sin(x/102)*8
        local r=52*sqrt(1-f*f)+sin(x/62)*4
        span(y-r,y+r,3)
      end
    end
  end
end

function ground(x,y)
  local c=coast[flr(x)]
  y=flr(y)
  if c and y>c.n and y<c.s then
    for i=#c,1,-1 do
      local p=c[i]
      if y>=p[1] and y<=p[2] then return p[3] end
    end
  end
  return 0
end

function walkable(x,y)
  local k=ground(x,y)
  return k!=0 and k!=3 and k!=14
end

function draw_terrain(cx,cy)
  local r=ashore==home and 304 or 120
  for x=max(-r,cx-64),min(r,cx+63) do
    local c=coast[x]
    line(x,c.n-5,x,c.s+5,12)
    line(x,c.n-1,x,c.s+1,7)
    for p in all(c) do
      line(x,p[1],x,p[2],p[3])
    end
  end
  if ashore==home then
    for y=19,45,3 do line(74,y,78,y,9) end
  end
  -- stagger detail in world space so it stays still under the camera
  for j=flr((cy-68)/6)*6,cy+72,6 do
    for i=flr((cx-68)/6)*6,cx+68,6 do
      local a=flr(1000*sin(i/97+j/71))%43
      local x,y=i+a%5,j+flr(a/5)%5
      local k=ground(x,y)
      if k==0 or k==3 or k==12 then
        local w=sin(a/43+tick/96)
        if w>0.8 then line(x,y,x+w*3,y,k==3 and 12 or 7) end
      elseif k==14 then
        line(x,y,x,y-3,4)
        for h=0,2 do
          local b=y-6+h*2
          line(x-h,b,x+h,b,1)
          line(x-h,b-1,x+h,b-1,1)
          line(x-h,b-1,x,b-1,2)
        end
        pset(x,y-7,11)
      elseif k==11 then
        line(x,y,x-1,y-2,2)
        local petal=a%3==0 and 7 or 13
        line(x-2,y-2,x,y-2,petal)
        pset(x-1,y-3,petal)
        pset(x+2,y,10)
      elseif k==9 then
        line(x,y,x+1,y-3,10)
        pset(x-1,y-2,15)
        pset(x+2,y,4)
      elseif k==4 and ashore==home then
        line(x,y,x+a%3,y,5)
        pset(x+2,y-2,9)
      elseif k==2 then
        if a%3==0 then
          line(x-1,y-1,x,y,11)
          pset(x+1,y-1,11)
        else
          pset(x,y,11)
        end
      elseif k==10 and a%3==0 then
        pset(x,y,9)
      end
    end
  end
end

-- A short spray of flecks stays behind in the surface just crossed.
flecks={[12]=7,[4]=9,[11]=2,[9]=4}

function stir(x,y)
  local col=flecks[ground(x,y)]
  if col then
    for i=1,2 do
      add(trail,{x,y,rnd(0.44)-0.22,rnd(0.44)-0.22,10+rnd(13),i==1 and col or 15})
    end
  end
end

function fade_trail()
  for p in all(trail) do
    p[1]+=p[3]
    p[2]+=p[4]
    p[5]-=1
    if p[5]<=0 then del(trail,p) end
  end
end
