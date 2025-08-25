local lp = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", lp:WaitForChild("PlayerGui"))
gui.Name = "FlingGui"
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 220, 0, 110)
frame.Position = UDim2.new(0.5, -110, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,50)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true

local userBox = Instance.new("TextBox", frame)
userBox.Size = UDim2.new(0.8, 0, 0, 30)
userBox.Position = UDim2.new(0.1, 0, 0.1, 0)
userBox.PlaceholderText = "Type username..."

local flingBtn = Instance.new("TextButton", frame)
flingBtn.Size = UDim2.new(0.8, 0, 0, 30)
flingBtn.Position = UDim2.new(0.1, 0, 0.5, 0)
flingBtn.Text = "FLING"

local note = Instance.new("TextLabel", frame)
note.Size = UDim2.new(1, 0, 0, 20)
note.Position = UDim2.new(0, 0, 0.8, 0)
note.Text = "Brookhaven Fling by User"
note.BackgroundTransparency = 1
note.TextColor3 = Color3.fromRGB(180,180,255)
note.TextScaled = true

function fling(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0,1000,0)
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Parent = hrp
        game:GetService("Debris"):AddItem(bv, 0.3)
    end
end

flingBtn.MouseButton1Click:Connect(function()
    local username = userBox.Text
    local target = game.Players:FindFirstChild(username)
    if target and target.Character then
        fling(target.Character)
    else
        userBox.Text = ""
        userBox.PlaceholderText = "Player not found!"
    end
end)
