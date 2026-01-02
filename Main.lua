-- VNZZ GMN HUB v3.5 OFFICIAL - BALNEÁRIO GAIVOTA EDITION
if game.CoreGui:FindFirstChild("VNZZ_GMN_V3") then game.CoreGui.VNZZ_GMN_V3:Destroy() end
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "VNZZ_GMN_V3"
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Size = UDim2.new(0, 260, 0, 340)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Active = true
MainFrame.Draggable = true 
Instance.new("UICorner", MainFrame)

local function CreateTab(name, pos)
    local t = Instance.new("TextButton", MainFrame)
    t.Size = UDim2.new(0, 80, 0, 30)
    t.Position = UDim2.new(pos, 0, 0.05, 0)
    t.Text = name
    t.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    t.TextColor3 = Color3.fromRGB(255, 255, 255)
    t.Font = Enum.Font.GothamBold
    local p = Instance.new("ScrollingFrame", MainFrame)
    p.Size = UDim2.new(1, 0, 0.8, 0)
    p.Position = UDim2.new(0, 0, 0.2, 0)
    p.Visible = false
    p.BackgroundTransparency = 1
    p.CanvasSize = UDim2.new(0, 0, 2.5, 0)
    p.ScrollBarThickness = 3
    Instance.new("UIListLayout", p).HorizontalAlignment = Enum.HorizontalAlignment.Center
    t.MouseButton1Click:Connect(function()
        for _, v in pairs(MainFrame:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible = false end end
        p.Visible = true
    end)
    return p
end

local function AddBtn(text, parent, color)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.9, 0, 0, 40)
    b.Text = text
    b.BackgroundColor3 = color or Color3.fromRGB(40, 40, 40)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
end

local pvp = CreateTab("PVP", 0.05)
local farm = CreateTab("FARM", 0.38)
local lag = CreateTab("LAG", 0.71)

-- ABA PVP
AddBtn("AIMBOT", pvp, Color3.fromRGB(150, 0, 0))
AddBtn("ATAQUES LOW POLY", pvp)
AddBtn("HITBOX PLAYER", pvp)

-- ABA FARM
AddBtn("MAESTRIA ESPADA (CDK)", farm, Color3.fromRGB(0, 100, 0))
AddBtn("MAESTRIA FRUTA (PORTAL)", farm, Color3.fromRGB(100, 0, 150))
AddBtn("MAESTRIA ESTILO (GODHUMAN)", farm, Color3.fromRGB(200, 100, 0))

-- ABA LAG
AddBtn("ANTI-LAG NOKIA", lag)
AddBtn("CARTOON AMARELO", lag, Color3.fromRGB(200, 200, 0))
AddBtn("LIMPAR RAM", lag)

pvp.Visible = true
