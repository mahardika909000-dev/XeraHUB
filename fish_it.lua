-- Versi simpel untuk tes
local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("XeraFishGUI") then
    CoreGui.XeraFishGUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XeraFishGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0, 20, 0, 20)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.Parent = ScreenGui

local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(1, -20, 0, 40)
Label.Position = UDim2.new(0, 10, 0, 10)
Label.BackgroundTransparency = 1
Label.Text = "XeraHUB GUI Test - Berhasil!"
Label.TextColor3 = Color3.fromRGB(0, 255, 150)
Label.Font = Enum.Font.GothamBold
Label.TextSize = 16
Label.Parent = Frame

local UrlBox = Instance.new("TextBox")
UrlBox.Size = UDim2.new(1, -20, 0, 35)
UrlBox.Position = UDim2.new(0, 10, 0, 55)
UrlBox.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
UrlBox.TextColor3 = Color3.fromRGB(255, 255, 255)
UrlBox.PlaceholderText = "Paste URL Webhook di sini..."
UrlBox.Text = ""
UrlBox.Font = Enum.Font.Code
UrlBox.TextSize = 12
UrlBox.Parent = Frame

local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(1, -20, 0, 30)
SaveBtn.Position = UDim2.new(0, 10, 0, 100)
SaveBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
SaveBtn.Text = "Simpan URL"
SaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 13
SaveBtn.Parent = Frame

print("XeraHUB GUI Loaded!")
