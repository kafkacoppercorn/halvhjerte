-- One record per line, with comma-separated numeric fields.
local function number_rows(data)
  local records={}
  for row in all(split(data,"\n",false)) do
    add(records,split(row))
  end
  return records
end

local function direction(a,s)
  s=s or 1
  return cos(a)*s,sin(a)*s
end

-- Distance in square interaction zones.
local function box_distance(dx,dy)
  return max(abs(dx),abs(dy))
end

-- Opposite buttons cancel each other.
local function axis(i)
  return (btn(i+1) and 1 or 0)-(btn(i) and 1 or 0)
end

-- Each row gives the tool, colour and two offsets. The second offset
-- can follow a separate anchor, e.g. the hand at the end of an arm.
local tools={line,ovalfill,rectfill,rect,circ,circfill}
local function sketch(data)
  local rows=number_rows(data)
  return function(x,y,u,v,limit)
    u,v=u or x,v or y
    for i=1,limit or #rows do
      local tool,col,a,b,c,d=unpack(rows[i])
      if d then
        tools[tool](x+a,y+b,u+c,v+d,col)
      else
        -- Circles follow the second anchor (a hand, for example).
        tools[tool](u+a,v+b,c,col)
      end
    end
  end
end
