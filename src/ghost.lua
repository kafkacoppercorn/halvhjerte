function follow_ghost()
  local x,y=gx-px,gy-py
  -- Keep distant coordinates out of the fixed-point square.
  if not following and max(abs(x),abs(y))>25 then return end
  local d=sqrt(x*x+y*y)
  if d<=25 then following=true end
  if following and d>10 then
    local k=min(1.15,d-10)/d
    gx-=x*k
    gy-=y*k
  end
  if d<6 then ghost_hearts=false end
  ghost_gap=d
end

function draw_ghost()
  -- A steady five-step fade, with the head last to disappear.
  local x,y=flr(gx),flr(gy)
  local d=ghost_gap
  if d>=6 then pset(x,y-3,7) end
  if d>=7 then pset(x,y-1,7) end
  if d>=8 then pset(x,y-2,7) end
  if d>=9 then pset(x+1,y-1,7) end
  if d>=10 then pset(x,y,6) end
  if following and ghost_hearts then
    -- Lose three dither pixels per missing ghost pixel. Leave room
    -- between the bubbles even when the ghost is directly overhead.
    draw_hearts(x,y,2+3*max(0,10-flr(d)),max(13,18-abs(px-x)/2))
  end
end
