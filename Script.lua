local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MenuVip"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local OpenCloseBtn = Instance.new("TextButton")
OpenCloseBtn.Name = "OpenCloseButton"
OpenCloseBtn.Size = UDim2.new(0, 50, 0, 50)
OpenCloseBtn.Position = UDim2.new(0, 20, 0, 20)
OpenCloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
OpenCloseBtn.Text = "VIP"
OpenCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenCloseBtn.Font = Enum.Font.SourceSansBold
OpenCloseBtn.TextSize = 18
OpenCloseBtn.Parent = ScreenGui

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(1, 0)
BtnCorner.Parent = OpenCloseBtn

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 260, 0, 180)
MainFrame.Position = UDim2.new(0.5, -130, 0.4, -90)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Text = "★ MENU VIP ★"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20
Title.BackgroundTransparency = 1
Title.Parent = MainFrame

local JumpToggle = Instance.new("TextButton")
JumpToggle.Size = UDim2.new(0, 210, 0, 40)
JumpToggle.Position = UDim2.new(0, 25, 0, 50)
JumpToggle.Text = "Nhảy Cao: TẮT"
JumpToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
JumpToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpToggle.Font = Enum.Font.SourceSansBold
JumpToggle.TextSize = 16
JumpToggle.Parent = MainFrame

local JumpToggleCorner = Instance.new("UICorner")
JumpToggleCorner.CornerRadius = UDim.new(0, 8)
JumpToggleCorner.Parent = JumpToggle

local HeightBox = Instance.new("TextBox")
HeightBox.Size = UDim2.new(0, 210, 0, 40)
HeightBox.Position = UDim2.new(0, 25, 0, 105)
HeightBox.PlaceholderText = "Nhập độ cao nhảy (Mặc định: 100)"
HeightBox.Text = "100"
HeightBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
HeightBox.TextColor3 = Color3.fromRGB(255, 255, 255)
HeightBox.Font = Enum.Font.SourceSans
HeightBox.TextSize = 16
HeightBox.Parent = MainFrame

local HeightBoxCorner = Instance.new("UICorner")
HeightBoxCorner.CornerRadius = UDim.new(0, 8)
HeightBoxCorner.Parent = HeightBox

local JumpEnabled = false
local TargetHeight = 100

local function applyJumpSettings(humanoid)
    if not humanoid then return end
    humanoid.UseJumpPower = false 
    if JumpEnabled then
        humanoid.JumpHeight = TargetHeight
    else
        humanoid.JumpHeight = 7.2
    end
end

OpenCloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

JumpToggle.MouseButton1Click:Connect(function()
    JumpEnabled = not JumpEnabled
    TargetHeight = tonumber(HeightBox.Text) or 100
    if JumpEnabled then
        JumpToggle.Text = "Nhảy Cao: BẬT"
        JumpToggle.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    else
        JumpToggle.Text = "Nhảy Cao: TẮT"
        JumpToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    end
    local character = Player.Character
    if character then
        applyJumpSettings(character:FindFirstChildOfClass("Humanoid"))
    end
end)

HeightBox.FocusLost:Connect(function()
    local numericValue = tonumber(HeightBox.Text)
    if numericValue then
        TargetHeight = numericValue
        local character = Player.Character
        if character and JumpEnabled then
            applyJumpSettings(character:FindFirstChildOfClass("Humanoid"))
        end
    end
end)

Player.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid")
    task.wait(0.2)
    applyJumpSettings(humanoid)
end)
