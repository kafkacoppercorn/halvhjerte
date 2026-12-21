function init_boat()
  bx,by,heading,speed=0,0,0.25,0
  turn_rate=0
  wake={}
  widths={0,1,2,3,3.8,4.4,5,5.4,5.8,6,6.2,6.4,6.5,6.5,6.5,6.4,6.3,6.2,6,5.8,5.6,5.4,5}
end

function move_boat()
  local rudder=0
  if btn(0) then rudder+=1 end
  if btn(1) then rudder-=1 end
  -- build up to a quarter turn per second
  local target=rudder/120
  turn_rate+=mid(-0.001,target-turn_rate,0.001)
  heading=(heading+turn_rate)%1
  if btn(2) then
    speed=min(1,speed+0.05)
  else
    speed=max(0,speed-0.035)
  end
  local u,v=cos(heading),sin(heading)
  local dx,dy=u*speed,v*speed
  bx,by=(bx+dx)%1152,(by+dy)%1152
  for p in all(wake) do
    p.x+=p.dx-dx
    p.y+=p.dy-dy
    p.life-=1
    if p.life<=0 then del(wake,p) end
  end
  if speed>0.15 then
    for side=-1,1,2 do
      local k=side*(6+rnd(1.8))
      add(wake,{x=64-u*2-v*k,y=64-v*2+u*k,
        dx=-v*k*0.04,dy=u*k*0.04,life=16+rnd(12)})
    end
  end
end

function draw_wake()
  local u,v=cos(heading),sin(heading)
  for p in all(wake) do
    local x,y=p.x-64,p.y-64
    local z=44+x*u+y*v
    if z>27 then
      local s=96/z
      local sx=64+(y*u-x*v)*s
      local sy=44+25*s
      local r=s*min(1,speed*2)*0.82
      local foam=p.life>8
      if foam then
        ovalfill(sx-r*2,sy-r,sx+r*2,sy+r,12)
      end
      circfill(sx,sy-r,r+0.5,foam and 7 or 6)
      circfill(sx+r*1.6,sy-2*r,1,7)
      line(sx-r*1.8,sy-r,sx-r,sy-2*r,7)
      pset(sx-r*2,sy-3*r,7)
    end
  end
end

function hull(bob,heel)
  -- draw the dark hull first, then its gold rail and planked cockpit
  for pass=1,2 do
    for i,r in ipairs(widths) do
      local s=96/(56-i)
      local y=44+(21+bob)*s
      local w=r*s
      local x=64+(i-12)*turn_rate*22
      local l,t=x-w,x+w
      local h=w*heel
      if pass==1 then
        for j=0,4*s do
          local d=j*0.42
          local c=j<1 and 9 or j<s+1 and 7 or j<s+2 and 13 or j<3*s and 4 or 1
          line(l+d,y-h+j,t-d,y+h+j,c)
        end
      else
        local c=(i==9 or i==17) and 15 or 4
        for j=0,2 do
          line(l,y-h+j,t,y+h+j,9)
          if i>3 and i<23 then
            line(l+2,y-h+j,t-2,y+h+j,c)
          end
        end
        line(l,y-h,l,y-h+1,15)
        line(t,y+h,t,y+h+1,10)
      end
    end
  end
  local x,y=64+turn_rate*242,105+bob*3
  line(x,y,x-1,y+10,1)
  line(x+1,y,x,y+9,4)
  line(x-1,y+1,x+1,y+1,10)
  circ(x-8,y-5,2,9)
  circ(x-8,y-5,1,15)
end

function canvas(x,y,heel,dir,h,w)
  -- a full belly in the wind and curved stitching between panels
  local puff=0.16+speed*0.09+sin(tick/64)*0.035
  for i=0,h do
    local f=i/h
    local curve=4*f*(1-f)
    local l=x-heel*i+dir
    local r=l+dir*w*(f+curve*puff)
    local shade=l+(r-l)*(0.11+curve*0.16)
    line(l,y+i,r,y+i,7)
    line(l,y+i,shade,y+i,6)
    if i>h*0.54 then pset(r,y+i,6) end
  end
  for i=9,h-1,10 do
    local f=i/h
    local a=x-heel*i+dir
    local b=a+dir*w*(f+4*f*(1-f)*puff)
    line(a,y+i,(a+b)/2,y+i-1,6)
    line((a+b)/2,y+i-1,b,y+i,6)
  end
end

function pennant(x,y,view,size,tilt)
  -- project the wind across and along the camera's sight line
  local side=sin(wind_to-view)
  local ahead=cos(wind_to-view)
  for i=0,size*2 do
    local f=i/(size*2)
    local wave=sin(f-tick/16)*f*size*0.14
    local a=x+side*f*size+ahead*wave
    local b=y-ahead*f*size*tilt-side*wave
    line(a,b,a,b+(1-f)*size/3,8)
  end
end

function rig(bob,heel)
  local base=86+bob*2
  local y=base-36
  local x=64+heel*36
  local span=26+speed*3+sin(tick/96)
  line(x,y,51,91+bob*2,1)
  line(x,y,77,91+bob*2,1)
  canvas(x-heel*10,y+10,heel,1,17,14)
  canvas(x-heel*4,y+4,heel,-1,27,span)
  line(64-span,base-5,64,base-5,4)
  line(64-span,base-4,64,base-4,9)
  line(64-span,base-4,51,91+bob*2,1)
  line(x,y,64,base,4)
  line(x+1,y,65,base,9)
  pennant(x+0.5,y,heading,12,0.25)
end

function draw_boat()
  local bob=sin(tick/64)*0.55
  local heel=sin(tick/96)*0.042+turn_rate*13
  ovalfill(48,99,80,116,1)
  for i=0,5 do
    local k=sin(i/6+tick/48)
    line(55+k*4+i,116+i,74+k*3-i,116+i,i%2==0 and 1 or 3)
  end
  draw_wake()
  hull(bob,heel)
  if speed>0.15 then
    for i=0,12 do
      local k=sin(i*0.22+tick/16)
      local y=115+bob*3+k+(i-6)*heel
      if k>0 then
        line(51+i*2,y,54+i*2,y,7)
        pset(52+i*2,y+2,12)
      end
    end
  end
  rig(bob,heel)
  local x,y=68+heel*9,99+bob*2
  line(x-4,y,x-7,y+6,1)
  line(x-5,y,x-8,y+5,9)
  circfill(x,y,5,1)
  circfill(x,y,4,8)
  line(x-4,y,x+4,y,8)
  line(x-3,y-2,x-6,y,15)
  line(x+3,y-2,x+6,y-3,15)
  circfill(x,y-5,3,15)
  circfill(x,y-7,4,1)
  line(x-2,y-9,x+1,y-10,13)
end
