-- ============================================
-- XeraHUB - Fish It Webhook Notifier
-- ============================================
local WEBHOOK_URL = "https://discord.com/api/webhooks/ISI_WEBHOOK_KAMU"

local function sendWebhook(content)
    local data = {
        ["content"] = content,
        ["username"] = "XeraHUB Catcher",
        ["avatar_url"] = "https://i.imgur.com/0X1.gif"
    }
    
    local json = game:GetService("HttpService"):JSONEncode(data)
    
    pcall(function()
        request({
            Url = WEBHOOK_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = json
        })
    end)
end

-- Deteksi Chat Server
local TextChatService = game:GetService("TextChatService")

TextChatService.OnIncomingMessage = function(message)
    local text = message.Text
    local senderName = message.TextSource and message.TextSource.Name or "Unknown"

    -- Logika deteksi sederhana (perlu disesuaikan dengan format chat game Fish It)
    -- Contoh format chat: "PlayerName caught a Golden Big Fish!"
    if string.find(text, "caught") or string.find(text, "Fish") or string.find(text, "Big") then
        
        local embed = string.format(
            "**🎣 Tangkapan Baru!**\n**Player:** %s\n**Pesan:** %s",
            senderName, text
        )
        
        sendWebhook(embed)
    end
end

print("XeraHUB Webhook Notifier aktif!")
