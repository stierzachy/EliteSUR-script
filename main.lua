-- [[ STAND UPRIGHT: REBOOTED - S-TIER ELITE HUB ]]
-- Revamped for Delta | Logic: Mituma.xyz + Elite AI
repeat task.wait() until game:IsLoaded()

local Rayfield = loadstring(game:HttpGet('https://githubusercontent.com'))()

local Window = Rayfield:CreateWindow({
   Name = "SUR: S-Tier Elite Hub",
   LoadingTitle = "Bypassing DNS & Loading Assets...",
   ConfigurationSaving = { Enabled = false }
})

-- [[ GLOBAL SETTINGS ]]
getgenv().SelectedBoss = "Giorno"
getgenv().AutoBoss = false
getgenv().KillAura = false
getgenv().AutoQuest = false
getgenv().QuestTarget = "Giorno (Lv 1+)"
getgenv().StandFarmActive = false
getgenv().TargetStand = ""
getgenv().TargetAttr = ""
getgenv().FarmCondition = "Stand & Attribute"
getgenv().EasterFarm = false

-- [[ HELPER FUNCTIONS ]]
local function UseItem(ItemName)
    local Tool = game.Players.LocalPlayer.Backpack:FindFirstChild(ItemName)
    if Tool then
        game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool)
        task.wait(0.3)
        Tool:Activate()
        return true
    end
    return false
end

local function GetBossAbove()
    for _, v in pairs(workspace.Entities:GetChildren()) do
        if v.Name:find(getgenv().SelectedBoss) and v:FindFirstChild("HumanoidRootPart") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
            return true
        end
    end
    return false
end

-- [[ TAB: MAIN & QUESTS ]]
local MainTab = Window:CreateTab("Main Farm", 4483362458)
MainTab:CreateDropdown({
   Name = "Target Quest NPC",
   Options = {"Giorno (Lv 1+)", "Koichi (Lv 20+)", "Okuyasu (Lv 40+)", "DIO (Lv 125+)", "Zeppeli (Lv 200+)", "Diavolo (Lv 500+)"},
   CurrentOption = "Giorno (Lv 1+)",
   Callback = function(Option) getgenv().QuestTarget = Option end,
})
MainTab:CreateToggle({
   Name = "Auto Quest Farm",
   CurrentValue = false,
   Callback = function(V) getgenv().AutoQuest = V end,
})

-- [[ TAB: S-TIER BOSS FARM ]]
local BossTab = Window:CreateTab("Bosses", 4483362458)
BossTab:CreateDropdown({
   Name = "Target Boss",
   Options = {"Giorno", "Jotaro Part 4", "Jotaro OH", "Johnny Joestar", "Jotaro Part 6"},
   CurrentOption = "Giorno",
   Callback = function(Option) getgenv().SelectedBoss = Option end,
})
BossTab:CreateToggle({
   Name = "Stick to Boss (5 Studs Above)",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().AutoBoss = Value
      task.spawn(function()
         while getgenv().AutoBoss do
            GetBossAbove()
            task.wait(0.05) -- Ultra-fast lock
         end
      end)
   end,
})
BossTab:CreateToggle({
   Name = "Kill Aura (Mituma Remotes)",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().KillAura = Value
      task.spawn(function()
         while getgenv().KillAura do
            pcall(function()
                game:GetService("Players").LocalPlayer.Character.StandEvents.M1:FireServer()
            end)
            task.wait(0.1)
         end
      end)
   end,
})

-- [[ TAB: DUNGEON MASTER ]]
local DungTab = Window:CreateTab("Dungeons", 4483362458)
DungTab:CreateButton({
   Name = "Enter Jotaro P6 (200+) & TP",
   Callback = function()
      local NPC = workspace.Map.NPCs:FindFirstChild("Zeppeli")
      if NPC and NPC:FindFirstChild("Done") then
          game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = NPC.HumanoidRootPart.CFrame
          task.wait(0.5)
          NPC.Done:FireServer()
      end
   end,
})
DungTab:CreateButton({
   Name = "Enter Diavolo (500+) & TP",
   Callback = function()
      local NPC = workspace.Map.NPCs:FindFirstChild("DiavoloNPC")
      if NPC and NPC:FindFirstChild("Done") then
          game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = NPC.HumanoidRootPart.CFrame
          task.wait(0.5)
          NPC.Done:FireServer()
      end
   end,
})

-- [[ TAB: STAND FARMING ]]
local StandTab = Window:CreateTab("Stand Farm", 4483362458)
StandTab:CreateInput({Name = "Target Stand Name", Callback = function(T) getgenv().TargetStand = T end})
StandTab:CreateInput({Name = "Target Attribute", Callback = function(T) getgenv().TargetAttr = T end})
StandTab:CreateDropdown({
   Name = "Condition",
   Options = {"Stand & Attribute", "Only Stand", "Only Attribute", "Stand or Attribute"},
   Callback = function(O) getgenv().FarmCondition = O end,
})
StandTab:CreateToggle({
   Name = "Auto Roll (Equips Roka/Arrow)",
   CurrentValue = false,
   Callback = function(Value)
      getgenv().StandFarmActive = Value
      task.spawn(function()
         while getgenv().StandFarmActive do
            local PD = game.Players.LocalPlayer.PlayerData
            local S, A = PD.Stand.Value, PD.Attribute.Value
            local Match = false
            if getgenv().FarmCondition == "Stand & Attribute" then Match = (S == getgenv().TargetStand and A == getgenv().TargetAttr)
            elseif getgenv().FarmCondition == "Only Stand" then Match = (S == getgenv().TargetStand)
            elseif getgenv().FarmCondition == "Only Attribute" then Match = (A == getgenv().TargetAttr)
            elseif getgenv().FarmCondition == "Stand or Attribute" then Match = (S == getgenv().TargetStand or A == getgenv().TargetAttr) end
            
            if Match then getgenv().StandFarmActive = false; break 
            else
                UseItem("Rokakaka") task.wait(1.5)
                UseItem("Stand Arrow") or UseItem("Charged Arrow") task.wait(4)
            end
         end
      end)
   end,
})

-- [[ TAB: EASTER 2026 ]]
local EasterTab = Window:CreateTab("Easter 2026", 4483362458)
EasterTab:CreateToggle({
   Name = "Auto Easter Egg Collect",
   CurrentValue = false,
   Callback = function(V)
      getgenv().EasterFarm = V
      task.spawn(function()
         while getgenv().EasterFarm do
            for _, egg in pairs(workspace:GetChildren()) do
                if egg.Name:find("Egg") and egg:FindFirstChild("Handle") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = egg.Handle.CFrame
                    firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, egg.Handle, 0)
                end
            end
            task.wait(1)
         end
      end)
   end,
})

Rayfield:Notify({Title = "S-Tier HUB Loaded", Content = "Good luck farming, JoJo!", Duration = 5})
-- Shoutout to oollddf for making this script possible to do
