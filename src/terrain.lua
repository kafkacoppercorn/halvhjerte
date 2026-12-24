-- Each column is a stack of coloured spans, back to front.
-- Sand 10, grass 2, flowers 11, wheat 9, mud 4, pines 14,
-- river 12 and lake 3.
local function init_shore(isle,data,scale)
  local patches=number_rows(data)
  scale=scale or 1
  isle.width=304*scale
  isle.coast={}
  for x=-isle.width,isle.width,scale do
    local h=sqrt(1-(x/(306*scale))^2)*232*scale
    local n=flr(-h+sin(x/162)*18+sin(x/68)*6+sin(x/26)*2)
    local s=flr(h+sin(x/216)*22+cos(x/104)*10+sin(x/18)*2)
    local c={n=n,s=s}
    -- Neighbouring columns share a strip on the larger island.
    isle.coast[x]=c
    if scale==2 and x<isle.width then isle.coast[x+1]=c end
    local function span(a,b,k)
      if a<=b then add(c,{flr(a),flr(b),k}) end
    end
    span(n,s,10)
    local inset=24+sin(x/124)*7
    local g,t=n+inset+6*cos(x/86),s-inset+6*sin(x/96)
    if abs(x)<294*scale then span(g,t,2) end
    -- irregular meadows, marsh and woodland
    for p in all(patches) do
      local f=(x-p[1])/p[3]
      if abs(f)<1 then
        local y=p[2]+5*sin(x/63)+2*cos(x/17)
        local r=p[4]*sqrt(1-f*f)+4*sin(x/43)+sin(x/9)
        span(max(g,y-r),min(t,y+r),p[5])
      end
    end
    if isle==lake_isle and abs(x)<54 then
      local r=sqrt(1-(x/54)^2)*36
      span(-r,r,3)
    elseif isle==home then
      if x>=-48 and x<296 then
        local y=50+sin(x/208)*24+cos(x/84)*6+max(0,x-272)*0.7
        local r=12+sin(x/54)*4
        span(y-r,min(s,x>=286 and s or y+r),12)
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

function init_shores()
  -- Centre, radii and ground colour for each patch, back to front.
  init_shore(home,[[-98,146,91,46,9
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

  -- Flower glades around a sheltered clearing.
  init_shore(ghost_isle,[[12,171,94,44,11
84,98,57,79,11
-110,68,64,96,11
-196,-36,62,81,11
165,-78,91,57,11
-42,-145,119,51,11
-24,98,57,44,14
-115,-12,62,59,14
-72,-80,64,42,14
62,-97,88,37,14
139,10,57,71,14
-213,67,39,45,14
225,-31,30,51,14]])

  -- Wet ground at the south bank, woods on the far shore.
  init_shore(lake_isle,[[-102,145,82,42,9
124,120,67,37,9
-28,159,40,52,4
44,110,59,34,4
-52,58,68,38,4
56,24,44,23,4
-164,-4,45,81,4
-178,-99,58,40,14
-66,-126,79,55,14
48,-154,67,37,14
149,-82,47,63,14
210,38,45,51,14
86,-60,42,22,11]])

  -- Wide wheat fields divided by a chain of ponds.
  init_shore(flower_isle,[[-61,163,108,58,9
112,129,93,61,9
-172,41,88,74,9
205,-30,65,58,9
-87,-116,97,62,9
77,-145,89,68,9
-172,112,44,32,11
127,-68,72,37,11
-29,54,81,35,11
-119,-35,47,19,3
-28,52,51,21,3
77,64,35,18,3
-226,-50,33,56,14
172,44,32,36,14]])
  -- Broad fields and wetlands, then wooded ridges and lakes.
  -- The last four patches carve a winding way into the clearing.
  init_shore(final_isle,[[-86,373,168,53,11
143,337,108,66,9
312,232,121,97,11
-282,227,134,105,9
-423,100,107,94,11
-472,-53,93,76,9
-300,-230,144,72,11
-102,-334,165,73,9
142,-345,125,56,11
-27,84,115,98,11
-171,-66,104,144,9
474,31,86,121,9
-21,254,111,52,4
-341,45,120,54,4
177,92,139,92,4
-25,-187,93,62,4
-140,234,159,18,12
-254,192,23,61,12
-285,130,61,18,12
-339,78,20,76,12
-369,7,90,55,3
-182,272,74,46,14
-19,284,113,49,14
42,228,74,36,14
-205,82,91,53,14
-459,-129,54,74,14
-267,-143,76,93,14
-201,-254,62,54,14
-61,-246,56,88,14
45,-291,94,48,14
-71,-59,84,78,3
-8,-125,45,75,3
155,202,47,83,14
222,102,107,61,3
338,73,71,41,3
396,184,59,68,14
309,289,62,49,14
311,-155,191,148,14
178,-273,54,64,14
144,-83,111,24,11
231,-131,23,70,2
278,-177,76,20,2
356,-165,57,46,11]],2)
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

local hut_x,hut_y=356,-165

-- Temporary shore copy for design playtests. Only one can be in view.
local function hut_position()
  if py>150 then return 24,coast[0].s-34 end
  return hut_x,hut_y
end

function walkable(x,y)
  if ashore==final_isle then
    local hx,hy=hut_position()
    if abs(x-hx)<12 and abs(y-hy)<5 then return false end
  end
  if ashore==lake_isle and abs(x-fx)<3 and abs(y-fy)<3 then return false end
  local k=ground(x,y)
  return k!=0 and k!=3 and k!=14
end

-- Three variants per ground colour, indexed by colour then a%3.
-- Zero leaves the ground bare. Water glints still animate separately.
local details=split("0,0,0,0,0,0,215,216,216,0,0,0,212,213,214,0,0,0,0,0,0,0,0,0,0,0,0,211,211,211,217,0,0,209,210,210,0,0,0,0,0,0,208,208,208")

function draw_terrain(cx,cy)
  for x=max(-ashore.width,cx-64),min(ashore.width,cx+63) do
    local c=coast[x]
    line(x,c.n-5,x,c.s+5,12)
    line(x,c.n-1,x,c.s+1,7)
    for p in all(c) do
      line(x,p[1],x,p[2],p[3])
    end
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
      else
        -- Keep the original line clipping at the edge of the screen.
        if k==11 then line(x,y,x-1,y-2,2) end
        local tile=details[k*3+a%3+1]
        if tile!=0 then spr(tile,x-3,y-7) end
      end
    end
  end
end

-- A short spray of flecks stays behind in the surface just crossed.
-- Indexed by ground colour + 1. Zero leaves no trail.
local flecks=split("0,0,0,7,9,0,0,0,0,4,0,2,7,0,0")

function stir(x,y)
  local col=flecks[ground(x,y)+1]
  if col!=0 then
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
