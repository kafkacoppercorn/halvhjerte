local rod,u,v,length,reach,bite,caught,held

local function bite_delay()
  return 450+flr(rnd(451))
end

function fish()
  local down=btn(5)
  local press=down and not held
  held=down
  if not rod then
    if not press then return end
    u,v=direction(atan2(-px,-py))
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
local function tackle(a,b,x,y,shake,hooked)
  if hooked then
    y-=sin(tick/8)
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

local fx,fy=16,37
-- Horizontal strokes from boots to hat, relative to the bank.
local fisherman=number_rows([[0,1,1
0,1,12
0,1,12
-1,2,9
0,1,10]])

function update_fisherman()
  if encounter<0 and box_distance(px-fx,py-fy)>24 then return end
  encounter+=1
  -- After the first cast, loop back to the bite without repeating the hearts.
  if encounter==180 then next_bite=180+bite_delay() end
  if encounter==next_bite then encounter=60 end
end

local function draw_fisherman()
  local t=encounter
  local hooked=t>=90 and t<165
  local d=30
  if hooked then
    d=max(2,120-t)
  elseif t>=165 and t<180 then
    d=6+(t-165)*1.6
  end

  -- A blue coat and a broad straw hat.
  for i,row in ipairs(fisherman) do
    local y=fy+1-i
    line(fx+row[1],y,fx+row[2],y,row[3])
  end
  local tip=fy-(hooked and 12 or 9)
  line(fx+1,fy-1,fx+3,tip,4)
  pset(fx+3,tip,9)
  local shake=t>=60 and t<90 and sin(t/4)*2 or 0
  local pull=hooked and max(0,6-d) or 0
  tackle(fx+3,tip,fx-pull,fy-d,shake,hooked)

  -- Leave a gap down the middle so the bite stays visible.
  if not next_bite and t>=0 and t<135 then
    draw_hearts(fx,fy,2+max(0,t-119),20)
  end
end

function draw_fishing()
  draw_fisherman()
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
  if caught then y-=max(0,8-d) end
  tackle(a,b,x,y,shake,caught)
end
