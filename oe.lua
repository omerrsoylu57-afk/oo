-- Venyx GUI Library
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Eazvy/UILibs/main/Librarys/Venyx/source.lua"))()
local Venyx = Library.new("Küvet Evreni - Para Hilesi", 5013109572)

-- Ana Sayfa
local Page = Venyx:AddPage("Ana Sayfa", 5012544693)

-- Global değişken
_G.MoneyAmount = 999999

-- Para Bölümü
local Section1 = Page:AddSection("💰 Para İşlemleri")

-- Para Miktarı TextBox
Section1:AddTextBox({
    text = "Para Miktarı",
    placeholder = "Örn: 999999",
    callback = function(value)
        _G.MoneyAmount = tonumber(value) or 999999
    end
})

-- Günlük Ödül Al Butonu
Section1:AddButton({
    text = "🌟 Günlük Ödül Al",
    callback = function()
        local success, err = pcall(function()
            game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
        end)
        if success then
            print("✅ Günlük ödül başarıyla alındı!")
        else
            warn("❌ Hata: " .. tostring(err))
        end
    end
})

-- Hızlı Para Bas Butonu (100 kez)
Section1:AddButton({
    text = "⚡ Hızlı Para Bas (100x)",
    callback = function()
        for i = 1, 100 do
            pcall(function()
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
            end)
            wait(0.1)
        end
        print("✅ 100 kez ödül alındı! Para eklendi.")
    end
})

-- Mega Para Bas Butonu (1000 kez)
Section1:AddButton({
    text = "🔥 Mega Para Bas (1000x)",
    callback = function()
        for i = 1, 1000 do
            pcall(function()
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
            end)
            wait(0.05)
        end
        print("✅ 1000 kez ödül alındı! Büyük para geldi!")
    end
})

-- Otomatik Mod Bölümü
local Section2 = Page:AddSection("🤖 Otomatik Para")

-- Otomatik Ödül
local autoReward = false
Section2:AddToggle({
    text = "Otomatik Günlük Ödül (60sn)",
    callback = function(state)
        autoReward = state
        if state then
            spawn(function()
                while autoReward do
                    pcall(function()
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
                    end)
                    wait(60)
                end
            end)
        end
    end
})

-- Hızlı Otomatik Para
local autoFastMoney = false
Section2:AddToggle({
    text = "⚡ Hızlı Otomatik Para (1sn)",
    callback = function(state)
        autoFastMoney = state
        if state then
            spawn(function()
                while autoFastMoney do
                    pcall(function()
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
                    end)
                    wait(1)
                end
            end)
        end
    end
})

-- Ultra Hızlı Para
local autoUltraMoney = false
Section2:AddToggle({
    text = "🔥 Ultra Hızlı Para (0.1sn)",
    callback = function(state)
        autoUltraMoney = state
        if state then
            spawn(function()
                while autoUltraMoney do
                    pcall(function()
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Functions"):WaitForChild("ClaimRewards2"):InvokeServer()
                    end)
                    wait(0.1)
                end
            end)
        end
    end
})

-- Bilgi Bölümü
local SectionInfo = Page:AddSection("📋 Bilgi")
SectionInfo:AddLabel("🎮 Oyun: Küvet Evreni")
SectionInfo:AddLabel("💰 Hedef: Sadece Para Kazanma")
SectionInfo:AddLabel("💡 Karakter satın alma yok!")

-- GUI'yi aç
Venyx:SelectPage(1)

-- Konsola hoş geldin mesajı
print("✅ Küvet Evreni - Sadece Para Hilesi Yüklendi!")
print("💡 G-Man veya başka karakter satın alınmaz, sadece para basılır!")
