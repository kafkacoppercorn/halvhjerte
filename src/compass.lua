local bearings={"e","ne","n","nw","w","sw","s","se"}

function draw_compass()
  local pos=(ashore and foot_heading or heading)*160
  rectfill(18,2,110,14,1)
  rect(19,2,109,13,9)
  line(20,12,108,12,4)
  clip(21,3,87,9)
  line(21,11,107,11,15)
  -- pico-8 angles increase to port, so east appears right of north
  for i=flr(pos/5)-9,flr(pos/5)+9 do
    local x=64+flr(pos-i*5+0.5)
    line(x,11,x,9+i%2,15)
    if i%4==0 then
      local label=bearings[1+(i/4)%8]
      print(label,x+1-2*#label,4,i%32==8 and 8 or 7)
    end
  end
  clip()
  for i=0,2 do
    line(62+i,i+1,66-i,i+1,8)
    line(62+i,13-i,66-i,13-i,8)
  end
end
