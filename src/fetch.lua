function meet_dog()
  hearts=nil
  dogx,dogy=200,coast[200].n+11
  facing=-1
  running=false
  flight,height=0,0
  fetch="waiting"
  barked=false
  charge=0
end

-- the dog can swim, so even a throw off the beach comes back
function chase(x,y,stop)
  local dx,dy=x-dogx,y-dogy
  local d=max(abs(dx),abs(dy))
  -- allow 15 frames of travel before the drop at 30 fps
  if fetch=="return" and not barked and d<=stop+15*1.6 then
    barked=true
    sfx(0)
    sfx(1)
  end
  if d<=stop then return true end
  if abs(dx)>1 then facing=sgn(dx) end
  local k=1.6/d
  dogx+=dx*k
  dogy+=dy*k
  running=true
end

function play_fetch()
  if hearts and hearts>2 then
    hearts+=1
    if hearts==18 then hearts=nil end
  end
  running=false
  -- Let the dog come into view before he bounds over.
  if fetch=="waiting" then
    -- The whole dog fits inside the 128-pixel view before he reacts.
    local x,y=dogx-flr(px),dogy-flr(py)
    if x>=-61 and x<=60 and y>=-60 and y<=63 then hearts=1 end
    if max(abs(px-dogx),abs(py-dogy))>42 then return end
    fetch="return"
  end
  if fetch=="return" then
    if chase(px,py,9) then
      -- set it down between the two, within reach of the sailor
      ballx=px+(dogx-px)*0.55
      bally=py+(dogy-py)*0.55
      if not walkable(ballx,bally) then ballx,bally=px,py end
      if hearts==1 then hearts=2 end
      fetch="drop"
      wait_ball=8
      barked=false
    end
  elseif fetch=="drop" then
    wait_ball=max(0,wait_ball-1)
    local d=max(abs(px-ballx),abs(py-bally))
    if d>28 then
      fetch="chase"
    elseif (d<=7 and btn(5)) or (d<=3 and wait_ball==0) then
      if hearts==2 then hearts=3 end
      fetch="held"
    end
  elseif fetch=="held" then
    chase(px,py,11)
  else
    if flight>0 then
      flight-=1
      ballx+=vx
      bally+=vy
      local f=flight/duration
      height=f*(release_h+(1-f)*duration*3)
    end
    if chase(ballx,bally,2) and flight==0 then
      fetch="return"
    end
  end

  if fetch=="held" then
    ballx,bally=px+3,py
    if btn(5) then
      charge=min(36,charge+1)
    elseif charge>0 then
      release_h=2+charge/9
      height=release_h
      duration=6+flr(charge/2)
      flight=duration
      vx,vy=cos(foot_heading)*3.15,sin(foot_heading)*3.15
      charge=0
      fetch="chase"
    end
  end
end

local masks=split("-32768,-32736,-24544,-24416,-23392,-23391,-23135,-23131,-6747,-6731,-2635,-2571,-523,-521,-9")

function draw_fetch()
  local x,y,s=flr(dogx),flr(dogy),facing
  local stride=running and tick%8<4 and 1 or 0
  local k=ground(x,y)
  if k!=0 and k!=3 and k!=12 then
    line(x-1-stride,y,x-1,y-2,1)
    line(x+1+stride,y,x+1,y-2,1)
  else
    line(x-3,y,x+3,y,7)
  end
  y-=stride
  line(x-s,y-2,x-3*s,y-3+flr(tick%8/4),4)
  rectfill(x-2*s,y-2,x+s,y-1,4)
  line(x,y-1,x+s,y-1,7)
  rectfill(x,y-4,x+2*s,y-2,9)
  line(x,y-4,x,y-3,1)
  pset(x+3*s,y-3,0)
  local a,b=ballx,bally
  if fetch=="waiting" or fetch=="return" then
    a,b=x+3*s-(s<0 and 1 or 0),y-1
  elseif fetch=="held" then
    b-=2+charge/9
    line(px+1,py-2,a,b,4)
  elseif fetch=="chase" then
    line(a-1,b,a+1,b,1)
    b-=height
  end
  spr(147,a-1,b-1)
  if hearts then
    -- Mirror the bubble so both jigsaw tabs point inward.
    local function bubble(a,b,side)
      spr(144,a-12+10*side,b-37,3,4,side>0)
    end
    -- Remove one more pixel per 4x4 block each frame after pickup.
    if hearts>2 then
      for i=1,8 do pal(i,i,2) end
      fillp(masks[hearts-2]+0.75)
    end
    local side=sgn(px-x)
    bubble(px,py,side)
    if hearts>=2 then bubble(x,y,-side) end
    fillp()
  end
end
