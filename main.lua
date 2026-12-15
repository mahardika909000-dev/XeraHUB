-- ============================================
-- XeraHUB Loader
-- ============================================
local VERSION  = "1.0"
local HUB_NAME = "XeraHUB"

local BASE_URL = "https://raw.githubusercontent.com/mahardika909000-dev/XeraHUB/main/"

local games = {
    -- [GameId] = "nama_file.lua"
    [6701277882]  = "fish_it.lua",
    [9691752199]  = "sawah_indo.lua",
    [7326934954]  = "99_nitf.lua",
    [8316902627]  = "pvb.lua",
    [9721900284]  = "fishzar.lua",
    [9546331833]  = "sambung_kata.lua",
    [6739698191]  = "vd.lua",
    [9465913467]  = "is.lua",
    [994732206]   = "blox_fruit.lua",
    [9186719164]  = "sp.lua",
    [10200395747] = "gag2.lua",
    [10765288803] = "bsae.lua",
    [10774764208] = "anime_pixels.lua",
    [10766972131] = "throw_a_food.lua",
}

local function log(msg)
    print(string.format("[%s v%s] %s", HUB_NAME, VERSION, msg))
end

local universeId = game.GameId
local placeId    = game.PlaceId
local fileName   = games[universeId]

log(string.format("PlaceId: %d | UniverseId: %d", placeId, universeId))

if not fileName then
    local msg = string.format(
        "\n[%s] Game belum didukung!\nPlaceId: %d\nUniverseId: %d!",
        HUB_NAME, placeId, universeId
    )
    warn(msg)
    print(msg)
    return
end

log(string.format("Game didukung! UniverseId: %d", universeId))
log("Loading script...")

local url = BASE_URL .. fileName

local ok, err = pcall(function()
    local source = game:HttpGet(url)
    local fn = loadstring(source)
    if not fn then
        error("loadstring gagal — source tidak valid")
    end
    fn()
end)

if not ok then
    warn(string.format("[%s] Gagal load script: %s", HUB_NAME, tostring(err)))
end
