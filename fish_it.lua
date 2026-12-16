-- ============================================
-- XeraHUB - Chat Forwarder to Discord
-- ============================================
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")

-- GANTI URL WEBHOOK DI BAWAH INI DENGAN URL BARU KAMU
local WEBHOOK_URL = "https://discord.com/api/webhooks/1581501430613934130/UYt9PJzvXCNb1gLm9bFcNdhCSjXSD1qQkfjQZ5VIYrj2DVPeL-Q-_udHOAt3JXQ4oLM7"

if CoreGui:FindFirstChild("XeraForwarder") then
    CoreGui.XeraForwarder:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XeraForwarder"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 320, 0, 100)
Frame.Position = UDim2.new(0, 20, 0, 20)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Frame.Parent = ScreenGui

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -10, 1, -10)
Status.Position = UDim2.new(0, 5, 0, 5)
Status.BackgroundTransparency = 1
Status.Text = "XeraHUB Forwarder Aktif\nSemua chat dikirim ke Discord..."
Status.TextColor3 = Color3.fromRGB(0, 255, 150)
Status.Font = Enum.Font.GothamBold
Status.TextSize = 13
Status.TextWrapped = true
Status.Parent = Frame

local function sendToDiscord(rawText, senderName)
    local content = string.format("**[%s]**\n`%s`", tostring(senderName), tostring(rawText))
    
    local data = {
        ["username"] = "XeraHUB Chat Log",
        ["content"] = content
    }

    pcall(function()
        request({
            Url = WEBHOOK_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(data)
        })
    end)
end

TextChatService.OnIncomingMessage = function(message)
    local raw = message.Text
    local sender = message.TextSource and message.TextSource.Name or "?"
    
    if raw and raw ~= "" then
        sendToDiscord(raw, sender)
    end
end

print("XeraHUB Forwarder aktif! Semua chat dikirim ke Discord.")
