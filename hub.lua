--// KIKI HUB TEMPLATE
--// Roblox Lua Hub Template
--// Simple UI + Tabs + Buttons

local Library = {}
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

-- DESTROY OLD
pcall(function()
    game.CoreGui.KikiHub:Destroy()
end)

-- SCREEN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KikiHub"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- MAIN FRAME
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Position = UDim2.new(0.3,0,0.2,0)
Main.Size = UDim2.new(0,600,0,350)
Main.Active = true
Main.Draggable = true

local UICorner = Instance.new("UICorner", Main)
UICorner.CornerRadius = UDim.new(0,12)

-- TOPBAR
local TopBar = Instance.new("Frame")
TopBar.Parent = Main
TopBar.BackgroundColor3 = Color3.fromRGB(30,30,30)
TopBar.Size = UDim2.new(1,0,0,40)

local TopCorner = Instance.new("UICorner", TopBar)
TopCorner.CornerRadius = UDim.new(0,12)

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1,0,1,0)
Title.Font = Enum.Font.GothamBold
Title.Text = "KIKI HUB"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 20

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Parent = Main
Sidebar.BackgroundColor3 = Color3.fromRGB(25,25,25)
Sidebar.Position = UDim2.new(0,0,0,40)
Sidebar.Size = UDim2.new(0,150,1,-40)

local SideCorner = Instance.new("UICorner", Sidebar)

local Layout = Instance.new("UIListLayout", Sidebar)
Layout.Padding = UDim.new(0,5)

-- CONTENT
local Content = Instance.new("Frame")
Content.Parent = Main
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0,160,0,50)
Content.Size = UDim2.new(1,-170,1,-60)

-- FUNCTION CREATE TAB
function Library:CreateTab(Name)
    
    local TabButton = Instance.new("TextButton")
    TabButton.Parent = Sidebar
    TabButton.Size = UDim2.new(1,-10,0,40)
    TabButton.Position = UDim2.new(0,5,0,0)
    TabButton.BackgroundColor3 = Color3.fromRGB(35,35,35)
    TabButton.Text = Name
    TabButton.Font = Enum.Font.GothamBold
    TabButton.TextSize = 16
    TabButton.TextColor3 = Color3.fromRGB(255,255,255)

    local BtnCorner = Instance.new("UICorner", TabButton)

    local TabFrame = Instance.new("ScrollingFrame")
    TabFrame.Parent = Content
    TabFrame.Size = UDim2.new(1,0,1,0)
    TabFrame.CanvasSize = UDim2.new(0,0,5,0)
    TabFrame.ScrollBarThickness = 4
    TabFrame.Visible = false
    TabFrame.BackgroundTransparency = 1

    local TabLayout = Instance.new("UIListLayout", TabFrame)
    TabLayout.Padding = UDim.new(0,8)

    TabButton.MouseButton1Click:Connect(function()
        for _,v in pairs(Content:GetChildren()) do
            if v:IsA("ScrollingFrame") then
                v.Visible = false
            end
        end
        
        TabFrame.Visible = true
    end)

    local TabFunctions = {}

    function TabFunctions:AddButton(Text, Callback)
        local Button = Instance.new("TextButton")
        Button.Parent = TabFrame
        Button.Size = UDim2.new(1,-10,0,45)
        Button.BackgroundColor3 = Color3.fromRGB(40,40,40)
        Button.Text = Text
        Button.Font = Enum.Font.Gotham
        Button.TextSize = 15
        Button.TextColor3 = Color3.fromRGB(255,255,255)

        local Corner = Instance.new("UICorner", Button)

        Button.MouseButton1Click:Connect(function()
            pcall(Callback)
        end)
    end

    return TabFunctions
end

-- HOME TAB
local Home = Library:CreateTab("Home")

Home:AddButton("Print Hello", function()
    print("Hello From Kiki Hub")
end)

Home:AddButton("Notification", function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "KIKI HUB",
        Text = "Template Loaded!",
        Duration = 5
    })
end)

-- PLAYER TAB
local PlayerTab = Library:CreateTab("Player")

PlayerTab:AddButton("WalkSpeed 50", function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
end)

PlayerTab:AddButton("JumpPower 100", function()
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100
end)

-- AUTO OPEN FIRST TAB
Content:GetChildren()[1].Visible = true

print("KIKI HUB LOADED")