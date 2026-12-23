local trimmed = 0
local total = 0
for line in io.lines() do
  total = total + 1
  local clean, n = line:gsub("%s+$", "")
  if n > 0 then trimmed = trimmed + 1 end
  if not io.write(clean .. "\n") then os.exit(0) end
end
io.stderr:write(string.format('{"lines":%d,"trimmed":%d}\n', total, trimmed))