exsapi.osd_size(40, 18)
local ok = exsapi.osd_at(58, 90)
while ok do
  exsapi.osd_text(2, 4, "CUSTOM")
  exsapi.delay(64)
end
