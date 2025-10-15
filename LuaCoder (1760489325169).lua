local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local shopGui = Instance.new("ScreenGui")
shopGui.Name = "ShopGui"
shopGui.Parent = playerGui
shopGui.Enabled = false

local shopFrame = Instance.new("Frame")
shopFrame.Name = "ShopFrame"
shopFrame.Size = UDim2.new(0.5, 0, 0.7, 0)
shopFrame.Position = UDim2.new(0.25, 0, 0.15, 0)
shopFrame.BackgroundColor3 = Color3.new(0.9, 0.9, 0.9)
shopFrame.Parent = shopGui

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0.1, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.new(1, 1, 1)
titleLabel.Text = "Shop"
titleLabel.TextColor3 = Color3.new(0, 0, 0)
titleLabel.TextScaled = true
titleLabel.Parent = shopFrame

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0.1, 0, 0.1, 0)
closeButton.Position = UDim2.new(0.9, 0, 0, 0)
closeButton.BackgroundColor3 = Color3.new(1, 0, 0)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.TextScaled = true
closeButton.Parent = shopFrame

local itemFrame = Instance.new("Frame")
itemFrame.Name = "ItemFrame"
itemFrame.Size = UDim2.new(0.9, 0, 0.8, 0)
itemFrame.Position = UDim2.new(0.05, 0, 0.15, 0)
itemFrame.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
itemFrame.Parent = shopFrame

local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Name = "ScrollingFrame"
scrollingFrame.Size = UDim2.new(0.95, 0, 0.95, 0)
scrollingFrame.Position = UDim2.new(0.025, 0, 0.025, 0)
scrollingFrame.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollingFrame.Parent = itemFrame

local items = {
    {Name = "Sword", Price = 100, ImageId = "rbxassetid://568988054"},
    {Name = "Shield", Price = 150, ImageId = "rbxassetid://142734675"},
    {Name = "Potion", Price = 50, ImageId = "rbxassetid://182297682"}
}

local itemButtonHeight = 0.2
local currentYPosition = 0

local function createItemButton(item)
    local button = Instance.new("TextButton")
    button.Name = item.Name .. "Button"
    button.Size = UDim2.new(1, 0, itemButtonHeight, 0)
    button.Position = UDim2.new(0, 0, currentYPosition, 0)
    button.BackgroundColor3 = Color3.new(0.9, 0.9, 0.9)
    button.Text = item.Name .. " - " .. item.Price .. " Coins"
    button.TextColor3 = Color3.new(0, 0, 0)
    button.TextScaled = true
    button.Parent = scrollingFrame

    currentYPosition = currentYPosition + itemButtonHeight

    button.MouseButton1Click:Connect(function()
        local currency = player:WaitForChild("leaderstats"):WaitForChild("Coins")
        if currency.Value >= item.Price then
            currency.Value = currency.Value - item.Price
            print("Purchased " .. item.Name)
            local itemEvent = ReplicatedStorage:WaitForChild("PurchaseItemEvent")
            itemEvent:FireServer(item.Name)
        else
            print("Not enough coins!")
        end
    end)
end

for i, item in ipairs(items) do
    createItemButton(item)
end

scrollingFrame.CanvasSize = UDim2.new(0, 0, currentYPosition, 0)

local function toggleShop()
    shopGui.Enabled = not shopGui.Enabled
end

UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    if not gameProcessedEvent then
        if input.KeyCode == Enum.KeyCode.E then
            toggleShop()
        end
    end
end)

closeButton.MouseButton1Click:Connect(toggleShop)