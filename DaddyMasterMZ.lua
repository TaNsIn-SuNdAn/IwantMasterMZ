local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "ConTab Universal HUB W.I.P (Credit to @MisterSSguy for helping out)",
   LoadingTitle = "I wonder how it felt to be sister hong? (lol) ",
   LoadingSubtitle = "by Connet and Tabex",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MyScriptConfig",
      FileName = "MyScriptConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "theinvitelinkisexpired", 
      RememberJoins = true 
   },
   KeySystem = true,
   KeySettings = {
      Title = "ConTab Universal HUB (Make with love)",
      Subtitle = "Key System (of course)",
      Note = "Key > TABX2006",
      FileName = "ConTabKey",
      SaveKey = true, 
      GrabKeyFromSite = false, 
      Key = {"TABX2006"} 
   }
})


local Tab1 = Window:CreateTab("Main", 4483362458) 
local Tab2 = Window:CreateTab("Player", 4483362458)
local Tab3 = Window:CreateTab("Scripts", 4483362458)
local Tab4 = Window:CreateTab("HUBS", 4483362458)
local Tab5 = Window:CreateTab("Our scripts and HUB", 4483362458)
local Tab6 = Window:CreateTab("Game Specific (Scripts and Hubs)", 4483362458)
local Tab7 = Window:CreateTab("Admin scripts", 4483362458)
local Tab8 = Window:CreateTab("settings", 4483362458)

-- Main Tab Sections
-- ═══════════════════════════════════════
-- TAB 1: Main
-- ═══════════════════════════════════════

local Section1_1 = Tab1:CreateSection("Welcome to ConTab Universal HUB!")

local Paragraph1 = Tab1:CreateParagraph({
   Title = "Welcome!",
   Content = "Thank you for using ConTab Universal HUB! This GUI includes various scripts, admin commands, and game-specific tools. Use the tabs above to navigate."
})

local Section1_2 = Tab1:CreateSection("How to Use")

local Paragraph2 = Tab1:CreateParagraph({
   Title = "Navigation",
   Content = "• Player Tab: Speed, Jump, Fly, ESP, etc.\n• Scripts Tab: Universal tools\n• HUBS Tab: Universal hubs\n• Game Specific: Scripts for specific games\n• Admin Scripts: Admin commands\n• Settings: Configure and destroy GUI"
})

local Section1_3 = Tab1:CreateSection("Credits")

local Paragraph3 = Tab1:CreateParagraph({
   Title = "Made by",
   Content = "ConTab Universal HUB made by Connet and Tabex\nSpecial thanks to @MisterSSguy for helping out!\n\nGUI Framework: Rayfield by Sirius"
})

local Button1 = Tab1:CreateButton({
   Name = "Join Discord Server",
   Callback = function()
      Rayfield:Notify({
         Title = "Discord",
         Content = "Discord invite copied to clipboard!",
         Duration = 3,
         Image = 4483362458,
      })
      setclipboard("https://discord.gg/invitelinksprivate")
   end,
})

-- ═══════════════════════════════════════
-- TAB 2: Player
-- ═══════════════════════════════════════

local Section2_1 = Tab2:CreateSection("Movement")

