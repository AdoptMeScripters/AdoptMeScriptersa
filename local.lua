--!strict
-- made by Zynic 

--!strict
-- made by Zynic
--------------------------------VARIABLES SECTION OF THE CODE-----------------------------------
------------------------------------------------------------------------------------------------
local Octree
local library
local Iris

if httpget then
    Octree = loadstring(httpget("https://raw.githubusercontent.com/Sleitnick/rbxts-octo-tree/main/src/init.lua", true))()
    library = loadstring(httpget("https://raw.githubusercontent.com/Zyn-ic/MM2-AutoFarm/refs/heads/main/UI-Library/XSX.lua", true))()
    Iris = loadstring(httpget("https://raw.githubusercontent.com/x0581/Iris-Exploit-Bundle/2.0.4/bundle.lua"))().Init(game.CoreGui)
else
    game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Using Old Method", Text = "using discontinued 'game:HttpGet'", Duration = 4 })
    Octree = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sleitnick/rbxts-octo-tree/main/src/init.lua", true))()
    library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Zyn-ic/MM2-AutoFarm/refs/heads/main/UI-Library/XSX.lua", true))()
    Iris = loadstring(game:HttpGet("https://raw.githubusercontent.com/x0581/Iris-Exploit-Bundle/2.0.4/bundle.lua"))().Init(game.CoreGui)
end


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local AntiAFKGui = Instance.new("ScreenGui")
AntiAFKGui.Name = "RxploiterAntiAFK"
AntiAFKGui.Parent = game.CoreGui
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 220, 0, 35)
StatusLabel.Position = UDim2.new(0, 10, 0, 10)
StatusLabel.BackgroundColor3 = Color3.fromRGB(0, 85, 0)
StatusLabel.TextColor3 = Color3.new(1,1,1)
StatusLabel.Text = "🛡️ ANTI-AFK: ACTIVE"
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.Parent = AntiAFKGui
local UICorner = Instance.new("UICorner")
UICorner.Parent = StatusLabel

-- METHOD 1: VirtualUser (MOST EFFECTIVE)
spawn(function()
    while task.wait(58) do
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
            print("🛡️ ANTI-AFK: VirtualUser")
        end)
    end
end)

-- METHOD 2: Micro-Movements (Natural)
spawn(function()
    RunService.Heartbeat:Connect(function()
        pcall(function()
            local Character = LocalPlayer.Character
            if Character and Character:FindFirstChild("Humanoid") and Character.Humanoid.Health > 0 then
                local Humanoid = Character.Humanoid
                local randomX = math.random(-1,1) * 0.05
                local randomZ = math.random(-1,1) * 0.05
                Humanoid:Move(Vector3.new(randomX, 0, randomZ), false)
            end
        end)
    end)
end)

-- METHOD 3: Camera Movement
spawn(function()
    while task.wait(25) do
        pcall(function()
            local currentCFrame = Camera.CFrame
            Camera.CFrame = currentCFrame * CFrame.Angles(0, math.rad(0.5), 0)
            task.wait(0.1)
            Camera.CFrame = currentCFrame
            print("🛡️ ANTI-AFK: Camera")
        end)
    end
end)

-- METHOD 4: Random Jumps
spawn(function()
    while task.wait(math.random(40,80)) do
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.Jump = true
                print("🛡️ ANTI-AFK: Jump")
            end
        end)
    end
end)

-- CHARACTER RESPAWN HANDLER
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(2)
    print("🔄 Respawned - Anti-AFK Re-enabled")
end)

-- STATUS UPDATER
spawn(function()
    while task.wait(3) do
        StatusLabel.Text = "🛡️ ANTI-AFK: ACTIVE ("..math.floor(tick()).."s)"
        StatusLabel.BackgroundColor3 = Color3.fromHSV((tick() % 5) / 5, 0.8, 0.8)
    end
end)
