function follow_ghost()
  local x,y=px-gx,py-gy
  -- Keep distant coordinates out of the fixed-point square.
  if not following and max(abs(x),abs(y))>25 then return end
  local d=sqrt(x*x+y*y)
  if d<=25 then following=true end
  if following and d>7 then
    local k=min(1.15,d-7)/d
    gx+=x*k
    gy+=y*k
  end
end
