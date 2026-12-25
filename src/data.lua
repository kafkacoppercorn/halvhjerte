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

local function relative(x,y,u,v)
  return x*u+y*v,y*u-x*v
end

-- x, y, drift x/y, life, optional colour
local function drift(list,dx,dy)
  for p in all(list) do
    p[1]+=p[3]-dx
    p[2]+=p[4]-dy
    p[5]-=1
    if p[5]<=0 then del(list,p) end
  end
end

local function box_distance(dx,dy)
  return max(abs(dx),abs(dy))
end

local function axis(i)
  return (btn(i+1) and 1 or 0)-(btn(i) and 1 or 0)
end

-- Rows: tool, ink, offsets, optional unscaled y shifts.
-- Subtract before rounding for upward and leftward spray.
local tools={line,ovalfill,rectfill,rect,circ,circfill}
local function sketch(data)
  local rows=number_rows(data)
  return function(x,y,u,v,limit,w,h)
    u,v,w,h=u or x,v or y,w or -1,h or -1
    for i=1,limit or #rows do
      local tool,col,a,b,c,d,dy,dv=unpack(rows[i])
      if d then
        tools[tool](x-a*w,y-b*h+(dy or 0),u+c*abs(w),v-d*h+(dv or 0),col)
      else
        tools[tool](u-a*w,v-b*h,c*abs(h),col)
      end
    end
  end
end
