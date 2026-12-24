function follow_ghost()
  local x,y=gx-px,gy-py
  -- Keep distant coordinates out of the fixed-point square.
  if not following and box_distance(x,y)>25 then return end
  local d=sqrt(x*x+y*y)
  if d<=25 then following=true end
  if following and d>10 then
    local k=min(1.15,d-10)/d
    gx-=x*k
    gy-=y*k
  end
  ghost_hearts=advance_hearts(ghost_hearts)
  if d<6 and ghost_hearts==2 then ghost_hearts=3 end
  ghost_gap=d
end

-- Head, torso, arm and foot in the order they reappear.
local pixels=number_rows([[0,-3,7
0,-1,7
0,-2,7
1,-1,7
0,0,6]])

function draw_ghost()
  -- A steady five-step fade, with the head last to disappear.
  local x,y=flr(gx),flr(gy)
  for i=1,min(5,ghost_gap-5) do
    local dx,dy,col=unpack(pixels[i])
    pset(x+dx,y+dy,col)
  end
  if following and ghost_hearts then
    -- Leave room even when the ghost is directly overhead.
    draw_hearts(x,y,ghost_hearts,max(13,18-abs(px-x)/2))
  end
end
