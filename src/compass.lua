local bearings={"e","ne","n","nw","w","sw","s","se"}

function draw_compass()
  local x,y=113,14
  -- wooden case, brass rim and parchment dial
  circfill(x,y+1,12,1)
  circfill(x,y,12,0)
  circfill(x,y,11,4)
  circ(x,y,10,9)
  circfill(x,y,9,1)
  circfill(x,y,8,15)
  circfill(x,y-1,7,7)
  for i=0,15 do
    local u,v=cos(i/16),sin(i/16)
    local r=i%4==0 and 5 or i%2==0 and 6 or 7
    line(x+u*r+0.5,y+v*r+0.5,x+u*8+0.5,y+v*8+0.5,4)
    if i%4==2 then
      pset(x+u*10+0.5,y+v*10+0.5,10)
    end
  end

  -- the overhead camera always looks north
  local a=ashore and 0.25 or 0.5-heading
  local u,v=cos(a),sin(a)
  for i=-6,7 do
    local r=1.6-abs(i)*0.22
    local px,py=x+u*i+0.5,y+v*i+0.5
    line(px-v*r,py+u*r,px+v*r,py-u*r,i>0 and 8 or 1)
  end
  line(x,y,x-6*u+0.5,y-6*v+0.5,1)
  line(x,y,x+7*u+0.5,y+7*v+0.5,8)
  circfill(x,y,1,4)
  pset(x,y,10)

  local dir=ashore and foot_heading or heading
  local label=bearings[1+flr(dir*8+0.5)%8]
  rectfill(x-6,y+10,x+6,y+18,0)
  rect(x-5,y+10,x+5,y+17,9)
  rectfill(x-4,y+11,x+4,y+16,1)
  -- give west a wider glyph than the tiny system font
  if sub(label,-1)=="w" then
    local left=x-2*#label
    if #label==2 then print(sub(label,1,1),left,y+11,7) end
    local a,b=x+2*#label-4,y+11
    line(a,b,a,b+3,7)
    line(a+1,b+4,a+2,b+2,7)
    line(a+2,b+2,a+3,b+4,7)
    line(a+4,b,a+4,b+3,7)
  else
    print(label,x+1-2*#label,y+11,7)
  end
end
