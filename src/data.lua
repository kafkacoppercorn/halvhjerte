-- One record per line, with comma-separated numeric fields.
local function number_rows(data)
  local records={}
  for row in all(split(data,"\n",false)) do
    add(records,split(row))
  end
  return records
end

local function direction(a)
  return cos(a),sin(a)
end

-- Distance in square interaction zones.
local function box_distance(dx,dy)
  return max(abs(dx),abs(dy))
end

-- Opposite buttons cancel each other.
local function axis(i)
  return (btn(i+1) and 1 or 0)-(btn(i) and 1 or 0)
end
