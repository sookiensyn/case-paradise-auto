-- Case Paradise AUTO QUEST + OPEN + BATTLE + SELL + ANTI-AFK
-- Sprawdza licencję przez Twojego bota Discord (port 40092)
 
local HttpService = game:GetService("HttpService")
 
local sg = Instance.new("ScreenGui")
sg.Parent = game.CoreGui
sg.Name = "LicencjaCaseParadise"
 
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 380, 0, 220)
frame.Position = UDim2.new(0.5, -190, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
frame.Parent = sg
 
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.25, 0)
title.Text = "AKTYWUJ LICENCJĘ"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 28
title.Parent = frame
 
local tb = Instance.new("TextBox")
tb.Size = UDim2.new(0.85, 0, 0.3, 0)
tb.Position = UDim2.new(0.075, 0, 0.3, 0)
tb.PlaceholderText = "Wpisz klucz z Discord i naciśnij ENTER"
tb.TextColor3 = Color3.new(1, 1, 1)
tb.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
tb.Font = Enum.Font.Gotham
tb.TextSize = 20
tb.Parent = frame
 
tb.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local key = tb.Text
        if key == "" then return end
 
        local url = "http://83.168.107.138:40092/check?key=" .. HttpService:UrlEncode(key)
 
        local success, response = pcall(function()
            return game:HttpGet(url)
        end)
 
        if success and response == "OK" then
            sg:Destroy()
            warn("LICENCJA AKTYWOWANA – START AUTO FARM")
 
            -- Główny skrypt z auto-quest, open, battle, sell, anti-afk
            loadstring(game:HttpGet("https://pastebin.com/raw/3r1YUrmY"))()
 
            -- Dodatkowy anti-afk (na wszelki wypadek)
            spawn(function()
                while wait(55) do
                    game:GetService("VirtualUser"):CaptureController()
                    game:GetService("VirtualUser"):ClickButton2(Vector2.new())
                end
            end)
        else
            warn("Błąd licencji: " .. (response or "brak odpowiedzi"))
        end
    end
end)
 
print("GUI licencji otwarte – wpisz klucz + ENTER")
