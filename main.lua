if not game:IsLoaded() then
    game.Loaded:Wait()
end

if shared.CemehLoaded then
    return
end

local base = "https://raw.githubusercontent.com/cemehkorol/CEMEH_HUB/refs/heads/main/"

print("CEMEH HUB PlaceId:", game.PlaceId)

local url = base .. "modules/" .. game.PlaceId .. ".lua"

print("Loading module:", url)

local success, err = pcall(function()
    local source = game:HttpGet(url)

    assert(source and #source > 0, "Module is empty")

    local fn, compileError = loadstring(source)
    assert(fn, compileError)

    fn()
    shared.CemehLoaded = true
end)

if not success then
    shared.CemehLoaded = nil
    warn("CEMEH HUB ERROR: " .. tostring(err))
end
