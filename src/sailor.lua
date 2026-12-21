-- rear view, one row per pixel from crown to seat
local sailor={
  ".....1.11....",
  "....151111...",
  "...15d51110..",
  "...15111100..",
  "...11101000..",
  "...f1100004..",
  "...4100010...",
  "....4f444....",
  "....7ff46....",
  "..f88776184..",
  ".f9888888844.",
  "f988888888844",
  "8888888844841",
  "8848888884811",
  "7784888848661",
  "661488848411.",
  "...8888844...",
  "..48848884...",
  "..48884441...",
  "..18888841...",
  "..41144441...",
  "..1d511111...",
  "..11511110...",
  "...100000...."
}

function draw_sailor(bob,heel)
  local pivot=flr(64.5+turn_rate*242)
  local x=pivot+4
  local y=flr(104.5+bob*3+heel*4)
  local lean=-turn_rate*380+heel*5-1
  local shoulder=x+flr(lean*0.55+0.5)
  local grip=60+flr(turn_rate*240+0.5)

  -- knees, shadow and the tiller leading forward from the rudder
  ovalfill(x-6,y-2,x+5,y,1)
  ovalfill(x-6,y-9,x-2,y-3,1)
  line(x-6,y-8,x-5,y-9,13)
  line(pivot,y+2,grip,y-6,1)
  line(pivot-1,y+2,grip-1,y-6,9)
  line(pivot-2,y+2,grip-2,y-6,1)
  pset(pivot-1,y+1,10)

  -- bare forearms below rolled cuffs
  local function arm(a,b,c,d)
    line(a,b+1,c,d+1,1)
    line(a,b,c,d,4)
    line(a,b-1,c,d-1,15)
    line(a+1,b-1,c+1,d-1,15)
    circfill(c,d,1,15)
  end
  circfill(grip-1,y-6,2,1)
  arm(shoulder-6,y-8,grip-1,y-6)
  pset(grip-1,y-5,4)
  arm(shoulder+5,y-8,x+9,y-9)

  for i,row in ipairs(sailor) do
    local left=x-6+flr(0.5+lean*(24-i)/23)
    for j=1,#row do
      local c=ord(row,j)
      if c!=46 then
        pset(left+j-1,y+i-24,c<58 and c-48 or c-87)
      end
    end
  end
end
