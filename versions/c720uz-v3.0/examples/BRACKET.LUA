--@ram 512
local levels = {100, 200, 400}
local old = exs.iso()
local function frame(iso)
    exs.set_iso(iso)
    exs.sleep(1000)
    exs.shoot()
end
if exs.has("set_iso") and exs.has("shoot") then
    for i = 1, #levels do frame(levels[i]) end
    exs.set_iso(old)
end
