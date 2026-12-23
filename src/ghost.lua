function follow_ghost()
  local x,y=gx-px,gy-py
  -- Keep distant coordinates out of the fixed-point square.
  if not following and max(abs(x),abs(y))>25 then return end
  local d=sqrt(x*x+y*y)
  if d<=25 then following=true end
  if not following then return end

  -- Leave room for pixel rounding. Turn only when the sailor closes the gap.
  if d<10.74 then
    local a=atan2(x,y)+1/48
    gx,gy=px+10.75*cos(a),py+10.75*sin(a)
  elseif d>10.75 then
    local k=min(1.15,d-10.75)/d
    gx-=x*k
    gy-=y*k
  end
end
