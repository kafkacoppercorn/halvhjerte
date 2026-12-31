local thunder = {}
for cue in all(number_rows([[-394,8
-278,6
-185,8
-69,6
24,2
55,4
180,8
294,2
318,4
372,6
444,4]])) do
  thunder[cue[1]] = cue[2]
end

-- main.lua adds 4 before the first bolt.
local flash, bolt = -10,-3
local sky = split("16,209,109,118")

local paths = number_rows([[28,-1,42,19,40,22,57,38,51,39,75,60,65,58,87,83,84,86,112,113,107,112,124,129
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

function storm(frame)
  if frame < 0 then
    cls()
    if frame < -213 then
      title()
    else
      print("keep sailing",40,56,7)
      print("you will find it",32,66,7)
    end

    local fade = min(abs(frame+213),-frame)\2
    if fade < 16 then
      fillp((masks[fade] or 0)+0.5)
      rectfill(0,0,127,127,0)
      fillp()
    end
    return
  end

  if frame < 574 then
    local age = frame-flash
    cls(age<2 and 13 or age<5 and 1 or 0)
    if age >= 10 then return end

    for branch = bolt,bolt+3 do
      local path = paths[branch]
      for i = 3,#path,2 do
        local x,y,u,v = unpack(path,i-2,i+1)
        if branch == bolt and age < 5 then
          line(x+1,y,u+1,v,12)
        end
        line(x,y,u,v,age<5 and 7 or age<7 and 6 or 13)
      end
    end
    return
  end

  if frame < 854 then
    local fade = min(63,(frame-574)\4)
    fillp(masks[fade%16] or 0)
    rectfill(0,0,127,127,fade==63 and 0x77 or sky[fade\16+1])
  else
    draw_sea()

    -- Keep the sea at full speed.
    local fog = frame/2-122
    for x = 0,127,2 do
      local edge = 150-(fog-305)*1.6
        +12*sin(x/107+fog/185)
        +7*sin(x/49-fog/136)

      fillp()
      if edge >= 0 then rectfill(x,0,x+1,edge,7) end

      for band = 1,15 do
        fillp(masks[band]+0.5)
        rectfill(x,edge+1,x+1,edge+10,7)
        edge += 10
      end
    end
  end
  fillp()
end
