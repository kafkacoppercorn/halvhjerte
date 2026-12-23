local rod,u,v,length,reach,bite,caught,held

function fish()
  local down=btn(5)
  local press=down and not held
  held=down
  if not rod then
    if not press then return end
    local a=atan2(-px,-py)
    u,v=cos(a),sin(a)
    if ground(px+u*8,py+v*8)!=3 then return end
    rod,length,reach,caught="back",14,0,false
    steps=0
  elseif rod=="back" then
    if down then
      length=min(38,length+0.8)
    else
      rod="cast"
    end
  elseif rod=="cast" then
    reach=min(length,reach+3)
    if reach==length then
      rod,bite="wait",480+flr(rnd(451))
    end
  elseif rod=="wait" then
    -- Judge the bite shown on the last frame, before advancing the clock.
    if press or bite==1 then
      caught=press and bite<=30
      rod="reel"
    else
      bite-=1
    end
  else
    reach-=3
    if reach<(caught and -72 or 0) then rod=nil end
  end
  return true
end

function draw_fishing()
  if not rod then return end
  local back=rod=="back"
  local r=back and -length/5 or 7
  local a,b=px+u*r-v*3,py+v*r+u*3-2
  line(px,py-1,a,b,4)
  pset(a,b,9)
  if back then return end

  local shake=rod=="wait" and bite<=30 and sin(tick/4)*2 or 0
  local d=max(0,reach)
  local x,y=px+u*d,py+v*d
  if rod=="cast" then y-=sin(-d/length/2)*7 end
  if caught then
    y-=max(0,8-d)+sin(tick/8)
    ovalfill(x-2,y-1,x+2,y+1,7)
    line(x-3,y-1,x-3,y+1,9)
    pset(x+1,y,1)
  else
    x+=shake
    y+=sin(tick/3)*abs(shake)
    circfill(x,y,1,8)
    pset(x,y+1,7)
  end
  line(a,b,x,y-1,7)
end
