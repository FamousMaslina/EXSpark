-- Choose the first free slot for a status line.
while exsapi.live_view() do
  print("LIVE")
  exsapi.delay(32)
end
