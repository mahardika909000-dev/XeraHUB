-- ============================================
-- XeraHUB - Fish It Webhook Catcher (With GUI)
-- ============================================
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")

-- Cek apakah GUI sudah ada (biar tidak dobel saat re-execute)
if CoreGui:FindFirstChild("XeraFishGUI") then
    CoreGui.XeraFishGUI:Destroy()
end

-- ============================================
-- 1. BUAT GUI
-- ============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XeraFishGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 260)
MainFrame.Position = UDim2.new(0, 20, 0, 20)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Bisa digeser
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
Title.Text = "XeraHUB - Webhook Catcher"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = Title

-- ============================================
-- 2. KOLOM INPUT URL WEBHOOK
-- ============================================
local UrlLabel = Instance.new("TextLabel")
UrlLabel.Size = UDim2.new(1, -20, 0, 20)
UrlLabel.Position = UDim2.new(0, 10, 0, 45)
UrlLabel.BackgroundTransparency = 1
UrlLabel.Text = "Discord Webhook URL:"
UrlLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
UrlLabel.Font = Enum.Font.Gotham
UrlLabel.TextSize = 12
UrlLabel.TextXAlignment = Enum.TextXAlignment.Left
UrlLabel.Parent = MainFrame

local UrlBox = Instance.new("TextBox")
UrlBox.Size = UDim2.new(1, -20, 0, 35)
UrlBox.Position = UDim2.new(0, 10, 0, 70)
UrlBox.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
UrlBox.TextColor3 = Color3.fromRGB(255, 255, 255)
UrlBox.PlaceholderText = "https://discord.com/api/webhooks/..."
UrlBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
UrlBox.Text = ""
UrlBox.Font = Enum.Font.Code
UrlBox.TextSize = 11
UrlBox.ClearTextOnFocus = false
UrlBox.Parent = MainFrame

local UrlBoxCorner = Instance.new("UICorner")
UrlBoxCorner.CornerRadius = UDim.new(0, 6)
UrlBoxCorner.Parent = UrlBox

-- Tombol Save URL
local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(0.5, -15, 0, 35)
SaveBtn.Position = UDim2.new(0, 10, 0, 115)
SaveBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
SaveBtn.Text = "💾 Simpan URL"
SaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.TextSize = 13
SaveBtn.Parent = MainFrame

local SaveBtnCorner = Instance.new("UICorner")
SaveBtnCorner.CornerRadius = UDim.new(0, 6)
SaveBtnCorner.Parent = SaveBtn

-- Tombol Clear URL
local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0.5, -15, 0, 35)
ClearBtn.Position = UDim2.new(0.5, 5, 0, 115)
ClearBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
ClearBtn.Text = "🗑️ Hapus URL"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.TextSize = 13
ClearBtn.Parent = MainFrame

local ClearBtnCorner = Instance.new("UICorner")
ClearBtnCorner.CornerRadius = UDim.new(0, 6)
ClearBtnCorner.Parent = ClearBtn

-- ============================================
-- 3. STATUS & LOG BOX
-- ============================================
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 20)
StatusLabel.Position = UDim2.new(0, 10, 0, 160)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: Menunggu URL..."
StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = MainFrame

local LogBox = Instance.new("TextBox")
LogBox.Size = UDim2.new(1, -20, 0, 65)
LogBox.Position = UDim2.new(0, 10, 0, 185)
LogBox.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
LogBox.TextColor3 = Color3.fromRGB(150, 150, 150)
LogBox.Text = "Log: Belum ada tangkapan terdeteksi."
LogBox.Font = Enum.Font.Code
LogBox.TextSize = 10
LogBox.TextWrapped = true
LogBox.TextEditable = false
LogBox.TextXAlignment = Enum.TextXAlignment.Left
LogBox.TextYAlignment = Enum.TextYAlignment.Top
LogBox.Parent = MainFrame

local LogBoxCorner = Instance.new("UICorner")
LogBoxCorner.CornerRadius = UDim.new(0, 6)
LogBoxCorner.Parent = LogBox

