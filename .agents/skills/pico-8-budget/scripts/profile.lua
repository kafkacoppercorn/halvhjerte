-- Dump RAM in short lines so Python can account for shared addresses.
function budget_dump(name)
  for a=0,0x42ff,64 do
    local t=""
    for j=a,a+63 do
      t..=sub(tostr(peek(j),true),5,6)
    end
    printh("budget ram "..name.." "..t)
  end
end

function budget_sample(name)
  local cpu,mem=0,0
  for i=1,6 do
    local start=stat(1)
    if _update60 then _update60() else _update() end
    _draw()
    local cost=stat(1)-start
    cpu=max(cpu,cost)
    mem=max(mem,stat(0))
  end
  printh("budget frame "..name.." "..cpu.." "..mem)
  budget_dump(name)
end

budget_dump("saved")
_init()
budget_scenes()
_init=nil
_update=nil
_update60=nil
_draw=nil
