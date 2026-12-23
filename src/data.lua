-- One record per line, with comma-separated numeric fields.
local function number_rows(data)
  local records={}
  for row in all(split(data,"\n",false)) do
    add(records,split(row))
  end
  return records
end
