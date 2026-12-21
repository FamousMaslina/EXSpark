-- Last Olympus pack level, below the stock warning area
while true do
  local n = exsapi.battery_level()
  if n then
    exsapi.draw_percent(8,42,n)
  else
    exsapi.draw_text(8,42,"[N/A]")
  end
  exsapi.delay(8)
end
