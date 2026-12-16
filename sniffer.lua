-- ============================================
-- XeraHUB - Remote Sniffer v2 (detail + nama remote)
-- Tujuan: menemukan RemoteEvent tangkapan ikan + isi table argumen
-- ============================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

-- GANTI dengan webhook kamu sendiri
local WEBHOOK_URL = "https://discord.com/api/webhooks/1581501430613934130/UYt9PJzvXCNb1gLm9bFcNdhCSjXSD1qQkfjQZ5VIYrj2DVPeL-Q-_udHOAt3JXQ4oLM7"

-- Isi kata kunci di sini kalau mau filter (kosongkan "" untuk kirim semua remote)
local FILTER_KEYWORD = ""

local function serialize(v)
    if typeof(v) == "table" then
        local ok, encoded = pcall(HttpService.JSONEncode, HttpService, v)
        return ok and encoded or "(table, gagal encode)"
    elseif typeof(v) == "Instance" then
        return "Instance: " .. v.Name
    elseif typeof(v) == "Vector3" then
        return string.format("Vector3(%.1f, %.1f, %.1f)", v.X, v.Y, v.Z)
    else
        return tostring(v)
    end
end

local function sendLog(remoteName, args)
    local lines = {}
    for i, v in ipairs(args) do
        table.insert(lines, string.format("arg[%d] (%s) = %s", i, typeof(v), serialize(v)))
    end

    local body = #lines > 0 and table.concat(lines, "\n") or "(tidak ada argumen)"

    if #body > 1500 then
        body = body:sub(1, 1500) .. "\n...(terpotong)"
    end

    if FILTER_KEYWORD ~= "" and not body:lower():find(FILTER_KEYWORD:lower()) then
        return
    end

    local content = string.format("**Remote:** `%s`\n```%s```", remoteName, body)

    local data = {
        username = "XeraHUB Sniffer",
        content = content,
    }

    pcall(function()
        request({
            Url = WEBHOOK_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(data),
        })
    end)
end

local hooked = {}

local function hookRemote(remote)
    if not remote:IsA("RemoteEvent") then return end
    if hooked[remote] then return end
    hooked[remote] = true

    pcall(function()
        remote.OnClientEvent:Connect(function(...)
            sendLog(remote:GetFullName(), {...})
        end)
    end)
end

for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
    hookRemote(obj)
end

ReplicatedStorage.DescendantAdded:Connect(function(obj)
    task.wait(0.1)
    hookRemote(obj)
end)

print("[XeraHUB Sniffer v2] Aktif. Remote path + isi table dikirim ke Discord.")
