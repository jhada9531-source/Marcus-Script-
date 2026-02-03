--[[
    سكربت جهاد الأسطوري v2 
    المطور: جهاد / ماركوس
    TikTok: xg.v0
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Jihad_Legendary_v2"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.Position = UDim2.new(0.5, -180, -0.3, 0)
MainFrame.Size = UDim2.new(0, 360, 0, 165)
MainFrame.BorderSizePixel = 0
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Color = Color3.fromRGB(220, 0, 0)
Stroke.Thickness = 1.8

local DragonBg = Instance.new("ImageLabel", MainFrame)
DragonBg.Size = UDim2.new(1, 0, 1, 0)
DragonBg.Image = "rbxassetid://15622151610" 
DragonBg.ImageTransparency = 0.4
DragonBg.BackgroundTransparency = 1
DragonBg.ZIndex = 1
Instance.new("UICorner", DragonBg).CornerRadius = UDim.new(0, 15)

local function createLabel(text, pos, color, size, isBold)
    local lbl = Instance.new("TextLabel", MainFrame)
    lbl.Size = UDim2.new(1, -40, 0, 25)
    lbl.Position = pos
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = size
    lbl.Font = isBold and Enum.Font.GothamBold or Enum.Font.Arial
    lbl.BackgroundTransparency = 1
    lbl.ZIndex = 5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return lbl
end

createLabel("v2 الأسطورية", UDim2.new(0, 20, 0, 12), Color3.fromRGB(255, 255, 0), 17, true)
createLabel("المطور: جهاد / ماركوس", UDim2.new(0, 20, 0, 38), Color3.fromRGB(255, 255, 255), 15, true)

local copyBtn = Instance.new("TextButton", MainFrame)
copyBtn.Size = UDim2.new(1, -40, 0, 30)
copyBtn.Position = UDim2.new(0, 20, 0, 68)
copyBtn.Text = "TikTok: xg.v0 (Click to Copy)"
copyBtn.TextColor3 = Color3.fromRGB(0, 255, 255)
copyBtn.TextSize = 14
copyBtn.Font = Enum.Font.ArialBold
copyBtn.BackgroundTransparency = 1
copyBtn.TextXAlignment = Enum.TextXAlignment.Left
copyBtn.ZIndex = 5

createLabel("الكاشف الذكي (Smart detector pvp)", UDim2.new(0, 20, 0, 102), Color3.fromRGB(255, 255, 255), 13, false)
createLabel("شكراً لاستخدامك السكربت ❤️", UDim2.new(0, 20, 0, 132), Color3.fromRGB(255, 255, 255), 14, true)

local function StartSmartESP()
    local function applyESP(p)
        if p == LocalPlayer then return end
        local function updateHighlight(char)
            task.wait(0.5)
            local highlight = char:FindFirstChild("JihadHighlight") or Instance.new("Highlight", char)
            highlight.Name = "JihadHighlight"
            local function setColor()
                if p.Team == LocalPlayer.Team and p.Team ~= nil then
                    highlight.FillColor = Color3.fromRGB(0, 120, 255)
                elseif p:FindFirstChild("Data") and p.Data:FindFirstChild("CombatAllowed") and p.Data.CombatAllowed.Value == false then
                    highlight.FillColor = Color3.fromRGB(0, 255, 0)
                else
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                end
                highlight.FillTransparency = 0.5
            end
            setColor()
            if p:FindFirstChild("Data") and p.Data:FindFirstChild("CombatAllowed") then
                p.Data.CombatAllowed.Changed:Connect(setColor)
            end
        end
        if p.Character then updateHighlight(p.Character) end
        p.CharacterAdded:Connect(updateHighlight)
    end
    for _, v in pairs(Players:GetPlayers()) do applyESP(v) end
    Players.PlayerAdded:Connect(applyESP)
end

copyBtn.MouseButton1Click:Connect(function() 
    setclipboard("xg.v0") 
    copyBtn.Text = "تم النسخ!" 
    task.wait(1) 
    copyBtn.Text = "TikTok: xg.v0 (Click to Copy)" 
end)

MainFrame:TweenPosition(UDim2.new(0.5, -180, 0.05, 0), "Out", "Quart", 0.6, true)
task.wait(4)
MainFrame:TweenPosition(UDim2.new(0.5, -180, -0.3, 0), "In", "Quart", 0.6, true)
task.wait(0.7)
ScreenGui:Destroy()
StartSmartESP()
