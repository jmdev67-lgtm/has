-- LocalScript inside StarterPlayerScripts

local Players = game:GetService("Players")

-- Function to add highlight to a character
local function addHighlight(character)
    if not character then return end
    
    -- Make sure we don't add duplicate highlights
    if character:FindFirstChild("Highlight") then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 255, 0) -- yellow glow
    highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
    highlight.FillTransparency = 0.3
    highlight.OutlineTransparency = 0
    highlight.Parent = character
end

-- Apply highlight to all current players
for _, player in pairs(Players:GetPlayers()) do
    if player.Character then
        addHighlight(player.Character)
    end
    -- Add again when their character spawns
    player.CharacterAdded:Connect(function(char)
        addHighlight(char)
    end)
end

-- Handle new players joining
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        addHighlight(char)
    end)
end)
