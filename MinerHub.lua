--// MinerHub GUI (Dynamic Auto Rebirth + Layout Loader)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local stats = player:WaitForChild("leaderstats")

--// Detect Remotes
local remotes = {}
for _, v in pairs(ReplicatedStorage:GetDescendants()) do
    if v:IsA("RemoteEvent") then
        local n = v.Name:lower()
        if n:find("rebirth") then remotes.Rebirth = v end
        if n:find("layout") or n:find("load") then remotes.Layout = v end
    end
end

--// Detect Rebirth Cost Value
local rebirthCostValue
for _, v in pairs(ReplicatedStorage:GetDescendants()) do
    if v:IsA("NumberValue") or v:IsA("IntValue") then
        local n = v.Name:lower()
        if (n:find("rebirth") and n:find("cost")) or (n:find("price") and n:find("rebirth")) then
            rebirthCostValue = v
        end
    end
end

local function getRebirthCost()
    if rebirthCostValue and rebirthCostValue.Value then
        return rebirthCostValue.Value
    elseif stats:FindFirstChild("NextRebirth") then
        return stats.NextRebirth.Value
    elseif stats:FindFirstChild("RebirthRequirement") then
        return stats.RebirthRequirement.Value
    end
    return 1000 -- fallback
end

--// GUI Setup
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn = "MinerHub", false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size, main.Position = UDim2.new(0, 450, 0, 300), UDim2.new(0.25, 0, 0.25, 0)
main.BackgroundColor3, main.Active, main.Draggable = Color3.fromRGB(25, 25, 25), true, true

-- Tab Panel
local tabPanel = Instance.new("Frame", main)
tabPanel.Size, tabPanel.BackgroundColor3 = UDim2.new(0, 120, 1, 0), Color3.fromRGB(20, 20, 20)

local pages = Instance.new("Folder", main) 
pages.Name = "Pages"

-- Tab System
local function createTab(name)
    local btn = Instance.new("TextButton", tabPanel)
    btn.Size, btn.Text, btn.BackgroundColor3, btn.TextColor3, btn.Font, btn.TextSize =
        UDim2.new(1, 0, 0, 40), name, Color
