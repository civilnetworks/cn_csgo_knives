for _, ext in ipairs({ "png", "jpg" }) do
    for _, f in ipairs(file.Find("materials/csgo_knife/patterns/*." .. ext, "GAME")) do
        if (not string.StartWith(f, "debug_")) then
            resource.AddFile("materials/csgo_knife/patterns/" .. f)
        end
    end
end

for _, f in ipairs(file.Find("materials/entities/csgo_*.png", "GAME")) do
    resource.AddFile("materials/entities/" .. f)
end

for _, f in ipairs(file.Find("materials/csgo_knife/patterns/warp/*.vtf", "GAME")) do
    resource.AddFile("materials/csgo_knife/patterns/warp/" .. f)
end

for _, f in ipairs(file.Find("materials/csgo_knife/patterns/*.vtf", "GAME")) do
    resource.AddFile("materials/csgo_knife/patterns/" .. f)
end
