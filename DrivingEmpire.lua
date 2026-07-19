local Library = {}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DrivingEmpireUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 450, 0, 300)
Main.Position = UDim2.new(0.5, -225, 0.5, -150)
Main.Parent = ScreenGui

local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(0, 120, 1, 0)
Tabs.Parent = Main

local Content = Instance.new("Frame")
Content.Position = UDim2.new(0, 120, 0, 0)
Content.Size = UDim2.new(1, -120, 1, 0)
Content.Parent = Main

function Library:CreateTab(name)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 35)
    Button.Text = name
    Button.Parent = Tabs

    local Page = Instance.new("Frame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.Visible = false
    Page.Parent = Content

    Button.MouseButton1Click:Connect(function()
        for _,v in ipairs(Content:GetChildren()) do
            if v:IsA("Frame") then
                v.Visible = false
            end
        end
        Page.Visible = true
    end)

    return Page
end

local Farming = Library:CreateTab("Farming")
local Vehicle = Library:CreateTab("Vehicle")
local Teleports = Library:CreateTab("Teleports")
local Misc = Library:CreateTab("Misc")
local Settings = Library:CreateTab("Settings")

Farming.Visible = true
