local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- GUI Setup
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedToggleUI"
-- Change this to game:GetService("CoreGui") if your environment supports it
screenGui.Parent = player:WaitForChild("PlayerGui") 

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 150, 0, 50)
button.Position = UDim2.new(0.5, -75, 0.1, 0)
button.Text = "Speed: OFF"
button.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
button.TextColor3 = Color3.new(1, 1, 1)
button.Parent = screenGui

local isFast = false

button.MouseButton1Click:Connect(function()
    isFast = not isFast

    if isFast then
        button.Text = "Speed: ON"
        button.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
        humanoid.WalkSpeed = 50
    else
        button.Text = "Speed: OFF"
        button.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        humanoid.WalkSpeed = 16
    end
end)

-- Ensure speed persists if the character respawns
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = newCharacter:WaitForChild("Humanoid")
    if isFast then
        humanoid.WalkSpeed = 50
    end
end)
