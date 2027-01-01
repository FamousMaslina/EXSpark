--@ram 1024
local function sum(n)
    if n <= 0 then return 0 end
    return n + sum(n-1)
end
print(sum(10))
