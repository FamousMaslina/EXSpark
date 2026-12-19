local ok = exsapi.osd_claim("RSlot")
while ok do
  exsapi.osd_text(1, 2, "TOP")
  exsapi.delay(40)
  exsapi.osd_text(1, 165, "BOTTOM")
  exsapi.delay(40)
end
