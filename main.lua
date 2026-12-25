if not game:IsLoaded() then
    game.Loaded:Wait()
end

if shared.CemehLoaded then
    return
end

local base = "https://raw.githubusercontent.com/cemehkorol/CEMEH-HUB/refs/heads/main/"

local url = base .. "modules/" .. game.PlaceId .. ".lua"

print("CEMEH HUB STARTED")
print("PLACE ID:", game.PlaceId)
print("MODULE URL:", url)

local success, err = pcall(function()
    local source = game:HttpGet(url)
    assert(source and #source > 0, "Module not found or empty")

    local fn, compileError = loadstring(source)
    assert(fn, compileError)

    fn()
    shared.CemehLoaded = true
end)

if not success then
    shared.CemehLoaded = nil
    warn("CEMEH HUB ERROR: " .. tostring(err))
end
