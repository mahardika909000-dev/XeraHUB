local CoreGui = game:GetService("CoreGui")

local function showError(msg)
    local gui = Instance.new("ScreenGui")
    gui.Name = "XeraErr"
    gui.ResetOnSpawn = false
    gui.Parent = CoreGui
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 100)
    l.Position = UDim2.new(0, 0, 0, 50)
    l.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    l.TextColor3 = Color3.fromRGB(255, 80, 80)
    l.Text = tostring(msg)
    l.TextScaled = true
    l.TextWrapped = true
    l.Parent = gui
end

local url = "https://raw.githubusercontent.com/mahardika909000-dev/XeraHUB/main/fish_it.lua"

local ok, res = pcall(function()
    return game:HttpGet(url)
end)

if not ok then
    showError("HttpGet gagal: " .. tostring(res))
    return
end

local fn, loadErr = loadstring(res)
if not fn then
    showError("Loadstring gagal: " .. tostring(loadErr))
    return
end

local runOk, runErr = pcall(fn)
if not runOk then
    showError("Error saat jalan: " .. tostring(runErr))
    return
end

showError("SEMUA BERHASIL! Cek GUI di layar.")
