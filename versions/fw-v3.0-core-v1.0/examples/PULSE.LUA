-- Count preview intervals in S3. This is not a shutter counter.
local box = exsapi.osd_claim("S3")
local n = 0
while box do
  exsapi.osd_text(2, 25, n)
  n = (n + 1) % 1000
  exsapi.delay(12)
end
