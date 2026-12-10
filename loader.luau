local url = "https://raw.githubusercontent.com/nibashiwo14/Reverie/main/"

local places = {
    [4637668954] = true,
    [5104202731] = false,
    [13822562292] = false,
    [891852901] = false,
    [137228775845999] = false,
}

local id = game.PlaceId
if not places[id] then return end
local ok, src = pcall(game.HttpGet, game, url .. "games/" .. id .. ".luau")
if not ok or type(src) ~= "string" then return end
local c = loadstring(src)
if c then
    c()
end
