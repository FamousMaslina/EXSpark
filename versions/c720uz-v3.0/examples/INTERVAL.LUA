--@ram 512
-- Allow time to put the camera down. Each shot waits for its save.
local function series(count, gap)
    for i = 1, count do
        exs.shoot()
        if i < count then exs.sleep(gap) end
    end
end
if exs.has("shoot") then
    exs.sleep(3000)
    series(3, 5000)
end
