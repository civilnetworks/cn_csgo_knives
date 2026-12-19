for _, f in ipairs(file.Find("materials/models/csgo_knife/*.vtf", "GAME")) do
    resource.AddFile("materials/models/csgo_knife/" .. f)
end

for _, f in ipairs(file.Find("materials/models/csgo_knife/warp/*.vtf", "GAME")) do
    resource.AddFile("materials/models/csgo_knife/warp/" .. f)
end

for _, f in ipairs(file.Find("materials/entities/csgo_*.png", "GAME")) do
    resource.AddFile("materials/entities/" .. f)
end
