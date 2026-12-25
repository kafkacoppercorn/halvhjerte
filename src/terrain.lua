local landscapes={
  {
    "-68,-205,-262,-396,-431,-386,-327,-339,-260,-174,-192,-284,-317,-269,-164,-148,-99",
    "-68,55,114,252,268,203,295,352,405,429,384,287,278,201,60,-4,-99",
    0,
    "-125,-125,-125,-125,-125,-125,-125,-116,-65,-43,32,12,-30,18,3,1,1"
  },
  {
    "85,-87,-148,-262,-354,-326,-249,-349,-385,-421,-398,-294,-169,-223,-168,-30,34",
    "85,209,309,372,414,358,166,199,258,263,348,416,390,287,291,222,34",
    37
  },
  {
    "-105,-226,-249,-192,-267,-306,-409,-436,-389,-363,-320,-354,-270,-136,-118,-67,63",
    "-105,-22,27,140,225,172,221,290,365,333,381,420,360,219,182,168,63",
    96
  },
  {
    "45,-109,-141,-187,-325,-376,-372,-433,-403,-279,-231,-142,-84,-146,-204,-150,-42",
    "45,117,186,261,236,302,402,445,401,246,110,148,220,267,216,105,-42",
    [[-442,27,124,91,9
-345,92,114,119,9
-201,122,98,125,9
-147,254,91,67,9
-25,251,93,39,9
17,117,98,103,9
103,21,75,53,9
-284,-255,112,49,9
-201,-213,96,90,9
-90,-303,111,61,9
-73,-227,42,87,9
336,132,116,79,9
423,68,83,94,9
499,-28,55,47,9
-420,-53,96,44,14
-337,-73,58,93,14
-287,-19,93,54,14
-148,98,55,63,14
-133,198,42,79,14
-82,144,77,33,14
71,-149,73,72,14
114,-90,105,47,14
163,-42,44,69,14
343,-47,64,61,14
380,-93,64,41,14
-276,51,125,42,11
-209,12,67,48,11
-169,-40,72,52,11
-88,-88,107,55,11
-6,-156,62,74,11
31,-241,68,33,11
-230,33,43,20,3
-164,-19,35,35,3
-132,-40,37,18,3
-64,-76,32,25,3
-20,-121,21,18,3
5,-169,36,31,3
-295,151,64,24,11
-40,210,61,29,11
-59,342,112,43,11
-111,311,66,47,11
216,22,82,41,11
293,42,53,55,11
401,-11,81,34,11
459,-101,50,24,11
-304,-229,56,29,11
-136,-332,47,27,11]]
  },
  {false,false,[[-86,373,168,53,11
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
356,-165,57,46,11]]}
}

-- Period/amplitude pairs. Negative periods select cosine.
-- Coasts and margins (4 rows per family), then patch centres and radii.
local contours=number_rows([[107,11,42,5,17,2
-91,12,-31,4,15,2
184,11,-77,4
174,13,51,3
162,18,68,6,26,2
216,22,-104,10,18,2
124,7,-86,6
124,-7,96,6
86,6,-31,3
113,7,24,3
63,5,-17,2
43,4,9,1]])