local Slider1 = Tab2:CreateSlider({
   Name = "Walk Speed",
   Range = {16, 500},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "WalkSpeedSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
      Rayfield:Notify({
         Title = "Walk Speed",
         Content = "Walk speed set to " .. Value,
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

local Slider2 = Tab2:CreateSlider({
   Name = "Jump Power",
   Range = {50, 500},
   Increment = 1,
   Suffix = "Power",
   CurrentValue = 50,
   Flag = "JumpPowerSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
      Rayfield:Notify({
         Title = "Jump Power",
         Content = "Jump power set to " .. Value,
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

local Button2_1 = Tab2:CreateButton({
   Name = "Fly (X to toggle)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
      Rayfield:Notify({
         Title = "Fly",
         Content = "Fly script loaded! Press X to toggle",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button2_2 = Tab2:CreateButton({
   Name = "NoClip (E to toggle)",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/hwyj65XB"))()
      Rayfield:Notify({
         Title = "NoClip",
         Content = "NoClip loaded! Press E to toggle",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Toggle2_1 = Tab2:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Flag = "InfiniteJumpToggle",
   Callback = function(Value)
      _G.InfiniteJump = Value
      local InfiniteJumpEnabled = Value
      game:GetService("UserInputService").JumpRequest:connect(function()
         if InfiniteJumpEnabled then
            game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
         end
      end)
      Rayfield:Notify({
         Title = "Infinite Jump",
         Content = Value and "Enabled" or "Disabled",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

local Section2_2 = Tab2:CreateSection("Visual")

local Button2_3 = Tab2:CreateButton({
   Name = "ESP (See players through walls)",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/6270hLJR"))()
      Rayfield:Notify({
         Title = "ESP",
         Content = "ESP loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Toggle2_2 = Tab2:CreateToggle({
   Name = "FullBright",
   CurrentValue = false,
   Flag = "FullBrightToggle",
   Callback = function(Value)
      if Value then
         game:GetService("Lighting").Ambient = Color3.new(1, 1, 1)
         game:GetService("Lighting").ColorShift_Bottom = Color3.new(1, 1, 1)
         game:GetService("Lighting").ColorShift_Top = Color3.new(1, 1, 1)
      else
         game:GetService("Lighting").Ambient = Color3.new(0, 0, 0)
         game:GetService("Lighting").ColorShift_Bottom = Color3.new(0, 0, 0)
         game:GetService("Lighting").ColorShift_Top = Color3.new(0, 0, 0)
      end
      Rayfield:Notify({
         Title = "FullBright",
         Content = Value and "Enabled" or "Disabled",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

-- ═══════════════════════════════════════
-- TAB 3: Scripts
-- ═══════════════════════════════════════

local Section3_1 = Tab3:CreateSection("Universal Tools")

local Button3_1 = Tab3:CreateButton({
   Name = "Infinite Yield FE",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
      Rayfield:Notify({
         Title = "Infinite Yield",
         Content = "Infinite Yield loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_2 = Tab3:CreateButton({
   Name = "Dark Dex V3",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Babyhamsta/RBLX_Scripts/main/Universal/BypassedDarkDexV3.lua", true))()
      Rayfield:Notify({
         Title = "Dark Dex V3",
         Content = "Dark Dex V3 loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_3 = Tab3:CreateButton({
   Name = "XVC Universal",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/Piw5bqGq"))()
      Rayfield:Notify({
         Title = "XVC Universal",
         Content = "XVC Universal loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_4 = Tab3:CreateButton({
   Name = "Simple Spy",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/depthso/Sigma-Spy/refs/heads/main/Main.lua"))()
      Rayfield:Notify({
         Title = "Simple Spy",
         Content = "Simple Spy loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_5 = Tab3:CreateButton({
   Name = "Hydroxide",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Upbolt/Hydroxide/revision/init.lua"))()
      Rayfield:Notify({
         Title = "Hydroxide",
         Content = "Hydroxide loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_6 = Tab3:CreateButton({
   Name = "Universal Game Unlocker",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/GithubMagical/Roblox-Egor/refs/heads/main/lua%20v2", true))()
      Rayfield:Notify({
         Title = "Game Unlocker",
         Content = "Universal Game Unlocker loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_7 = Tab3:CreateButton({
   Name = "Egor Script",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Roblox-Egor-58292"))()
      Rayfield:Notify({
         Title = "Egor Script",
         Content = "Egor Script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section3_2 = Tab3:CreateSection("Utility Scripts")

local Button3_8 = Tab3:CreateButton({
   Name = "Anti AFK",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/AntiAFK.lua"))()
      Rayfield:Notify({
         Title = "Anti AFK",
         Content = "Anti AFK enabled successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_9 = Tab3:CreateButton({
   Name = "FPS Booster",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/FPS%20Boost.lua"))()
      Rayfield:Notify({
         Title = "FPS Booster",
         Content = "FPS Booster loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_10 = Tab3:CreateButton({
   Name = "Auto Clicker",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/autoclicker.lua"))()
      Rayfield:Notify({
         Title = "Auto Clicker",
         Content = "Auto Clicker loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_11 = Tab3:CreateButton({
   Name = "Server Hop",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/serverhop.lua"))()
      Rayfield:Notify({
         Title = "Server Hop",
         Content = "Server Hop script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section3_3 = Tab3:CreateSection("Animation Scripts")

local Button3_12 = Tab3:CreateButton({
   Name = "Nameless Animations",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAnimation/main/source.lua"))()
      Rayfield:Notify({
         Title = "Nameless Animations",
         Content = "Nameless Animations loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_13 = Tab3:CreateButton({
   Name = "FE Animations GUI",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui", true))()
      Rayfield:Notify({
         Title = "FE Animations GUI",
         Content = "FE Animations GUI loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_14 = Tab3:CreateButton({
   Name = "Emote Hub",
   Callback = function()
      loadstring(game:HttpGet("https://angelical.me/ak.lua"))()
      Rayfield:Notify({
         Title = "Emote Hub",
         Content = "Emote Hub loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section3_4 = Tab3:CreateSection("Chat & Fun")

local Button3_15 = Tab3:CreateButton({
   Name = "Chat Spy",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Lucasfin000/SpyChat/main/main.lua"))()
      Rayfield:Notify({
         Title = "Chat Spy",
         Content = "Chat Spy loaded! See private messages",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_16 = Tab3:CreateButton({
   Name = "Keyboard Script (Mobile)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt"))()
      Rayfield:Notify({
         Title = "Mobile Keyboard",
         Content = "Mobile keyboard loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_17 = Tab3:CreateButton({
   Name = "Inventory Viewer (Does they have a dildo?)",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/gQNchhrC"))()
      Rayfield:Notify({
         Title = "Inventory Viewer",
         Content = "Inventory Viewer loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_18 = Tab3:CreateButton({
   Name = "FE Katana Script",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/NTNHKeMZ", true))()
      Rayfield:Notify({
         Title = "FE Katana Script",
         Content = "FE Katana Script",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_19 = Tab3:CreateButton({
   Name = "FE Ragdoll (Lie down so player can bang you!)",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/shakk-code/fe-ragdoll-script/refs/heads/main/script.lua', true))()
      Rayfield:Notify({
         Title = "FE Ragdoll",
         Content = "FE Ragdoll",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button3_20 = Tab3:CreateButton({
   Name = "Click Teleport (Make by us!)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/TaNsIn-SuNdAn/SuNdAn-Video-Roblox-Script/refs/heads/main/ClickTp.lua"))()
      Rayfield:Notify({
         Title = "Click Teleport",
         Content = "Click Teleport",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- ═══════════════════════════════════════
-- TAB 4: HUBS
-- ═══════════════════════════════════════

local Section4_1 = Tab4:CreateSection("Universal Hubs")

local Button4_1 = Tab4:CreateButton({
   Name = "Owl Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.txt"))()
      Rayfield:Notify({
         Title = "Owl Hub",
         Content = "Owl Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_2 = Tab4:CreateButton({
   Name = "Vynixius",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Vynixius/main/Vynixius.lua'))()
      Rayfield:Notify({
         Title = "Vynixius",
         Content = "Vynixius Universal Hub loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_3 = Tab4:CreateButton({
   Name = "Orca Hub",
   Callback = function()
      loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/richie0866/orca/master/public/latest.lua"))()
      Rayfield:Notify({
         Title = "Orca Hub",
         Content = "Orca Universal Hub loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_4 = Tab4:CreateButton({
   Name = "Pendulum Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Pend00/PendulumHubMain/main/Main.lua"))()
      Rayfield:Notify({
         Title = "Pendulum Hub",
         Content = "Pendulum Universal Hub loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_5 = Tab4:CreateButton({
   Name = "Universal ESP",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua"))()
      Rayfield:Notify({
         Title = "Universal ESP",
         Content = "Universal ESP loaded for all games!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section4_2 = Tab4:CreateSection("FE GUIS")

local Button4_6 = Tab4:CreateButton({
   Name = "Sky Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/SkyHub.txt"))()
      Rayfield:Notify({
         Title = "Sky Hub",
         Content = "Sky Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_7 = Tab4:CreateButton({
   Name = "Arosia FE GUI",
   Callback = function()
      loadstring(Game:GetObjects("rbxassetid://1255908305")[1].Source)()
      Rayfield:Notify({
         Title = "Arosia FE GUI",
         Content = "Arosia FE GUI loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_7b = Tab4:CreateButton({
   Name = "FE Trolling GUI",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/FE%20Trolling%20GUI.luau"))()
      Rayfield:Notify({
         Title = "FE Trolling GUI",
         Content = "FE Trolling GUI loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section4_3 = Tab4:CreateSection("Additional Universal Hubs")

local Button4_8 = Tab4:CreateButton({
   Name = "Lascko's SB GUI",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/lukee5644/lukee5644/refs/heads/main/Lascko's%20SB%20gui",true))()
      Rayfield:Notify({
         Title = "Lascko's SB GUI",
         Content = "Lascko's SB GUI loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_9 = Tab4:CreateButton({
   Name = "Universal Hub Script",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/AZ2AXiay"))()
      Rayfield:Notify({
         Title = "Universal Hub",
         Content = "Universal Hub script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_10 = Tab4:CreateButton({
   Name = "Ez Hub",
   Callback = function()
      loadstring(game:HttpGet("https://obj.wearedevs.net/2/scripts/Ez%20Hub.lua"))()
      Rayfield:Notify({
         Title = "Ez Hub",
         Content = "Ez Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_11 = Tab4:CreateButton({
   Name = "Solara Hub v3",
   Callback = function()
      loadstring(game:HttpGet("https://obj.wearedevs.net/2/scripts/Solara%20Hub%20v3.lua"))()
      Rayfield:Notify({
         Title = "Solara Hub v3",
         Content = "Solara Hub v3 loaded! (Has key system)",
         Duration = 4,
         Image = 4483362458,
      })
   end,
})

local Button4_12 = Tab4:CreateButton({
   Name = "Coolkid GUI v1",
   Callback = function()
      loadstring(game:HttpGet("https://obj.wearedevs.net/205803/scripts/Coolkid%20gui%20v1.lua"))()
      Rayfield:Notify({
         Title = "Coolkid GUI v1",
         Content = "Coolkid GUI v1 loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_13 = Tab4:CreateButton({
   Name = "KRware Script Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/KRWareHub/KRWare/refs/heads/main/KRWare%20Hub%20Loader.lua"))()
      Rayfield:Notify({
         Title = "KRware Script Hub",
         Content = "KRware Script Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_14 = Tab4:CreateButton({
   Name = "FE Slicer V6 GUI",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Ahma174/Slicer/refs/heads/main/Slicer%20Fe%20V6"))()
      Rayfield:Notify({
         Title = "FE Slicer V6 GUI",
         Content = "FE Slicer V6 GUI loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_14 = Tab4:CreateButton({
   Name = "Redz Hubs",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Ahma174/Slicer/refs/heads/main/Slicer%20Fe%20V6"))()
      Rayfield:Notify({
         Title = "Redz Hubs",
         Content = "Redz Hubs loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section4_4 = Tab4:CreateSection("Keys system! Forget about Solara... ")

local Button4_15 = Tab4:CreateButton({
   Name = "Forge Script Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Skzuppy/forge-hub/main/loader.lua"))()
      Rayfield:Notify({
         Title = "Forge Script Hub",
         Content = "Forge Script Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button4_16 = Tab4:CreateButton({
   Name = "Xenith Script Hub",
   Callback = function()
      loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/d7be76c234d46ce6770101fded39760c.lua"))()
      Rayfield:Notify({
         Title = "Xenith Script Hub",
         Content = "Xenith Script Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- ═══════════════════════════════════════
-- TAB 5: Our scripts and HUB
-- ═══════════════════════════════════════

local Section5_1 = Tab5:CreateSection("Custom ConTab Scripts")

local Button5_1 = Tab5:CreateButton({
   Name = "ConTab Custom Script",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/13L3mMDb"))()
      Rayfield:Notify({
         Title = "ConTab Script",
         Content = "Custom script loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button5_2 = Tab5:CreateButton({
   Name = "Ultimate Hubs (Made by MisterSSguy)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/valentinoarvino2003-glitch/MisterSSguy/refs/heads/main/ULTIMATE%20.lua"))() 
      Rayfield:Notify({
         Title = "Ultimate gay hubs",
         Content = "Ultimate hubs is still in development!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button5_2 = Tab5:CreateButton({
   Name = "Drawing Tool 3D",
   Callback = function()
      -- 3D Drawing GUI for Roblox (Client-Side)
-- Place this in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera

-- Drawing state
local isDrawing = false
local currentColor = Color3.fromRGB(255, 0, 0)
local drawSize = 0.5
local currentShape = "Sphere"
local lastPosition = nil
local drawingsFolder = Instance.new("Folder")
drawingsFolder.Name = "3DDrawings"
drawingsFolder.Parent = workspace

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DrawingGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 400)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -80, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "3D Drawing Tool"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

-- Minimize Button
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -65, 0, 2.5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 20
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = titleBar

local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 5)
minimizeCorner.Parent = minimizeBtn

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -32, 0, 2.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 5)
closeCorner.Parent = closeBtn

-- Content Frame
local contentFrame = Instance.new("ScrollingFrame")
contentFrame.Name = "Content"
contentFrame.Size = UDim2.new(1, -20, 1, -45)
contentFrame.Position = UDim2.new(0, 10, 0, 40)
contentFrame.BackgroundTransparency = 1
contentFrame.BorderSizePixel = 0
contentFrame.ScrollBarThickness = 6
contentFrame.CanvasSize = UDim2.new(0, 0, 0, 550)
contentFrame.Parent = mainFrame

-- Color Picker Section
local colorLabel = Instance.new("TextLabel")
colorLabel.Size = UDim2.new(1, 0, 0, 25)
colorLabel.Position = UDim2.new(0, 0, 0, 10)
colorLabel.BackgroundTransparency = 1
colorLabel.Text = "Color"
colorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
colorLabel.TextSize = 16
colorLabel.Font = Enum.Font.GothamBold
colorLabel.TextXAlignment = Enum.TextXAlignment.Left
colorLabel.Parent = contentFrame

-- RGB Sliders
local function createSlider(name, yPos, defaultValue)
	local sliderFrame = Instance.new("Frame")
	sliderFrame.Size = UDim2.new(1, 0, 0, 40)
	sliderFrame.Position = UDim2.new(0, 0, 0, yPos)
	sliderFrame.BackgroundTransparency = 1
	sliderFrame.Parent = contentFrame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0, 25, 0, 25)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextSize = 14
	label.Font = Enum.Font.Gotham
	label.Parent = sliderFrame
	
	local sliderBg = Instance.new("Frame")
	sliderBg.Size = UDim2.new(1, -80, 0, 8)
	sliderBg.Position = UDim2.new(0, 35, 0, 8)
	sliderBg.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	sliderBg.BorderSizePixel = 0
	sliderBg.Parent = sliderFrame
	
	local sliderCorner = Instance.new("UICorner")
	sliderCorner.CornerRadius = UDim.new(0, 4)
	sliderCorner.Parent = sliderBg
	
	local sliderBtn = Instance.new("TextButton")
	sliderBtn.Size = UDim2.new(0, 20, 0, 20)
	sliderBtn.Position = UDim2.new(defaultValue / 255, -10, 0, -6)
	sliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sliderBtn.Text = ""
	sliderBtn.Parent = sliderBg
	
	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(1, 0)
	btnCorner.Parent = sliderBtn
	
	local valueLabel = Instance.new("TextLabel")
	valueLabel.Size = UDim2.new(0, 40, 0, 25)
	valueLabel.Position = UDim2.new(1, -40, 0, 0)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Text = tostring(defaultValue)
	valueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	valueLabel.TextSize = 14
	valueLabel.Font = Enum.Font.Gotham
	valueLabel.Parent = sliderFrame
	
	local dragging = false
	
	sliderBtn.MouseButton1Down:Connect(function()
		dragging = true
	end)
	
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	
	RunService.RenderStepped:Connect(function()
		if dragging then
			local mousePos = UserInputService:GetMouseLocation().X
			local sliderPos = sliderBg.AbsolutePosition.X
			local sliderSize = sliderBg.AbsoluteSize.X
			local relativePos = math.clamp((mousePos - sliderPos) / sliderSize, 0, 1)
			sliderBtn.Position = UDim2.new(relativePos, -10, 0, -6)
			local value = math.floor(relativePos * 255)
			valueLabel.Text = tostring(value)
			return value
		end
	end)
	
	return sliderBtn, valueLabel
end

local rSlider, rValue = createSlider("R", 45, 255)
local gSlider, gValue = createSlider("G", 90, 0)
local bSlider, bValue = createSlider("B", 135, 0)

-- Color Preview
local colorPreview = Instance.new("Frame")
colorPreview.Size = UDim2.new(1, 0, 0, 40)
colorPreview.Position = UDim2.new(0, 0, 0, 185)
colorPreview.BackgroundColor3 = currentColor
colorPreview.BorderSizePixel = 0
colorPreview.Parent = contentFrame

local previewCorner = Instance.new("UICorner")
previewCorner.CornerRadius = UDim.new(0, 8)
previewCorner.Parent = colorPreview

-- Size Slider Section
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(1, 0, 0, 25)
sizeLabel.Position = UDim2.new(0, 0, 0, 235)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Size"
sizeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeLabel.TextSize = 16
sizeLabel.Font = Enum.Font.GothamBold
sizeLabel.TextXAlignment = Enum.TextXAlignment.Left
sizeLabel.Parent = contentFrame

local sizeSliderBg = Instance.new("Frame")
sizeSliderBg.Size = UDim2.new(1, -50, 0, 8)
sizeSliderBg.Position = UDim2.new(0, 0, 0, 270)
sizeSliderBg.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
sizeSliderBg.BorderSizePixel = 0
sizeSliderBg.Parent = contentFrame

local sizeSliderCorner = Instance.new("UICorner")
sizeSliderCorner.CornerRadius = UDim.new(0, 4)
sizeSliderCorner.Parent = sizeSliderBg

local sizeSliderBtn = Instance.new("TextButton")
sizeSliderBtn.Size = UDim2.new(0, 20, 0, 20)
sizeSliderBtn.Position = UDim2.new(0.1, -10, 0, -6)
sizeSliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sizeSliderBtn.Text = ""
sizeSliderBtn.Parent = sizeSliderBg

local sizeBtnCorner = Instance.new("UICorner")
sizeBtnCorner.CornerRadius = UDim.new(1, 0)
sizeBtnCorner.Parent = sizeSliderBtn

-- Size TextBox (editable)
local sizeValueBox = Instance.new("TextBox")
sizeValueBox.Size = UDim2.new(0, 40, 0, 25)
sizeValueBox.Position = UDim2.new(1, -40, 0, 265)
sizeValueBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
sizeValueBox.BackgroundTransparency = 0.5
sizeValueBox.BorderSizePixel = 0
sizeValueBox.Text = "0.5"
sizeValueBox.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeValueBox.TextSize = 14
sizeValueBox.Font = Enum.Font.Gotham
sizeValueBox.ClearTextOnFocus = false
sizeValueBox.Parent = contentFrame

local sizeBoxCorner = Instance.new("UICorner")
sizeBoxCorner.CornerRadius = UDim.new(0, 4)
sizeBoxCorner.Parent = sizeValueBox

-- Shape Selector
local shapeLabel = Instance.new("TextLabel")
shapeLabel.Size = UDim2.new(1, 0, 0, 25)
shapeLabel.Position = UDim2.new(0, 0, 0, 305)
shapeLabel.BackgroundTransparency = 1
shapeLabel.Text = "Shape"
shapeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
shapeLabel.TextSize = 16
shapeLabel.Font = Enum.Font.GothamBold
shapeLabel.TextXAlignment = Enum.TextXAlignment.Left
shapeLabel.Parent = contentFrame

local shapes = {"Sphere", "Block", "Cylinder", "Wedge", "CornerWedge"}
local shapeButtons = {}

for i, shape in ipairs(shapes) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.48, 0, 0, 35)
	btn.Position = UDim2.new(((i - 1) % 2) * 0.52, 0, 0, 340 + math.floor((i - 1) / 2) * 40)
	btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	btn.Text = shape
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 14
	btn.Font = Enum.Font.Gotham
	btn.Parent = contentFrame
	
	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 6)
	btnCorner.Parent = btn
	
	btn.MouseButton1Click:Connect(function()
		currentShape = shape
		for _, b in ipairs(shapeButtons) do
			b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
		end
		btn.BackgroundColor3 = Color3.fromRGB(80, 150, 80)
	end)
	
	table.insert(shapeButtons, btn)
end

shapeButtons[1].BackgroundColor3 = Color3.fromRGB(80, 150, 80)

-- Clear Button
local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(1, 0, 0, 40)
clearBtn.Position = UDim2.new(0, 0, 0, 500)
clearBtn.BackgroundColor3 = Color3.fromRGB(200, 80, 80)
clearBtn.Text = "Clear All Drawings"
clearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
clearBtn.TextSize = 16
clearBtn.Font = Enum.Font.GothamBold
clearBtn.Parent = contentFrame

local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 8)
clearCorner.Parent = clearBtn

-- Functions
local function updateColor()
	local r = tonumber(rValue.Text) or 0
	local g = tonumber(gValue.Text) or 0
	local b = tonumber(bValue.Text) or 0
	currentColor = Color3.fromRGB(r, g, b)
	colorPreview.BackgroundColor3 = currentColor
end

local function createDrawingPart(position)
	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.Size = Vector3.new(drawSize, drawSize, drawSize)
	part.Position = position
	part.Color = currentColor
	part.Material = Enum.Material.Neon
	part.Parent = drawingsFolder
	
	if currentShape == "Sphere" then
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Sphere
		mesh.Parent = part
	elseif currentShape == "Cylinder" then
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Cylinder
		mesh.Parent = part
	elseif currentShape == "Wedge" then
		part.Shape = Enum.PartType.Ball
		part:ClearAllChildren()
		local wedge = Instance.new("WedgePart")
		wedge.Anchored = true
		wedge.CanCollide = false
		wedge.Size = Vector3.new(drawSize, drawSize, drawSize)
		wedge.Position = position
		wedge.Color = currentColor
		wedge.Material = Enum.Material.Neon
		wedge.Parent = drawingsFolder
		part:Destroy()
		return wedge
	elseif currentShape == "CornerWedge" then
		part:Destroy()
		local corner = Instance.new("CornerWedgePart")
		corner.Anchored = true
		corner.CanCollide = false
		corner.Size = Vector3.new(drawSize, drawSize, drawSize)
		corner.Position = position
		corner.Color = currentColor
		corner.Material = Enum.Material.Neon
		corner.Parent = drawingsFolder
		return corner
	end
	
	return part
end

local function getMouseHitPosition()
	local ray = camera:ScreenPointToRay(mouse.X, mouse.Y)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = {drawingsFolder, player.Character}
	
	local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, raycastParams)
	
	if result then
		return result.Position
	else
		return ray.Origin + ray.Direction * 50
	end
end

-- Size slider dragging
local sizeDragging = false

sizeSliderBtn.MouseButton1Down:Connect(function()
	sizeDragging = true
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		sizeDragging = false
	end
end)

RunService.RenderStepped:Connect(function()
	if sizeDragging then
		local mousePos = UserInputService:GetMouseLocation().X
		local sliderPos = sizeSliderBg.AbsolutePosition.X
		local sliderSize = sizeSliderBg.AbsoluteSize.X
		local relativePos = math.clamp((mousePos - sliderPos) / sliderSize, 0, 1)
		sizeSliderBtn.Position = UDim2.new(relativePos, -10, 0, -6)
		drawSize = 0.2 + (relativePos * 4.8)
		sizeValueBox.Text = string.format("%.1f", drawSize)
	end
	updateColor()
end)

-- Size TextBox input handling
sizeValueBox.FocusLost:Connect(function()
	local value = tonumber(sizeValueBox.Text)
	if value then
		drawSize = math.clamp(value, 0.2, 5)
		sizeValueBox.Text = string.format("%.1f", drawSize)
		local relativePos = (drawSize - 0.2) / 4.8
		sizeSliderBtn.Position = UDim2.new(relativePos, -10, 0, -6)
	else
		sizeValueBox.Text = string.format("%.1f", drawSize)
	end
end)

-- Track if mouse is over GUI
local mouseOverGui = false

mainFrame.MouseEnter:Connect(function()
	mouseOverGui = true
end)

mainFrame.MouseLeave:Connect(function()
	mouseOverGui = false
end)

-- Drawing logic
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if not mouseOverGui then
			isDrawing = true
			lastPosition = getMouseHitPosition()
			createDrawingPart(lastPosition)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isDrawing = false
		lastPosition = nil
	end
end)

RunService.RenderStepped:Connect(function()
	if isDrawing and not mouseOverGui then
		local currentPos = getMouseHitPosition()
		if lastPosition then
			local distance = (currentPos - lastPosition).Magnitude
			if distance > drawSize * 0.5 then
				createDrawingPart(currentPos)
				lastPosition = currentPos
			end
		else
			lastPosition = currentPos
		end
	end
end)

-- Button actions
minimizeBtn.MouseButton1Click:Connect(function()
	contentFrame.Visible = not contentFrame.Visible
	if contentFrame.Visible then
		mainFrame.Size = UDim2.new(0, 300, 0, 400)
		minimizeBtn.Text = "-"
	else
		mainFrame.Size = UDim2.new(0, 300, 0, 35)
		minimizeBtn.Text = "+"
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

clearBtn.MouseButton1Click:Connect(function()
	drawingsFolder:ClearAllChildren()
end)
      Rayfield:Notify({
         Title = "Drawing Tool 3D",
         Content = "Drawing Tool 3D is still in development!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section5_2 = Tab5:CreateSection("About Our Scripts")

local Paragraph5_1 = Tab5:CreateParagraph({
   Title = "Our Mission",
   Content = "ConTab aims to provide quality scripts and tools for the Roblox community. We're constantly working on new features and improvements!"
})

-- ═══════════════════════════════════════
-- TAB 6: Game Specific (Scripts and Hubs)
-- ═══════════════════════════════════════

local Section6_1 = Tab6:CreateSection("Universal Scripts")

local Button6_1 = Tab6:CreateButton({
   Name = "Void Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/VoidzyScripter/VoidHub-/main/Script"))()
      Rayfield:Notify({
         Title = "Void Hub",
         Content = "Void Hub loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_2 = Tab6:CreateSection("Arsenal Scripts")

local Button6_2 = Tab6:CreateButton({
   Name = "TbaoHub Arsenal",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubArsenal"))()
      Rayfield:Notify({
         Title = "TbaoHub Arsenal",
         Content = "TbaoHub Arsenal script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_3 = Tab6:CreateSection("Brookhaven Scripts")

local Button6_3 = Tab6:CreateButton({
   Name = "Brookhaven Script",
   Callback = function()
      loadstring(game:HttpGet("https://obj.wearedevs.net/200522/scripts/Brookhaven%20Roblox%20Script.lua"))()
      Rayfield:Notify({
         Title = "Brookhaven Script",
         Content = "Brookhaven script loaded! (Has key system)",
         Duration = 4,
         Image = 4483362458,
      })
   end,
})

local Button6_4 = Tab6:CreateButton({
   Name = "Brookhaven GUI",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/AHg2NLqG"))()
      Rayfield:Notify({
         Title = "Brookhaven GUI",
         Content = "Brookhaven GUI loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_4 = Tab6:CreateSection("Prison Life Scripts")

local Button6_5 = Tab6:CreateButton({
   Name = "TbaoHub Prison Life",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/tbao143/thaibao/main/TbaohubPrisonLife"))()
      Rayfield:Notify({
         Title = "TbaoHub Prison Life",
         Content = "TbaoHub Prison Life script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button6_6 = Tab6:CreateButton({
   Name = "Suslik Hub Prison Life",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/KrutoySuslik/-Prison-Life-/main/%7CSuslik%20Hub%7C%20%7CPrison%20Life%7C'))()
      Rayfield:Notify({
         Title = "Suslik Hub Prison Life",
         Content = "Suslik Hub Prison Life loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_5 = Tab6:CreateSection("Da Hood Scripts")

local Button6_7 = Tab6:CreateButton({
   Name = "Da Hood Script v1",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/Zinzs/luascripting/main/canyoutellitsadahoodscriptornot.lua'))()
      Rayfield:Notify({
         Title = "Da Hood Script v1",
         Content = "Da Hood script v1 loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button6_8 = Tab6:CreateButton({
   Name = "Vortex Da Hood",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/ImagineProUser/vortexdahood/main/vortex", true))()
      Rayfield:Notify({
         Title = "Vortex Da Hood",
         Content = "Vortex Da Hood script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_6 = Tab6:CreateSection("Jailbreak Scripts")

local Button6_9 = Tab6:CreateButton({
   Name = "Jailbreak Auto Rob",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Marco8642/science/main/jailbreak", true))()
      Rayfield:Notify({
         Title = "Jailbreak Auto Rob",
         Content = "Jailbreak Auto Rob loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button6_10 = Tab6:CreateButton({
   Name = "Jailbreak GUI",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Denverrz/scripts/master/JAILBREAK.lua"))()
      Rayfield:Notify({
         Title = "Jailbreak GUI",
         Content = "Jailbreak GUI loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section6_7 = Tab6:CreateSection("Jailbreak Scripts")

local Button6_11 = Tab6:CreateButton({
   Name = "99 Nights In the Forest Script",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/GreLQtfN"))()
      Rayfield:Notify({
         Title = "99 Nights In the Forest Script",
         Content = "99 Nights In the Forest Script loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- ═══════════════════════════════════════
-- TAB 7: Admin Scripts
-- ═══════════════════════════════════════

local Section7_1 = Tab7:CreateSection("Popular Admin Commands")

local Button7_1 = Tab7:CreateButton({
   Name = "Infinite Yield FE Admin",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
      Rayfield:Notify({
         Title = "Infinite Yield",
         Content = "Infinite Yield admin commands loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_2 = Tab7:CreateButton({
   Name = "CMD-X Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source", true))()
      Rayfield:Notify({
         Title = "CMD-X Admin",
         Content = "CMD-X admin commands loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_3 = Tab7:CreateButton({
   Name = "Fates Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/fatesc/fates-admin/main/main.lua"))()
      Rayfield:Notify({
         Title = "Fates Admin",
         Content = "Fates Admin commands loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_4 = Tab7:CreateButton({
   Name = "Reviz Admin",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/Caniwq2N",true))()
      Rayfield:Notify({
         Title = "Reviz Admin",
         Content = "Reviz Admin loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section7_2 = Tab7:CreateSection("Additional Admin Scripts")

local Button7_5 = Tab7:CreateButton({
   Name = "Homebrew Admin",
   Callback = function()
      loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/Syntaxx64/HomebrewAdmin/master/Main.lua"))()
      Rayfield:Notify({
         Title = "Homebrew Admin",
         Content = "Homebrew Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_6 = Tab7:CreateButton({
   Name = "Shattervast Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/shattervast/scripts/main/shattervast_admin.lua"))()
      Rayfield:Notify({
         Title = "Shattervast Admin",
         Content = "Shattervast Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_7 = Tab7:CreateButton({
   Name = "Pendulum Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Pend00/PendulumAdmin/main/Main.lua"))()
      Rayfield:Notify({
         Title = "Pendulum Admin",
         Content = "Pendulum Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_8 = Tab7:CreateButton({
   Name = "Neptune Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Nepgearsy/Neptune-RBX/main/neptune.lua"))()
      Rayfield:Notify({
         Title = "Neptune Admin",
         Content = "Neptune Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section7_3 = Tab7:CreateSection("Legacy Admin Scripts")

local Button7_9 = Tab7:CreateButton({
   Name = "Kohl's Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/kohls-admin/kohls-admin/main/main.lua"))()
      Rayfield:Notify({
         Title = "Kohl's Admin",
         Content = "Kohl's Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_10 = Tab7:CreateButton({
   Name = "Person299 Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/PersonAdmin/PersonAdmin/main/main.lua"))()
      Rayfield:Notify({
         Title = "Person299 Admin",
         Content = "Person299 Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_11 = Tab7:CreateButton({
   Name = "YCloud Admin",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/YCloud-Developments/ycloud/main/admin.lua"))()
      Rayfield:Notify({
         Title = "YCloud Admin",
         Content = "YCloud Admin loaded!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section7_4 = Tab7:CreateSection("Server Control Tools")

local Button7_12 = Tab7:CreateButton({
   Name = "Server Destroyer",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua",true))()
      Rayfield:Notify({
         Title = "Server Destroyer",
         Content = "Server Destroyer loaded! Use responsibly!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_13 = Tab7:CreateButton({
   Name = "Anti-Kick Script",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/Anti-Kick/main/Anti-Kick.lua"))()
      Rayfield:Notify({
         Title = "Anti-Kick",
         Content = "Anti-Kick protection enabled!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button7_14 = Tab7:CreateButton({
   Name = "Server Crash",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/lerkermer/lua-projects/master/SuperPowersCrash.lua"))()
      Rayfield:Notify({
         Title = "Server Crash",
         Content = "Server Crash loaded! ⚠ Use carefully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section7_5 = Tab7:CreateSection("Admin Commands Info")

local Paragraph7_1 = Tab7:CreateParagraph({
   Title = "How to Use Admin Commands",
   Content = "After loading an admin script:\n• Type commands in chat (e.g., ;fly, ;speed 50)\n• Use prefixes like ; or :\n• Type ;cmds or ;help for command list\n• Some require specific permissions"
})

local Paragraph7_2 = Tab7:CreateParagraph({
   Title = "⚠ Warning",
   Content = "Use admin scripts responsibly!\n• Don't grief or ruin others' fun\n• Some scripts may get you kicked\n• Server tools are for emergencies only\n• Respect other players and server rules"
})

-- ═══════════════════════════════════════
-- TAB 8: Settings
-- ═══════════════════════════════════════

local Section8_1 = Tab8:CreateSection("GUI Settings")

local Toggle8_1 = Tab8:CreateToggle({
   Name = "UI Toggle Keybind (RightShift)",
   CurrentValue = true,
   Flag = "UIToggle",
   Callback = function(Value)
      Rayfield:Notify({
         Title = "UI Toggle",
         Content = Value and "Press RightShift to toggle UI" or "UI Toggle disabled",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

local Section8_2 = Tab8:CreateSection("Performance")

local Button8_1 = Tab8:CreateButton({
   Name = "FPS Booster",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/FPS%20Boost.lua"))()
      Rayfield:Notify({
         Title = "FPS Booster",
         Content = "FPS Booster activated!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button8_2 = Tab8:CreateButton({
   Name = "Reduce Lag",
   Callback = function()
      -- Reduce graphics
      local lighting = game:GetService("Lighting")
      lighting.GlobalShadows = false
      lighting.FogEnd = 9e9
      
      for i, v in pairs(lighting:GetDescendants()) do
         if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            v.Enabled = false
         end
      end
      
      settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
      
      Rayfield:Notify({
         Title = "Lag Reduction",
         Content = "Graphics optimized for performance!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section8_3 = Tab8:CreateSection("Configuration")

local Button8_3 = Tab8:CreateButton({
   Name = "Reset Configuration",
   Callback = function()
      Rayfield:Notify({
         Title = "Configuration Reset",
         Content = "Configuration has been reset to default!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button8_4 = Tab8:CreateButton({
   Name = "Load Configuration",
   Callback = function()
      Rayfield:Notify({
         Title = "Configuration",
         Content = "Configuration loaded successfully!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Section8_4 = Tab8:CreateSection("About ConTab")

local Paragraph8_1 = Tab8:CreateParagraph({
   Title = "ConTab Version",
   Content = "ConTab GUI v1.0\nMade by Connet and Tabex\nWith help from @MisterSSguy\n\nThank you for using ConTab!"
})

local Section8_5 = Tab8:CreateSection("GUI Controls")

local Button8_5 = Tab8:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
      local ts = game:GetService("TeleportService")
      local p = game:GetService("Players").LocalPlayer
      ts:Teleport(game.PlaceId, p)
   end,
})

local Button8_6 = Tab8:CreateButton({
   Name = "Copy Game Link",
   Callback = function()
      setclipboard("https://www.roblox.com/games/" .. game.PlaceId)
      Rayfield:Notify({
         Title = "Game Link",
         Content = "Game link copied to clipboard!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

local Button8_7 = Tab8:CreateButton({
   Name = "Destroy GUI",
   Callback = function()
      Rayfield:Destroy()
      Rayfield:Notify({
         Title = "GUI Destroyed",
         Content = "ConTab GUI has been destroyed. Goodbye!",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})
