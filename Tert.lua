-- === SYSTEM BREACH === 
-- Держи палец на экране 10 секунд чтобы выйти

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- Затухание звуков
for _, sound in ipairs(workspace:GetDescendants()) do
    if sound:IsA("Sound") and sound.IsPlaying then
        TweenService:Create(sound, TweenInfo.new(1, Enum.EasingStyle.Linear), {Volume = 0}):Play()
    end
end
for _, sound in ipairs(SoundService:GetDescendants()) do
    if sound:IsA("Sound") and sound.IsPlaying then
        TweenService:Create(sound, TweenInfo.new(1, Enum.EasingStyle.Linear), {Volume = 0}):Play()
    end
end

wait(1.4)

local screamerGui = Instance.new("ScreenGui")
screamerGui.Name = "SystemBreach"
screamerGui.ResetOnSpawn = false
screamerGui.IgnoreGuiInset = true
screamerGui.DisplayOrder = 999999999
screamerGui.Parent = CoreGui

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.new(0, 0, 0)
bg.BorderSizePixel = 0
bg.Parent = screamerGui

local image = Instance.new("ImageLabel")
image.Size = UDim2.new(1, 0, 1, 0)
image.BackgroundTransparency = 1
image.Image = "https://i.imgur.com/8fZ2K9p.jpeg"  -- SCP-096 (страшный)
image.Parent = bg

local text = Instance.new("TextLabel")
text.Size = UDim2.new(1, 0, 0.25, 0)
text.Position = UDim2.new(0, 0, 0.75, 0)
text.BackgroundTransparency = 1
text.Text = "YOU BEEN HACKED BY TESTERFEOROP"
text.TextColor3 = Color3.new(1, 0, 0)
text.TextScaled = true
text.Font = Enum.Font.Arcade
text.TextStrokeTransparency = 0
text.TextStrokeColor3 = Color3.new(0, 0, 0)
text.Parent = bg

-- Жёсткий звук
local screamSound = Instance.new("Sound")
screamSound.SoundId = "rbxassetid://343430735"
screamSound.Volume = 10
screamSound.PlaybackSpeed = 1.05
screamSound.Looped = true
screamSound.Parent = screamerGui
screamSound:Play()

-- Мигалка
local flash = Instance.new("Frame")
flash.Size = UDim2.new(1, 0, 1, 0)
flash.BackgroundColor3 = Color3.new(1, 0, 0)
flash.BackgroundTransparency = 1
flash.Parent = screamerGui

spawn(function()
    while screamerGui.Parent do
        TweenService:Create(flash, TweenInfo.new(0.07, Enum.EasingStyle.Linear), {BackgroundTransparency = 0.4}):Play()
        wait(0.08)
        TweenService:Create(flash, TweenInfo.new(0.07, Enum.EasingStyle.Linear), {BackgroundTransparency = 1}):Play()
        wait(0.12 + math.random()*0.1)
    end
end)

-- Жёсткая блокировка
RunService.RenderStepped:Connect(function()
    if screamerGui.Parent then
        screamerGui.Parent = CoreGui
    end
end)

-- Удержание 10 секунд для выхода
local holdStart = 0
local isHolding = false

UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        isHolding = true
        holdStart = tick()
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        isHolding = false
    end
end)

spawn(function()
    while true do
        wait(0.3)
        if isHolding and (tick() - holdStart) >= 10 then
            screamSound:Stop()
            screamerGui:Destroy()
            break
        end
    end
end)
