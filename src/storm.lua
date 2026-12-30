local intro_sounds={}
for r in all(number_rows([[-394,8
-278,6
-185,8
-69,6
24,2
55,4
180,8
294,2
318,4
372,6
444,4
906,12
967,14]])) do intro_sounds[r[1]]=r[2] end
local flash,bolt=-10,-3
local sky=split("16,209,109,118")
local forks=number_rows([[28,-1,42,19,40,22,57,38,51,39,75,60,65,58,87,83,84,86,112,113,107,112,124,129
42,19,40,30,31,34,32,37,8,50
75,60,91,57,96,59,114,52,119,53,129,48
87,83,86,94,80,99,81,105,73,114
108,-1,99,17,100,21,76,45,84,43,61,64,62,69,34,90,44,87,25,109,26,113,10,129
99,17,87,20,81,18,64,25,56,24,44,31
61,64,58,77,65,86,63,90,71,107
34,90,16,92,14,95,-1,98
6,-1,29,21,24,20,47,37,44,41,70,53,60,54,94,77,92,82,119,94,115,96,129,106
29,21,41,24,45,21,58,25,61,23,77,28
44,41,46,53,38,64,40,67,27,84
94,77,97,89,90,104,91,111,85,129
94,-1,73,23,79,20,66,42,70,44,48,68,54,67,21,94,24,99,-1,118
73,23,57,25,50,33,45,31,20,41
66,42,83,52,84,59,101,64,105,73,129,81
48,68,42,88,45,91,37,109
51,-1,67,17,63,18,81,36,70,32,76,45,52,68,62,64,43,91,48,90,32,114,34,117,25,129
67,17,50,26,43,23,27,36,23,34,-1,42
76,45,88,50,94,47,110,61,113,60,129,78
52,68,68,77,69,85,91,101,88,103,103,122]])

local wings=split("0,1,2,1,0,1,2,1,1,1,1,1")

function storm(t)
  if t<0 then
    cls()
    if t< -213 then
      title()
    else
      print("keep sailing",40,56,7)
      print("you will find it",32,66,7)
    end
    local f=min(abs(t+213),-t)\2
    if f<16 then
      fillp((masks[f] or 0)+0.5)
      rectfill(0,0,127,127,0)
      fillp()
    end
    return
  end
  if t<574 then
    local f=t-flash
    cls(f<2 and 13 or f<5 and 1 or 0)
    if f<10 then
      for j=bolt,bolt+3 do
        local p=forks[j]
        for k=3,#p,2 do
          local x,y,u,v=unpack(p,k-2,k+1)
          if j==bolt and f<5 then line(x+1,y,u+1,v,12) end
          line(x,y,u,v,f<5 and 7 or f<7 and 6 or 13)
        end
      end
    end
    return
  end
  -- Half-speed fade and fog, with the sea still moving at normal speed.
  t=t/2-122
  if t<305 then
    local f=min(63,(t-165)\2)
    fillp(masks[f%16] or 0)
    rectfill(0,0,127,127,f==63 and 0x77 or sky[f\16+1])
    fillp()
  else
    draw_sea()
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
    fillp()
    for i=0,1 do
      local x=t-369-i*19
      spr(144+wings[x\2%12+1],x,30+i*9+6*sin(x/180))
    end
  end
end
