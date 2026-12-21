-- island centre is 160 units north of the starting boat
function check_landing()
  local x,y=(bx+576)%1152-576,(by+736)%1152-576
  if abs(x)<48 and abs(y)<48 and x*x+y*y<=48*48 then
    ashore=true
    px,py=64,94
    heading=atan2(x,y)
    speed,turn_rate=0,0
    wake={}
  end
end

function walk()
  local dx,dy=0,0
  if btn(0) then dx-=1 end
  if btn(1) then dx+=1 end
  if btn(2) then dy-=1 end
  if btn(3) then dy+=1 end
  local s=dx*dy==0 and 1 or 0.707
  local x,y=px+dx*s,py+dy*s
  if abs(x-64)<=6 and y>=99 then
    -- push off beyond the landing radius, facing out
    bx=(bx+5*cos(heading))%1152
    by=(by+5*sin(heading))%1152
    ashore=false
  elseif (x-64)^2+(y-54)^2<=45*45 then
    px,py=x,y
  end
end

function palm(x,y,s)
  local a,b=x+3*s,y-15*s
  line(x,y,a,b,4)
  line(x+s,y,a+s,b,9)
  for i=-1,1,2 do
    for j=-1,1 do
      local h=b+j*4*s
      local t=a+i*(9-abs(j)*3)*s
      line(a,b,t,h,1)
      line(a,b-s,t,h-s,11)
      line(t,h-s,t+i*2*s,h+2*s,11)
    end
  end
  circfill(a,b,s,4)
end

function draw_land()
  local u,v=cos(heading),sin(heading)
  local i,j=(576-bx)%1152-576,(416-by)%1152-576
  local z=54+i*u+j*v
  local side=j*u-i*v
  if z>54 and z<550 and abs(side)<z*0.72+48 then
    local s=90/z
    local cx=64+side*s
    local cy=34+36*s
    local r=38*s
    local h=r*36/z
    ovalfill(cx-r-2,cy-h,cx+r+2,cy+h+1,7)
    ovalfill(cx-r,cy-h-1,cx+r,cy+h,15)
    ovalfill(cx-r*0.8,cy-h-2*s,cx+r*0.8,cy+h*0.5,11)
    palm(cx-r*0.38,cy,s*1.35)
    palm(cx+r*0.3,cy,s)
  end
end

function draw_shore()
  cls(3)
  for i=1,65 do
    local x,y=i*53%128,i*71%127
    line(x,y,x+3+2*sin(tick/96+i/7),y,i%4==0 and 7 or 12)
  end
  circfill(64,54,51,12)
  circfill(64,54,48+sin(tick/96),7)
  circfill(64,54,46,15)
  circfill(64,51,37,11)
  for i=1,40 do
    local x,y=64+cos(i/23)*(i%34),51+sin(i/23)*(i%34)
    line(x,y,x+1,y-1, i%3==0 and 10 or 3)
  end
  palm(44,49,1.5)
  palm(81,57,1.2)

  local b=110+sin(tick/96)
  ovalfill(58,b-10,70,b+11,1)
  ovalfill(59,b-10,69,b+9,9)
  ovalfill(60,b-8,68,b+7,4)
  line(60,b+2,68,b+2,15)

  ovalfill(px-3,py-1,px+3,py+1,1)
  circfill(px,py-3,3,8)
  circfill(px,py-6,2,15)
  circfill(px,py-7,2,1)
end