-- ============================================
-- 4. VARIABEL & FUNGSI UTAMA
-- ============================================
local WEBHOOK_URL = "" -- Disimpan di memori (bisa juga pakai getgenv)

local function updateStatus(text, color)
    StatusLabel.Text = "Status: " .. text
    StatusLabel.TextColor3 = color or Color3.fromRGB(255, 200, 0)
end

local function updateLog(text)
    LogBox.Text = "Log: " .. text
end

local function sendWebhook(playerName, fishName, mutation, size)
    if WEBHOOK_URL == "" then
        updateStatus("URL Webhook belum diisi!", Color3.fromRGB(255, 80, 80))
        return
    end

    local data = {
        ["username"] = "XeraHUB Catcher",
        ["embeds"] = {{
            ["title"] = "🎣 Tangkapan Server Terdeteksi!",
            ["color"] = 65280,
            ["fields"] = {
                { ["name"] = "👤 Display Name", ["value"] = tostring(playerName), ["inline"] = true },
                { ["name"] = "🐟 Jenis Ikan", ["value"] = tostring(fishName), ["inline"] = true },
                { ["name"] = "🧬 Mutasi", ["value"] = tostring(mutation), ["inline"] = true },
                { ["name"] = "📏 Ukuran / Big", ["value"] = tostring(size), ["inline"] = true }
            },
            ["footer"] = { ["text"] = "XeraHUB v1.0" },
            ["timestamp"] = DateTime.now():ToIsoDate()
        }}
    }

    local ok, err = pcall(function()
        request({
            Url = WEBHOOK_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(data)
        })
    end)

    if ok then
        updateStatus("Terkirim ke Discord!", Color3.fromRGB(0, 255, 150))
        updateLog(playerName .. " -> " .. fishName .. " (" .. mutation .. ")")
    else
        updateStatus("Gagal kirim: " .. tostring(err), Color3.fromRGB(255, 80, 80))
    end
end

-- ============================================
-- 5. TOMBOL SAVE & CLEAR
-- ============================================
SaveBtn.MouseButton1Click:Connect(function()
    local url = UrlBox.Text
    if url == "" or not url:find("https://discord.com/api/webhooks/") then
        updateStatus("URL tidak valid! Harus diawali https://discord.com/api/webhooks/", Color3.fromRGB(255, 80, 80))
        return
    end
    WEBHOOK_URL = url
    updateStatus("URL tersimpan & siap!", Color3.fromRGB(0, 255, 150))
    updateLog("Webhook aktif: " .. url:sub(1, 50) .. "...")
end)

ClearBtn.MouseButton1Click:Connect(function()
    UrlBox.Text = ""
    WEBHOOK_URL = ""
    updateStatus("URL dihapus.", Color3.fromRGB(255, 200, 0))
    updateLog("Webhook dinonaktifkan.")
end)

-- ============================================
-- 6. BACA CHAT SERVER ROBLOX
-- ============================================
TextChatService.OnIncomingMessage = function(message)
    local rawText = message.Text
    if not rawText or rawText == "" then return end

    -- Coba beberapa pola format chat game Fish It
    -- Pola 1: "Player caught Golden Trout (Big) (Mutated)"
    local displayName, fishName, size, mutation =
        rawText:match("^(.+) caught a (.+) %((.-)%) %((.-)%)$")

    -- Pola 2: "Player caught Golden Trout (Big)"
    if not displayName then
        displayName, fishName, size = rawText:match("^(.+) caught a (.+) %((.-)%)$")
    end

    -- Pola 3: fallback - deteksi kata kunci
    if not fishName then
        if rawText:find("Big") or rawText:find("Mutated") or rawText:find("caught") then
            sendWebhook("Unknown", rawText, "Terdeteksi", "Terdeteksi")
        end
        return
    end

    sendWebhook(displayName, fishName, mutation or "Normal", size or "Normal")
end

updateStatus("Siap! Masukkan URL Webhook lalu klik Simpan.", Color3.fromRGB(255, 200, 0))
print("XeraHUB GUI Loaded!")
