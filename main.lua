if not game:IsLoaded() then
    game.Loaded:Wait()
end

if shared.CemehLoaded then
    return
end

local base = "https://raw.githubusercontent.com/cemehkorol/CEMEH_HUB/refs/heads/main/"

local url = base .. "modules/" .. game.PlaceId .. ".lua"

local success, err = pcall(function()
    local source = game:HttpGet(url)
    local fn, compileError = loadstring(source)

    assert(fn, compileError)

    shared.CemehLoaded = true
    fn()
end)

if not success then
    shared.CemehLoaded = nil
    warn("CEMEH HUB: " .. tostring(err))
end
