-- Knees and shadow, pivot to grip, shoulder to hand.
local knees=sketch([[2,1,-6,-2,5,0
2,1,-6,-9,-2,-3
1,13,-6,-8,-5,-9]])
local tiller=sketch([[1,1,0,2,0,-6
1,9,-1,2,-1,-6
1,1,-2,2,-2,-6]])
local arm=sketch([[1,1,0,1,0,1
1,4,0,0,0,0
1,15,0,-1,0,-1
1,15,1,-1,1,-1
6,15,0,0,1]])

function draw_sailor(bob,heel)
  local pivot=flr(64.5+turn_rate*242)
  local x=pivot+4
  local y=flr(104.5+bob*3+heel*4)
  local lean=-turn_rate*380+heel*5-1
  local shoulder=x+flr(lean*0.55+0.5)
  local grip=60+flr(turn_rate*240+0.5)

  knees(x,y)
  tiller(pivot,y,grip,y)
  pset(pivot-1,y+1,10)
  circfill(grip-1,y-6,2,1)
  arm(shoulder-6,y-8,grip-1,y-6)
  pset(grip-1,y-5,4)
  arm(shoulder+5,y-8,x+9,y-9)

  -- Slot colour 2 is black hair. Lean each strip about the seat.
  pal(2,0)
  for i=0,23 do
    sspr(16,80+i,13,1,x-6+flr(0.5+lean*(23-i)/23),y+i-23)
  end
  pal(2,2)
end
