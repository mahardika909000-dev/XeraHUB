-- ============================================
-- XeraHUB - Remote Sniffer (kirim ke Discord)
-- Tujuan: menemukan RemoteEvent tangkapan ikan
-- ============================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

-- GANTI dengan webhook kamu sendiri
local WEBHOOK_URL = "https://discord.com/api/webhooks/1581501430613934130/UYt9PJzvXCNb1gLm9bFcNdhCSjXSD1qQkfjQZ5VIYrj2DVPeL-Q-_udHOAt3JXQ4oLM7"

local function sendLog(remoteName, args)
    local lines = {}
    for i, v in ipairs(args) do
        table.insert(lines, string.format("arg[%d] = (%s) %s", i, typeof(v), tostring(v)))
    end

    local content = string.format(
        "**Remote:** `%s`\n```%s```",
        remoteName,
        #lines > 0 and table.concat(lines, "\n") or "(tidak ada argumen)"
    )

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

print("[XeraHUB Sniffer] Aktif, semua remote event dikirim ke Discord.")
