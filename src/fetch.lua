local bankx,banky,drifting,rebounded,detour,hitx,hity

function meet_dog()
  drifting,detour=false,nil
  hearts=nil
  dogx,dogy=200,coast[200].n+11
  facing=-1
  running=false
  flight,height=0,0
  fetch="waiting"
  barked=false
  charge=0
end

-- Follow the edge of a grove or the beach until a closer route opens.
function chase(x,y,stop)
  local dx,dy=x-dogx,y-dogy
  local d=max(abs(dx),abs(dy))
  -- allow 15 frames of travel before the drop at 30 fps
  if fetch=="return" and not barked and d<=stop+15*1.6 then
    barked=true
    sfx(0)
    sfx(1)
  end
  if d<=stop then detour=nil return true end
  local k=1.6/d
  local function step(u,v)
    local g=ground(dogx+u,dogy+v)
    if g==0 or g==14 then return end
    if abs(u)>0.5 then facing=sgn(u) end
    stir(dogx,dogy)
    dogx+=u
    dogy+=v
    running=true
    return true
  end
  -- Compare against the same starting point even when the target moves.
  if detour and d>=max(abs(x-hitx),abs(y-hity)) then
    for i=1,d,2 do
      local g=ground(dogx+dx/d*i,dogy+dy/d*i)
      if g==0 or g==14 then break end
      if i+2>d then detour=nil end
    end
  else
    detour=nil
  end
  if not detour and step(dx*k,dy*k) then
    return
  end
  if not detour then
    detour=atan2(dx,dy)
    hitx,hity=dogx,dogy
  end
  for i=-2,5 do
    local a=detour+i/8
    if step(cos(a)*1.6,sin(a)*1.6) then
      detour=a
      return
    end
  end
end

function play_fetch()
  if hearts and hearts>2 then
    hearts+=1
    if hearts==18 then hearts=nil end
  end
  running=false
  -- Let the dog come into view before he bounds over.
  if fetch=="waiting" then
    if max(abs(px-dogx),abs(py-dogy))>42 then return end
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
      -- Sample the throw along the ground, even at the top of its arc.
      for i=1,4 do
        local x,y=ballx+vx/4,bally+vy/4
        local g=ground(x,y)
        if g==14 then
          if rebounded then
            flight=0
          else
            rebounded=true
            vx,vy=-vx/2,-vy/2
            flight=max(6,flight)
            duration,release_h=flight,height
          end
          break
        end
        ballx,bally=x,y
        if g!=0 then bankx,banky=x,y end
      end
      local f=flight/duration
      height=f*(release_h+(1-f)*duration*3)
    end
    -- Guide the dog to the last point ashore while the surf brings it back.
    drifting=flight==0 and ground(ballx,bally)==0
    if drifting then
      local x,y=bankx-ballx,banky-bally
      local k=min(1,(0.44+0.32*sin(tick/48))/max(0.1,max(abs(x),abs(y))))
      ballx+=x*k
      bally+=y*k
    elseif flight==0 then
      bankx,banky=ballx,bally
    end
    if chase(bankx,banky,2) and flight==0 and not drifting then
      fetch="return"
    end
  end

  if fetch=="held" then
    ballx,bally=walkable(px+3,py) and px+3 or px,py
    if btn(5) then
      charge=min(36,charge+1)
    elseif charge>0 then
      bankx,banky=ballx,bally
      rebounded=false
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
  elseif drifting then
    line(a-3,b+1,a+3,b+1,7)
    b+=sin(tick/48)
  elseif fetch=="chase" then
    line(a-1,b,a+1,b,1)
    b-=height
  end
  spr(147,a-1,b-1)
  if hearts then
    -- Mirror the bubble so both jigsaw tabs point inward.
    local function bubble(a,b,side)
      spr(148,a-16+13*side,b-33,4,4,side>0)
    end
    pal(1,0)
    -- Remove one more pixel per 4x4 block each frame after pickup.
    if hearts>2 then
      for i=0,15 do pal(i,i,2) end
      fillp(masks[hearts-2]+0.75)
    end
    local side=sgn(px-x)
    bubble(px,py,side)
    if hearts>=2 then bubble(x,y,-side) end
    fillp()
    pal(1,1)
  end
end
