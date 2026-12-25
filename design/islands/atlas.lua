-- Interpolate adjacent heights with a soft shoulder on each side.
local function coast_shape(isle,index)
  local north,south,patches,river=unpack(islands[index])
  north,south=split(north),split(south)
  patches=number_rows(patches)
  if river then river=split(river) end
  isle.width=608
  coast={}
  isle.coast=coast
  for x=-608,608,2 do
    local i=min(16,(x+608)\76+1)
    local f=(x+608)/76+1-i
    local t=f+(f*2-1)*f*(1-f)*0.68
    local function curve(p)
      return p[i]+(p[i+1]-p[i])*t
    end
    local w=sin(x/107)*11+sin(x/42)*5+sin(x/17)*2
    local n=flr(curve(north)+w)
    local s=flr(curve(south)+cos(x/91)*12+cos(x/31)*4+sin(x/15)*2)
    s=max(n,s)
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
    local g=n+26+sin(x/184)*11+cos(x/77)*4
    local b=s-27+sin(x/174)*13+sin(x/51)*3
    span(g,b,2)
    for j,p in ipairs(patches) do
      -- Draw the lake outlet over the river's upstream end.
      if river and j==#patches and x>=-76 and x<548 then
        local y=curve(river)+8*sin(x/142)
        local r=15+sin(x/72)*4
        span(max(n,y-r),min(s,y+r),12)
      end
      local u=(x-p[1])/p[3]
      if abs(u)<1 then
        local y=p[2]+6*sin(x/86+j/5)+3*cos(x/31)
        local r=p[4]*sqrt(1-u*u)+7*sin(x/113+j/3)+3*sin(x/24)
        span(max(g,y-r),min(b,y+r),p[5])
      end
    end
  end
end

-- One tile per screen. Emit rows in packed PICO-8 pixel order.
local hex={}
for i=0,255 do hex[i]=sub(tostr(i,true),5,6) end
function atlas(index)
  tick=0
  ashore={}
  coast_shape(ashore,index)
  for j=0,7 do
    for i=0,9 do
      cls(3)
      local cx,cy=i*128-576,j*128-448
      draw_terrain(cx,cy)
      camera()
      for y=0,127 do
        local row=""
        for a=0x6000+y*64,0x603f+y*64 do row..=hex[peek(a)] end
        printh("atlas "..row)
      end
    end
  end
end
