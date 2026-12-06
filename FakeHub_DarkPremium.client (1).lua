-- FAKE HUB - DARK PREMIUM
-- Client-side visual demo only.
-- Does NOT grant real Robux, fruits, gifts, or gamepasses.
-- Intended for a Roblox Studio LocalScript.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("FakeHubDarkPremium")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "FakeHubDarkPremium"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local purple = Color3.fromRGB(177, 105, 255)
local dark = Color3.fromRGB(18, 14, 25)
local panel = Color3.fromRGB(37, 27, 50)
local white = Color3.fromRGB(245, 240, 255)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(470, 330)
main.Position = UDim2.new(0.5, -235, 0.5, -165)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", main)
stroke.Color = purple
stroke.Thickness = 1.5

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -55, 0, 48)
header.Position = UDim2.fromOffset(14, 0)
header.BackgroundTransparency = 1
header.Text = "FAKE HUB  |  DARK PREMIUM"
header.TextColor3 = white
header.TextSize = 16
header.Font = Enum.Font.GothamBold
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -43, 0, 9)
close.Text = "×"
close.TextSize = 22
close.TextColor3 = white
close.BackgroundColor3 = Color3.fromRGB(92, 42, 115)
close.Parent = main
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 125, 1, -60)
sidebar.Position = UDim2.fromOffset(10, 52)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 9)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -155, 1, -60)
content.Position = UDim2.fromOffset(145, 52)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 9)

local pages = {}
local function makePage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, -16, 1, -16)
    page.Position = UDim2.fromOffset(8, 8)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
    return page
end

local function label(parent, text, y, size)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 28)
    l.Position = UDim2.fromOffset(4, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = white
    l.TextSize = size or 13
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function button(parent, text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -12, 0, 34)
    b.Position = UDim2.fromOffset(6, y)
    b.BackgroundColor3 = Color3.fromRGB(67, 43, 88)
    b.TextColor3 = white
    b.Text = text
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.BorderSizePixel = 0
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local notice
local function notify(text)
    if notice then notice:Destroy() end
    notice = Instance.new("TextLabel")
    notice.Size = UDim2.fromOffset(300, 42)
    notice.Position = UDim2.new(1, -315, 0, 18)
    notice.BackgroundColor3 = panel
    notice.TextColor3 = white
    notice.Text = "[DEMO] " .. text
    notice.TextSize = 13
    notice.Font = Enum.Font.GothamBold
    notice.Parent = gui
    Instance.new("UICorner", notice).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke", notice)
    s.Color = purple
    task.delay(2.8, function()
        if notice then notice:Destroy(); notice = nil end
    end)
end

local home = makePage("Home")
label(home, "WELCOME, " .. player.Name, 5, 15)
label(home, "LOCAL VISUAL DEMO ONLY", 38)
local robux = 999999
local robuxLabel = label(home, "FAKE ROBUX DISPLAY: R$ " .. robux, 75, 14)
robuxLabel.TextColor3 = purple
button(home, "+10,000 FAKE ROBUX", 115, function()
    robux += 10000
    robuxLabel.Text = "FAKE ROBUX DISPLAY: R$ " .. robux
    notify("Display balance updated")
end)
button(home, "RESET DISPLAY", 157, function()
    robux = 999999
    robuxLabel.Text = "FAKE ROBUX DISPLAY: R$ " .. robux
    notify("Display reset")
end)
label(home, "No account balance is changed.", 210, 11)

local gift = makePage("Gift")
label(gift, "FAKE GIFT NOTIFICATIONS", 5, 14)
button(gift, "PREVIEW DRAGON GIFT", 45, function() notify("Gift received: Dragon (fake)") end)
button(gift, "PREVIEW KITSUNE GIFT", 87, function() notify("Gift received: Kitsune (fake)") end)
button(gift, "PREVIEW PERM GIFT", 129, function() notify("Permanent fruit gift (fake)") end)

local perm = makePage("Perm")
label(perm, "PERM FRUIT SHOWCASE", 5, 14)
local fruits = {"Dragon", "Kitsune", "Yeti", "Leopard", "Dough", "Magma",
    "Buddha", "Portal", "T-Rex", "Mammoth", "Venom", "Spirit"}
for i, fruit in ipairs(fruits) do
    local col = (i - 1) % 2
    local row = math.floor((i - 1) / 2)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.48, 0, 0, 31)
    b.Position = UDim2.new(col * 0.52, 0, 0, 38 + row * 36)
    b.BackgroundColor3 = Color3.fromRGB(67, 43, 88)
    b.TextColor3 = white
    b.Text = fruit .. "  [PREVIEW]"
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.BorderSizePixel = 0
    b.Parent = perm
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() notify(fruit .. " selected in preview") end)
end

local inventory = makePage("Inventory")
label(inventory, "INVENTORY / GAMEPASS PREVIEW", 5, 14)
button(inventory, "SHOW FAKE INVENTORY", 45, function()
    notify("Inventory preview opened")
end)
button(inventory, "PREVIEW GAMEPASS STATUS", 87, function()
    notify("Gamepass ownership preview only")
end)

local currentPage
local function showPage(name)
    if currentPage then currentPage.Visible = false end
    currentPage = pages[name]
    currentPage.Visible = true
end

local function nav(text, y, pageName)
    button(sidebar, text, y, function() showPage(pageName) end)
end
nav("HOME", 8, "Home")
nav("FAKE GIFT", 50, "Gift")
nav("FULL PERM", 92, "Perm")
nav("INVENTORY", 134, "Inventory")
label(sidebar, "SHOWCASE ONLY", 190, 10)

-- Drag window with mouse or touch
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(48, 48)
mini.Position = UDim2.new(0, 16, 0.5, -24)
mini.BackgroundColor3 = Color3.fromRGB(45, 29, 62)
mini.Text = "FH"
mini.TextColor3 = white
mini.TextSize = 16
mini.Font = Enum.Font.GothamBold
mini.Visible = false
mini.Parent = gui
Instance.new("UICorner", mini).CornerRadius = UDim.new(1, 0)
local ms = Instance.new("UIStroke", mini)
ms.Color = purple
ms.Thickness = 2

close.MouseButton1Click:Connect(function()
    main.Visible = false
    mini.Visible = true
end)
mini.MouseButton1Click:Connect(function()
    main.Visible = true
    mini.Visible = false
end)

showPage("Home")
notify("Fake Hub visual demo loaded")
