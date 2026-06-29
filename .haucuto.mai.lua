-- KHỞI TẠO SCREEN_GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "ChoHauSidaMenu_" .. tostring(math.random(100000, 999999))
ScreenGui.ResetOnSpawn = false

-- DỊCH VỤ CẦN THIẾT
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- BIẾN CẤU HÌNH TỐC ĐỘ (TỐI ĐA 40)
local CustomSpeed = 16
local MaxSpeedLimit = 40

-- HÀM KÉO THẢ GIAO DIỆN (MƯỢT MÀ MOBILE & PC)
local function MakeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- 1. NÚT ICON BẬT/TẶT MENU CHÍNH
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "MenuIcon"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleButton.Position = UDim2.new(0, 15, 0.4, 0)
ToggleButton.Size = UDim2.new(0, 45, 0, 45)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Text = "⚡"
ToggleButton.TextColor3 = Color3.fromRGB(255, 69, 0)
ToggleButton.TextSize = 24
MakeDraggable(ToggleButton)

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 12)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Parent = ToggleButton
ToggleStroke.Thickness = 2
ToggleStroke.Color = Color3.fromRGB(255, 69, 0)

-- 2. BẢNG MENU CHÍNH ("chó hậu sida")
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainPanel"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -60)
MainFrame.Size = UDim2.new(0, 250, 0, 130)
MainFrame.Active = true
MainFrame.Visible = true
MakeDraggable(MainFrame)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Parent = MainFrame
MainStroke.Thickness = 2
MainStroke.Color = Color3.fromRGB(50, 50, 50)

-- TIÊU ĐỀ MENU
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = MainFrame
TitleLabel.Size = UDim2.new(1, 0, 0, 35)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "chó hậu sida 🐕🦠"
TitleLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 16

-- NÚT X (ẨN BẢNG)
local CloseButton = Instance.new("TextButton")
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
CloseButton.Position = UDim2.new(0.88, 0, 0.08, 0)
CloseButton.Size = UDim2.new(0, 18, 0, 18)
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 16
Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(1, 0)

-- CONTAINER CHỨC NĂNG TỐC ĐỘ
local Container = Instance.new("Frame")
Container.Parent = MainFrame
Container.Position = UDim2.new(0, 10, 0, 40)
Container.Size = UDim2.new(1, -20, 1, -50)
Container.BackgroundTransparency = 1

----------------------------------------------------
-- CHỨC NĂNG THANH TRƯỢT TỐC ĐỘ (SLIDER 1-40)
----------------------------------------------------
local SliderLabel = Instance.new("TextLabel")
SliderLabel.Parent = Container
SliderLabel.Size = UDim2.new(1, 0, 0, 20)
SliderLabel.Position = UDim2.new(0, 0, 0, 5)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Text = "Tốc độ chạy: 16"
SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SliderLabel.Font = Enum.Font.SourceSansBold
SliderLabel.TextSize = 14
SliderLabel.TextXAlignment = Enum.TextXAlignment.Left

local SliderButton = Instance.new("TextButton")
SliderButton.Parent = Container
SliderButton.Size = UDim2.new(1, 0, 0, 14)
SliderButton.Position = UDim2.new(0, 0, 0, 32)
SliderButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SliderButton.Text = ""
Instance.new("UICorner", SliderButton).CornerRadius = UDim.new(0, 7)

local SliderFill = Instance.new("Frame")
SliderFill.Parent = SliderButton
SliderFill.Size = UDim2.new((16 - 1) / (MaxSpeedLimit - 1), 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 69, 0)
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(0, 7)

local Sliding = false

local function UpdateSlider(input)
    local mousePos = input.Position.X
    local sliderPos = SliderButton.AbsolutePosition.X
    local sliderWidth = SliderButton.AbsoluteSize.X
    local percentage = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
    
    SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
    
    CustomSpeed = math.floor(1 + (percentage * (MaxSpeedLimit - 1)))
    SliderLabel.Text = "Tốc độ chạy: " .. tostring(CustomSpeed)
end

SliderButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        Sliding = true
        UpdateSlider(input)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        UpdateSlider(input)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        Sliding = false
    end
end)

-- KHÓA TỐC ĐỘ NHÂN VẬT (RenderStepped lặp liên tục cực mượt)
RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = CustomSpeed
    end
end)

----------------------------------------------------
-- LOGIC ĐÓNG / MỞ BẬT TẮT MENU
----------------------------------------------------
local function ToggleMenu()
    MainFrame.Visible = not MainFrame.Visible
end

ToggleButton.MouseButton1Click:Connect(ToggleMenu)
CloseButton.MouseButton1Click:Connect(ToggleMenu)

UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and (input.KeyCode == Enum.KeyCode.RightControl or input.KeyCode == Enum.KeyCode.Insert) then
        ToggleMenu()
    end
end)
