-- ============================================
-- XeraHUB - Fish It
-- ============================================
local VERSION  = "1.1"
local HUB_NAME = "XeraHUB"
local BRANCH   = "main" -- ganti ke tag rilis untuk versi stabil
local BASE_URL = "https://raw.githubusercontent.com/mahardika909000-dev/XeraHUB/" .. BRANCH .. "/"

local GAME_ID   = 6701277882
local GAME_NAME = "Fish It"
local FILE_NAME = "fish_it.lua"
local MAX_RETRY = 3

-- Cegah eksekusi ganda
local env = (getgenv and getgenv()) or _G
if env.XeraHUB_Loaded then
    warn("[" .. HUB_NAME .. "] Sudah berjalan.")
    return
end

local function notify(text, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = HUB_NAME .. " v" .. VERSION,
            Text = text,
            Duration = duration or 5,
        })
    end)
    print("[" .. HUB_NAME .. "] " .. text)
end

-- Cek executor
if type(loadstring) ~= "function" or not pcall(function() return game.HttpGet end) then
    notify("Executor tidak mendukung loadstring/HttpGet.", 8)
    return
end

-- Cek game
if game.GameId ~= GAME_ID then
    notify("Script ini khusus " .. GAME_NAME .. " (GameId kamu: " .. tostring(game.GameId) .. ")", 8)
    return
end

local function fetch(url)
    local lastErr
    for attempt = 1, MAX_RETRY do
        local ok, res = pcall(game.HttpGet, game, url)
        if ok and type(res) == "string" and #res > 0 then
            return res
        end
        lastErr = res
        task.wait(attempt)
    end
    return nil, tostring(lastErr)
end

local source, fetchErr = fetch(BASE_URL .. FILE_NAME)
if not source then
    notify("Gagal mengunduh " .. GAME_NAME .. ": " .. fetchErr, 8)
    return
end

local fn, compileErr = loadstring(source)
if not fn then
    notify("Error kompilasi: " .. tostring(compileErr), 8)
    return
end

env.XeraHUB_Loaded = true
notify("Memuat " .. GAME_NAME .. "...", 3)

local ok, runErr = xpcall(fn, debug.traceback)
if not ok then
    env.XeraHUB_Loaded = false
    notify("Error saat menjalankan. Lihat console.", 8)
    warn("[" .. HUB_NAME .. "] " .. tostring(runErr))
end
