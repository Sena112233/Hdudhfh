-- [[ Growtopia Style Auto Collect Menu for Roblox (Delta) ]] --

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- دروستکردنی پەنجەرە سەرەکییەکەی مینوو بە شێوازێکی زۆر ڕاقی
local Window = Fluent:CreateWindow({
    Title = "Grow Premium Menu",
    SubTitle = "by AI Collaborator",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 340),
    Acrylic = true, -- مینووەکە پشتخانی لێڵ و جوان دەکات
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl -- بە دوگمەی Ctrl مینووەکە لادەچێت و دێتەوە
})

-- زیادکردنی بەش (Tab) بۆ مینووەکە
local Tabs = {
    Main = Window:AddTab({ Title = "Main Automation", Icon = "home" })
}

-- دروستکردنی دوگمەی هەڵکردن و کوژانەوە (Toggle Button)
local Toggle = Tabs.Main:AddToggle("AutoCollectToggle", {
    Title = "TURN ON AUTO COLLECT", 
    Default = false,
    Callback = function(Value)
        _G.AutoCollect = Value
        if Value then
            Fluent:Notify({
                Title = "System Status",
                Content = "Auto Collect has been ENABLED! Vacuum active.",
                Duration = 3
            })
            StartVacuum()
        else
            Fluent:Notify({
                Title = "System Status",
                Content = "Auto Collect has been DISABLED! Status normal.",
                Duration = 3
            })
        end
    end
})

-- فەنکشنی سەرەکی بۆ کۆکردنەوەی شتەکانی ناو بەیسەکەت بەبێ هیچ گڵێچێک
function StartVacuum()
    task.spawn(function()
        while _G.AutoCollect do
            local player = game.Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local hrp = character:FindFirstChild("HumanoidRootPart")
            
            -- گەڕان بەدوای ئایتمەکانی سەر زەوی لە ناو Workspace (بەپێی سیستمی یارییەکە)
            -- لێرەدا سکریپتەکە سەیری گشت ئەو شتانە دەکات کە لە جۆری Tool یان ئایتمی زەوین
            if hrp then
                for _, item in pairs(workspace:GetChildren()) do
                    if _G.AutoCollect == false then break end
                    
                    -- پشکنین بۆ دۆزینەوەی ئایتمەکان (ئەوانەی TouchInterest یان لۆجیکی هەڵگرتنەوەیان تێدایە)
                    if item:IsA("Tool") or item:IsA("BasePart") and item:FindFirstChild("TouchInterest") then
                        -- بردنەوەی ئایتمەکە بۆ ناو جانتاکەت (Inventory) بێ ئەوەی کارەکتەرەکەت تیپی (TP) بکات بۆ ئەوەی گڵێچ نەکات
                        if item:IsA("Tool") then
                            firetouchinterest(hrp, item.Handle, 0)
                            task.wait()
                            firetouchinterest(hrp, item.Handle, 1)
                        else
                            firetouchinterest(hrp, item, 0)
                            task.wait()
                            firetouchinterest(hrp, item, 1)
                        end
                        task.wait(0.05) -- دڵنیایی دەدات کە سێرڤەرەکە لاگ و کێشەی تێنەکەوێت
                    end
                end
            end
            task.wait(0.3) -- چاوەڕوانی کەم بۆ گەڕانی دووبارە
        end
    end)
end

-- پیشاندانی مینووەکە بە سەرکەوتوویی
Window:SelectTab(1)
