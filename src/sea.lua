function init_sea()
  waves={}
  for i=1,430 do
    add(waves,{
      x=rnd(256),y=rnd(256),
      phase=rnd(),size=1+rnd(5),
      rate=6+flr(rnd(6)),
      foam=i<=100
    })
  end
end

function draw_sea()
  cls(3)
  for w in all(waves) do
    local x=(w.x-bx+80)%256-16
    local y=(w.y-by+80)%256-16
    if x<144 and y<144 then
      local a=w.phase+tick/768*w.rate
      local h=0.5+0.5*sin(a)
      local r=flr(w.size*h)
      x=flr(x+2*cos(a))
      y=flr(y+h*2)
      if r>0 then
        line(x-r,y,x+r,y,12)
        if w.foam then
          local c=h>0.76 and 7 or 6
          line(x-r,y-1,x,y-1,c)
          line(x+1,y,x+r,y,c)
          pset(x+r+2,y-1,c)
        end
      end
    end
  end
end
