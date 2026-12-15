local gui = Instance.new("ScreenGui")
gui.Name = "XeraTest"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 300, 0, 50)
label.Position = UDim2.new(0.5, -150, 0.1, 0)
label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
label.TextColor3 = Color3.fromRGB(0, 255, 0)
label.Text = "XeraHUB: Fish It loaded!"
label.Font = Enum.Font.Code
label.TextSize = 16
label.Parent = gui
