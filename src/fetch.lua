function meet_dog()
  hearts=nil
  dogx,dogy=200,coast[200].n+11
  facing,running,barked=-1,false,false
  flight,height,charge=0,0,0
  fetch="waiting"
end

-- Cross the shoreline or tree line before picking up or dropping the ball.
local function boundary(x,y)
  local k=ground(x,y)
  if k==0 or k==14 then return k end
end

function chase(x,y,stop)
  local dx,dy=x-dogx,y-dogy
  local d=box_distance(dx,dy)
  -- allow 15 frames of travel before the drop at 30 fps
  if fetch=="return" and not barked and d<=stop+15*1.6 then
    barked=true
    sfx(0)
    sfx(1)
  end
  if d<=stop and boundary(dogx,dogy)==boundary(x,y) then return true end
  local k=min(1,1.6/d)
  if abs(dx*k)>0.5 then facing=sgn(dx) end
  stir(dogx,dogy)
  dogx+=dx*k
  dogy+=dy*k
  running=true
end

function play_fetch()
  hearts=advance_hearts(hearts)
  running=false
  -- Let the dog come into view before he bounds over.
  if fetch=="waiting" then
    if box_distance(px-dogx,py-dogy)>42 then return end
    hearts=1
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
    local d=box_distance(px-ballx,py-bally)
    if d>28 then
      fetch="chase"
    elseif d<=7 and btn(5) or d<=3 and wait_ball==0 then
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
    ballx,bally=walkable(px+3,py) and px+3 or px,py
    if btn(5) then
      charge=min(36,charge+1)
    elseif charge>0 then
      release_h=2+charge/9
      height=release_h
      duration=6+charge\2
      flight=duration
      vx,vy=direction(foot_heading,3.15)
      charge=0
      fetch="chase"
    end
  end
end

function draw_fetch()
  local x,y,s=flr(dogx),flr(dogy),facing
  local k=ground(x,y)
  if k!=14 then
    local wag=tick%8\4
    -- Wade in the river. In deep water only the tail moves.
    local swim=k==0 or k==3
    local stride=not swim and running and 1-wag or 0
    local frame=swim and 227 or 224
    spr(frame+wag+2*stride+(s<0 and 6 or 0),x-3,y-6)
    y+=swim and 1 or -stride
    pset(x+3*s,y-3,0)
    if hearts then draw_hearts(x,y,hearts,13) end
  end
  local a,b=ballx,bally
  if fetch=="waiting" or fetch=="return" then
    if k==14 then return end
    a,b=x+3*s-(s<0 and 1 or 0),y-1
  elseif fetch=="held" then
    b-=2+charge/9
    line(px+1,py-2,a,b,4)
  elseif flight==0 and ground(a,b)==0 then
    line(a-3,b+1,a+3,b+1,7)
    b+=sin(tick/48)
  elseif fetch=="chase" then
    if ground(a,b)==14 then return end
    line(a-1,b,a+1,b,1)
    b-=height
  end
  spr(147,a-1,b-1)
end
