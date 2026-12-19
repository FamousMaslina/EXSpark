-- Claim a custom 40 by 18 box. Fall back to an available slot.
exsapi.osd_size(40, 18)
local box = exsapi.osd_at(58, 90)
if not box then
  box = exsapi.osd_claim("AUTO")
end
while box do
  exsapi.osd_text(2, 4, "MY C2")
  exsapi.delay(32)
end
