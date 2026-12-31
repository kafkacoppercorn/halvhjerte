local rod,u,v,limit,length,reach,bite,caught,held

local function bite_delay()
  return 300+flr(rnd(301))
end

-- Keep the last valid bearing when the stick points inland.
local function aim(a,b)
  local d=8
  while d<=38 and ground(px+a*d,py+b*d)==3 do d+=1 end
  if d>14 then
    u,v,limit=a,b,d-1
    return true
  end
end

function fish(dx,dy)
  local down=btn(5)
  local press=down and not held
  held=down
  if not rod then
    if not press then return end
    -- Average the directions to nearby water, then favour straight casts.
    u=nil
    local nx,ny,best=0,0,-20
    for i=0,15 do
      local a,b=direction(i/16)
      if ground(px+a*8,py+b*8)==3 then
        nx+=a
        ny+=b
      end
    end
    for i=0,7 do
      local a,b=direction(i/8)
      local score=a*nx+b*ny-i%2*0.4
      if score>best and aim(a,b) then best=score end
    end
    if not u then return end
    rod,length,reach,caught,steps="back",14,0,false,0
  end
  if rod=="back" then
    if dx!=0 or dy!=0 then
      local a,b=direction(atan2(dx,dy))
      if a!=u or b!=v then aim(a,b) end
    end
    if not down then
      length=min(limit,length)
      rod="cast"
    elseif not press then
      length=min(38,length+0.8)
    end
  elseif rod=="cast" then
    reach=min(length,reach+3)
    if reach==length then
      rod,bite="wait",30+bite_delay()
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

-- Both lines share the same float, tremble and wriggling catch.
local catch=sketch([[2,7,-2,-1,2,1
1,9,-3,-1,-3,1
1,1,1,0,1,0]])

local function tackle(a,b,x,y,shake,hooked,bend)
  if hooked then
    y-=sin(tick/8)
    catch(x,y)
  else
    x+=shake
    y+=sin(tick/3)*abs(shake)
  end
  if bend then
    local mx=(a+x)/2+flr((b+1-y)*0.04+0.5)
    local my=(b+y-1)/2+flr((x-a)*0.04+0.5)
    line(a,b,mx,my,7)
    a,b=mx,my
  end
  line(a,b,x,hooked and y-1 or y,7)
  if not hooked then pset(x,y,8) end
end

local fx,fy=194,-61
local fisherman=sketch([[1,1,0,0,1,0
1,12,0,-1,1,-1
1,12,0,-2,1,-2
1,9,-1,-3,2,-3
1,10,0,-4,1,-4]])

function update_fisherman()
  if encounter<0 and box_distance(px-fx,py-fy)>24 then return end
  encounter+=1
  -- After the first cast, loop back to the bite without repeating the hearts.
  if encounter==180 then next_bite=180+bite_delay() end
  if encounter==next_bite then encounter=60 end
end

local pole=sketch([[1,4,0,-1,0,0
6,9,0,0,0]])

function draw_fishing()
  local t=encounter
  local hooked=t>=90 and t<165
  local d=hooked and max(2,120-t) or t>=165 and t<180 and 6+(t-165)*1.6 or 30

  -- A blue coat and a broad straw hat.
  fisherman(fx,fy)
  local tip=fy-(hooked and 12 or 9)
  pole(fx+1,fy,fx+3,tip)
  local shake=t>=60 and t<90 and sin(t/4)*2 or 0
  tackle(fx+3,tip,fx-max(0,6-d),fy-d,shake,hooked)

  -- Leave a gap down the middle so the bite stays visible.
  if not next_bite and t>=0 and t<135 then
    draw_hearts(fx,fy,2+max(0,t-119),20)
  elseif not rod and box_distance(px-fx,py-fy)<=20 then
    pole(px+1,py,px+3,py-7)
  end

  if not rod then return end
  local back=rod=="back"
  local r=back and -length/5 or 7
  local a,b=px+u*r,py+v*r-1
  pole(px,py,a,b)
  if back then return end

  local shake=rod=="wait" and bite<=30 and sin(tick/4)*2 or 0
  local d=max(0,reach)
  local x,y=px+u*d,py+v*d
  if rod=="cast" then y-=sin(-d/length/2)*7 end
  if caught then y-=max(0,8-d) end
  tackle(a,b,x,y,shake,caught,true)
end
