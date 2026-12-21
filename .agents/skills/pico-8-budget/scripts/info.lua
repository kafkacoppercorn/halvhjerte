cls()
cursor(0,0)
info()
-- Read the native INFO display using the console's own digit glyphs.
function budget_glyph(x,y)
  local n=0
  for j=y,y+4 do
    for i=x,x+2 do
      n=n*2+(pget(i,j)>0 and 1 or 0)
    end
  end
  return n
end
local digits={[0]=""}
for d=0,9 do
  print(d,0,100,7)
  digits[budget_glyph(0,100)]=tostr(d)
  rectfill(0,100,4,105,0)
end
for y=6,18,6 do
  local t=""
  for x=48,104,4 do
    t..=digits[budget_glyph(x,y)] or " "
  end
  printh("budget info "..t)
end
_init=nil
_update=nil
_update60=nil
_draw=nil
