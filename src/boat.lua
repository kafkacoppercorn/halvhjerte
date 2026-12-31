function move_boat()
  turn_rate+=mid(-0.001,-axis(0)/120-turn_rate,0.001)
  heading=(heading+turn_rate)%1
  local sail=btn(5)
  if sail and not sounding then
    if sounding==nil then music(9,1200,7) end
    sfx(10,3)
    sounding=true
  elseif not sail and sounding then
    -- Match the wake release to the remaining coast.
    poke(0x396d,speed*108)
    sfx(27,3)
    sounding=false
  end
  speed=mid(0,speed+(sail and 0.05 or -0.035),1)
  local u,v=direction(heading)
  -- Playtest boost.
  local distance=debug_mode and sail and speed*10 or speed
  local dx,dy=u*distance,v*distance
  bx+=dx/sea_scale
  by+=dy/sea_scale
  drift(wake,dx,dy)
  if speed>0.15 then
    for side=-1,1,2 do
      local k=side*(6+rnd(1.8))
      add(wake,{-u*2-v*k,-v*2+u*k,-v*k*0.04,u*k*0.04,16+rnd(12)})
    end
  end
  return distance
end

local spray=sketch([[1,7,1.8,1,-1,2
1,7,2,3,-2,3]])

local stern=sketch([[1,1,0,0,-1,10
1,4,1,0,0,9
1,10,-1,1,1,1
5,9,-8,-5,2
5,15,-8,-5,1]])

function canvas(x,y,heel,dir,h,w)
  local puff=0.16+speed*0.09+sin(tick/64)*0.035
  local function panel(i)
    local f,l=i/h,x-heel*i+dir
    local curve=4*f*(1-f)
    local r=l+dir*w*(f+curve*puff)
    return l,r,curve
  end
  for i=0,h do
    local l,r,curve=panel(i)
    local row=y+i
    line(l,row,r,row,7)
    line(l,row,l+(r-l)*(0.11+curve*0.16),row,6)
    if i>h*0.54 then pset(r,row,6) end
  end
  for i=9,h-1,10 do
    local a,b=panel(i)
    local m,row=(a+b)/2,y+i
    line(a,row,m,row-1,6)
    line(m,row-1,b,row,6)
  end
end

function pennant(x,y,size)
  for i=0,size do
    local b=y+sin(i/size-tick/16)*i*0.14
    line(x,b,x,b+(size-i)/3,8)
    x-=1
  end
end

local stays=sketch([[1,1,0,0,-13,5
1,1,0,0,13,5]])
local boom=sketch([[1,4,0,-5,0,-5
1,9,0,-4,0,-4
1,1,0,-4,-13,5]])
local mast=sketch([[1,4,0,0,0,0
1,9,1,0,1,0]])

function draw_boat(u,v)
  local bob=sin(tick/64)*0.55
  local heel=sin(tick/96)*0.042+turn_rate*13
  ovalfill(48,99,80,116,1)
  for i=0,5 do
    local k=sin(i/6+tick/48)
    line(55+k*4+i,116+i,74+k*3-i,116+i,i%2==0 and 1 or 3)
  end

  for p in all(wake) do
    local z,side=relative(p[1],p[2],u,v)
    z+=44
    if z>27 then
      local s=96/z
      local sx,sy=64+side*s,44+25*s
      local r=s*min(1,speed*2)*0.82
      local foam=p[5]>8
      if foam then
        ovalfill(sx-r*2,sy-r,sx+r*2,sy+r,12)
      end
      circfill(sx,sy-r,r+0.5,foam and 7 or 6)
      circfill(sx+r*1.6,sy-2*r,1,7)
      spray(sx,sy,nil,nil,nil,r,r)
    end
  end

  -- Hull and rails
  for pass=1,2 do
    for i,r in ipairs(widths) do
      local s=96/(56-i)
      local y=44+(21+bob)*s
      local w=r*s
      local x=64+(i-12)*turn_rate*22
      local l,t=x-w,x+w
      local left_y,right_y=y-w*heel,y+w*heel
      if pass==1 then
        for j=0,4*s do
          local d=j*0.42
          local c=j<1 and 9 or j<s+1 and 7 or j<s+2 and 13 or j<3*s and 4 or 1
          line(l+d,left_y+j,t-d,right_y+j,c)
        end
      else
        local c=abs(i-13)==4 and 15 or 4
        for j=0,2 do
          line(l,left_y+j,t,right_y+j,9)
          if i>3 and i<23 then
            line(l+2,left_y+j,t-2,right_y+j,c)
          end
        end
        line(l,left_y,l,left_y+1,15)
        line(t,right_y,t,right_y+1,10)
      end
    end
  end
  stern(64+turn_rate*242,105+bob*3)
  if speed>0.15 then
    for i=0,12 do
      local k=sin(i*0.22+tick/16)
      if k>0 then
        local x,y=51+i*2,115+bob*3+k+(i-6)*heel
        line(x,y,x+3,y,7)
        pset(x+1,y+2,12)
      end
    end
  end

  local base,x=86+bob*2,64+heel*36
  local y=base-36
  local span=26+speed*3+sin(tick/96)
  stays(x,y,64,base)
  canvas(x-heel*10,y+10,heel,1,17,14)
  canvas(x-heel*4,y+4,heel,-1,27,span)
  boom(64-span,base,64,base)
  mast(x,y,64,base)
  pennant(x+0.5,y,12)
  draw_sailor(bob,heel)
end
