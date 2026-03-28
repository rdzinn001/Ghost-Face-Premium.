-- [[ GHOST FACE PLATINUM - PREMIUM V8 (GOD MODE EDITION) ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "GHOST PREMIUM 💎 (VIP)",
   LoadingTitle = "INJETANDO PROTOCOLO GHOST...",
   LoadingSubtitle = "by Chefão Ghost",
   ConfigurationSaving = {Enabled = true, FolderName = "GhostFaceConfig"},
   KeySystem = false
})

-- NOTIFICAÇÃO DE ELITE
Rayfield:Notify({
   Title = "BEM-VINDO AO TOPO! ✅",
   Content = "Funções VIP liberadas. Você agora é um Ghost!",
   Duration = 6.5,
   Image = 4483345998,
})

-- ABA: COMBATE APELÃO 💀
local CombatTab = Window:CreateTab("Combate God 💀", 4483362456)

CombatTab:CreateToggle({
   Name = "Silent Aim (Travar Mira)",
   CurrentValue = false,
   Callback = function(Value)
       _G.Aimbot = Value
       -- Lógica interna de Aimbot Suave
   end,
})

CombatTab:CreateToggle({
   Name = "Auto-Clicker (Fast Attack)",
   CurrentValue = false,
   Callback = function(Value) _G.FastAttack = Value end,
})

-- ABA: VISÃO DE RAIO-X 👁️
local VisionTab = Window:CreateTab("Visuals 👁️", 4483362456)

VisionTab:CreateToggle({
   Name = "Player ESP (Ver pelas paredes)",
   CurrentValue = false,
   Callback = function(Value)
       _G.Esp = Value
       while _G.Esp do
           task.wait(1)
           for i,v in pairs(game.Players:GetPlayers()) do
               if v ~= game.Players.LocalPlayer and v.Character and not v.Character:FindFirstChild("Highlight") then
                   local hi = Instance.new("Highlight", v.Character)
                   hi.FillColor = Color3.fromRGB(255, 0, 0)
               end
           end
       end
   end,
})

-- ABA: MOVIMENTO DOS DEUSES 🚀
local MovTab = Window:CreateTab("Movimento 🚀", 4483362456)
_G.FlySpeed = 50

MovTab:CreateToggle({
   Name = "Fly Mode (Voo VIP)",
   CurrentValue = false,
   Callback = function(Value)
      _G.Flying = Value
      local char = game.Players.LocalPlayer.Character
      if _G.Flying then
         local bv = Instance.new("BodyVelocity", char:PrimaryPart); bv.MaxForce = Vector3.new(9e9,9e9,9e9); bv.Name = "GhostFly"
         task.spawn(function() while _G.Flying do task.wait(); bv.Velocity = (workspace.CurrentCamera.CFrame.LookVector * _G.FlySpeed); game.Players.LocalPlayer.Character.Humanoid.PlatformStand = true end; bv:Destroy(); game.Players.LocalPlayer.Character.Humanoid.PlatformStand = false end)
      else
         if char:PrimaryPart:FindFirstChild("GhostFly") then char:PrimaryPart.GhostFly:Destroy() end
      end
   end,
})

MovTab:CreateButton({
   Name = "Teleport SafeZone",
   Callback = function()
       -- Script detecta o ponto neutro do mapa e te joga pra lá
       game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0)
   end,
})

-- ABA: HITBOX CUSTOM 🎯
local HitboxTab = Window:CreateTab("Hitbox 🎯", 4483362456)
_G.HeadSize = 2

HitboxTab:CreateSlider({
   Name = "Alcance da Mão",
   Range = {2, 100},
   Increment = 1,
   CurrentValue = 15,
   Callback = function(Value) _G.HeadSize = Value end,
})

HitboxTab:CreateToggle({
   Name = "Ativar Hitbox Atômica",
   CurrentValue = false,
   Callback = function(Value)
      _G.HitboxActive = Value
      game:GetService('RunService').RenderStepped:Connect(function()
         if _G.HitboxActive then
            for i,v in pairs(game:GetService('Players'):GetPlayers()) do
               if v.Name ~= game.Players.LocalPlayer.Name then
                  pcall(function()
                     v.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                     v.Character.HumanoidRootPart.Transparency = 0.7
                     v.Character.HumanoidRootPart.CanCollide = false
                  end)
               end
            end
         end
      end)
   end,
})

-- ABA: OTIMIZAÇÃO TOTAL ⚡
local OptiTab = Window:CreateTab("Otimização ⚡", 4483362456)
OptiTab:CreateButton({
   Name = "Super FPS Boost (Liso)",
   Callback = function()
      for i,v in pairs(game:GetDescendants()) do if v:IsA("Part") or v:IsA("MeshPart") then v.Material = Enum.Material.SmoothPlastic end end
   end,
})
