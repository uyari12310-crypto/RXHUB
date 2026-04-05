local player = game.Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local function fix(v)
    if (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) and v.Text then
        v.Text = v.Text:gsub("[Vv][Ee][Xx]%s*[Hh][Uu][Bb]", "RX HUB")
        v.Text = v.Text:gsub("[Vv][Ee][Xx]%s*[Dd][Uu][Ee][Ll]", "RX DUEL")
        v.Text = v.Text:gsub("[Vv][Ee][Xx]", "RX")
    end
end

gui.DescendantAdded:Connect(fix)

for _,v in pairs(gui:GetDescendants()) do
    fix(v)
end

loadstring(game:HttpGet("https://raw.githubusercontent.com/sid0089/VEXHUB/refs/heads/main/VEXHUB"))()