local function build_shore(isle,index)
  local north,south,patches,river=unpack(landscapes[index])
  if north then north,south=split(north),split(south) end
  if index<=3 then
    -- Packed by tools/landscapes.py.
    local first=patches
    patches={}
    for j=first,({36,95,147})[index] do
      local x,y,w,h,k=peek(0x2010+j\22*128+j%22*5,5)
      add(patches,{x+(k\4%4-2)*256,y+(k%4-2)*256,w,h,k\16})
    end
  else
    patches=number_rows(patches)
  end
  if river then river=split(river) end
  local coast={}
  isle.coast=coast
  for x=-608,608,2 do
    local f=(x+608)/76+1
    local i=min(16,flr(f))
    f-=i
    local t=f+(f*2-1)*f*(1-f)*0.68
    local function curve(p)
      return p[i]+(p[i+1]-p[i])*t
    end
    local function wave(i,phase)
      local row,total=contours[i],0
      for j=1,#row,2 do
        local p=row[j]
        total+=(p<0 and cos or sin)(x/abs(p)+(phase or 0))*row[j+1]
        phase=0
      end
      return total
    end
    local h=not north and sqrt(1-(x/612)^2)*464
    local a=north and 0 or 4
    local n=flr((north and curve(north) or -h)+wave(a+1))
    local s=max(n,flr((north and curve(south) or h)+wave(a+2)))
    local g=n+(north and 26 or 24)+wave(a+3)
    local b=s-(north and 27 or 24)+wave(a+4)
    local c={n=n,s=s}
    coast[x],coast[x+1]=c,c
    local function span(a,b,k)
      if a<=b then
        add(c,flr(a))
        add(c,flr(b))
        add(c,k)
      end
    end
    span(n,s,10)
    if north or abs(x)<588 then span(g,b,2) end
    for j,p in ipairs(patches) do
      -- Keep the lake outlet on top.
      if river and j==#patches and x>=-76 and x<548 then
        local y=curve(river)+8*sin(x/142)
        local r=15+sin(x/72)*4
        span(max(n,y-r),min(s,y+r),12)
      end
      local u=(x-p[1])/p[3]
      if abs(u)<1 then
        local cy,w,h,k=unpack(p,2)
        local y=cy+wave(north and 9 or 11,north and j/5)
        local r=h*sqrt(1-u*u)+wave(north and 10 or 12,north and j/3)
        span(max(g,y-r),min(b,y+r),k)
      end
    end
    if isle==ghost_isle and abs(x+222)<48 then
      local r=28*sqrt(1-((x+222)/48)^2)
      span(-246-r,-246+r,4)
    end
  end
end

function init_shores()
  for i,isle in ipairs(route) do build_shore(isle,i) end
end

function ground(x,y)
  local c=coast[flr(x)]
  y=flr(y)
  if c and y>c.n and y<c.s then
    for i=#c,3,-3 do
      if y>=c[i-2] and y<=c[i-1] then return c[i] end
    end
  end
  return 0
end

local hut_x,hut_y=356,-165

function walkable(x,y)
  if ashore==final_isle and abs(x-hut_x)<12 and abs(y-hut_y)<5 then return false end
  if ashore==lake_isle and box_distance(x-fx,y-fy)<3 then return false end
  local k=ground(x,y)
  return k!=0 and k!=3 and k!=14
end

local details=split("0,0,0,0,0,0,215,216,216,0,0,0,212,213,214,0,0,0,0,0,0,0,0,0,0,0,0,211,211,211,217,0,0,209,210,210,0,0,0,0,0,0,208,208,208")

function draw_terrain(cx,cy)
  camera(cx-64,cy-64)
  for x=max(-608,cx-64),min(608,cx+63) do
    local c=coast[x]
    line(x,c.n-5,x,c.s+5,12)
    line(x,c.n-1,x,c.s+1,7)
    for i=3,#c,3 do
      line(x,c[i-2],x,c[i-1],c[i])
    end
  end
  for j=(cy-68)\6*6,cy+72,6 do
    for i=(cx-68)\6*6,cx+68,6 do
      local a=flr(1000*sin(i/97+j/71))%43
      local x,y=i+a%5,j+a\5%5
      local k=ground(x,y)
      if k==0 or k==3 or k==12 then
        local w=sin(a/43+tick/96)
        if w>0.8 then line(x,y,x+w*3,y,k==3 and 12 or 7) end
      else
        if k==11 then line(x,y,x-1,y-2,2) end
        local tile=details[k*3+a%3+1]
        if tile!=0 then spr(tile,x-3,y-7) end
      end
    end
  end
end

-- A short spray of flecks, indexed by colour + 1.
local flecks=split("7,0,0,7,9,0,0,0,0,4,0,2,7,0,0")

function stir(x,y)
  local col=flecks[ground(x,y)+1]
  if col!=0 then
    for i=1,2 do
      add(trail,{x,y,rnd(0.44)-0.22,rnd(0.44)-0.22,10+rnd(13),i==1 and col or 15})
    end
  end
end
