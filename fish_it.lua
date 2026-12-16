-- ============================================
-- XeraHUB - Chat Scanner (Cek Raw Text)
-- ============================================
local CoreGui = game:GetService("CoreGui")
local TextChatService = game:GetService("TextChatService")

if CoreGui:FindFirstChild("XeraScanner") then
    CoreGui.XeraScanner:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XeraScanner"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 400, 0, 200)
Frame.Position = UDim2.new(0, 20, 0, 20)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 25)
Title.Text = "XeraHUB Chat Scanner (Raw Text)"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.Parent = Frame

local LogBox = Instance.new("TextBox")
LogBox.Size = UDim2.new(1, -10, 1, -35)
LogBox.Position = UDim2.new(0, 5, 0, 30)
LogBox.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
LogBox.TextColor3 = Color3.fromRGB(200, 200, 200)
LogBox.Text = "Menunggu chat server..."
LogBox.Font = Enum.Font.Code
LogBox.TextSize = 11
LogBox.TextWrapped = true
LogBox.TextEditable = false
LogBox.TextXAlignment = Enum.TextXAlignment.Left
LogBox.TextYAlignment = Enum.TextYAlignment.Top
LogBox.Parent = Frame

local function addLog(text)
    LogBox.Text = text .. "\n" .. LogBox.Text
end

TextChatService.OnIncomingMessage = function(message)
    local raw = message.Text
    local sender = message.TextSource and message.TextSource.Name or "?"
    addLog("[" .. sender .. "]: " .. tostring(raw))
end

print("XeraHUB Chat Scanner aktif!")
