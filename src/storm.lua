local thunder={[24]=2,[55]=4,[96]=6,[156]=8}
local sky=split("0,1,13,6,7")
local forks=number_rows([[28,-1,42,19,40,22,57,38,51,39,75,60,65,58,87,83,84,86,112,113,107,112,124,129
42,19,40,30,31,34,32,37,8,50
75,60,91,57,96,59,114,52,119,53,129,48
87,83,86,94,80,99,81,105,73,114
108,-1,99,17,100,21,76,45,84,43,61,64,62,69,34,90,44,87,25,109,26,113,10,129
99,17,87,20,81,18,64,25,56,24,44,31
61,64,58,77,65,86,63,90,71,107
34,90,16,92,14,95,-1,98]])

function storm(t)
  if t<165 then
    local i=t<55 and 1 or 5
    local f=t-(i==1 and 24 or 55)
    cls()
    if f>=0 and f<10 then
      cls(f<2 and 13 or f<5 and 1 or 0)
      for j=i,i+3 do
        local p=forks[j]
        for k=3,#p,2 do
          local x,y,u,v=p[k-2],p[k-1],p[k],p[k+1]
          if j==i and f<5 then line(x+1,y,u+1,v,12) end
          line(x,y,u,v,f<5 and 7 or f<7 and 6 or 13)
        end
      end
    end
  elseif t<305 then
    local f=min(63,(t-165)\2)
    local i=f\16+1
    fillp(masks[f%16] or 0)
    rectfill(0,0,127,127,f==63 and 0x77 or sky[i]+16*sky[i+1])
  else
    draw_sea()
    draw_boat()
    draw_compass()
    for x=0,127,2 do
      local y=150-(t-305)*1.6+12*sin(x/107+t/185)+7*sin(x/49-t/136)
      fillp()
      if y>=0 then rectfill(x,0,x+1,y,7) end
      for i=1,15 do
        fillp(masks[i]+0.5)
        rectfill(x,y+1,x+1,y+10,7)
        y+=10
      end
    end
  end
  fillp()
end
