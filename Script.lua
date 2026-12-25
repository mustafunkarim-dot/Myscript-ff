local player = game:GetService("Players").LocalPlayer
local backpack = player:WaitForChild("Backpack")

for _, v in pairs(game:GetDescendants()) do
    if v:IsA("Tool") then
        pcall(function()
            if not backpack:FindFirstChild(v.Name) then
                v:Clone().Parent = backpack
            end
        end)
    end
end
