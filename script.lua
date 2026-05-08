local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Brainrot Admin Spawner",
    LoadingTitle = "Loading Systems...",
    LoadingSubtitle = "by Gemini",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false },
    KeySystem = false,
})

-- Veri Tabloları
local AllBrainrots = {"Reinito Sleighito", "La Ginger Sekolah", "La Secret Combinasion", "Spaghetti Tualetti", "La Casa Boo", "Los Spooky Combinasionas", "Meowl", "Strawberry Elephant", "La Vacca Saturno Saturnita", "Chimpanzini Spiderini", "Los Tralaleritos", "Las Tralaleritas", "Graipuss Medussi", "La Grande Combinasion", "Nuclearo Dinossauro", "Tortuginni Dragonfruitini", "Pot Hotspot", "Las Vaquitas Saturnitas", "Chicleteira Bicicleteira", "Coco Elefanto", "Girafa Celestre", "Gattatino Nyanino", "Matteo", "Tralalero Tralala", "Espresso Signora", "Odin Din Din Dun", "Statutino Libertino", "Trenostruzzo Turbo 3000", "Ballerino Lololo", "Trigoligre Frutonni", "Orcalero Orcala", "Los Crocodillitos", "Frigo Camelo", "Orangutini Ananassini", "Rhino Toasterino", "Bombardiro Crocodilo", "Bombombini Gusini", "Cavallo Virtuoso", "Gorillo Watermelondrillo", "Spioniro Golubiro", "Zibra Zubra Zibralini", "Tigrilini Watermelini", "Sigma Boy", "Sigma Girl", "Pi Pi Watermelon", "Burbaloni Loliloli", "Chimpanzini Bananini", "Ballerina Cappuccina", "Chef Crabracadabra", "Noobini Pizzanini", "Lirilì Larilà", "Tim Cheese", "Fluriflura", "Talpa Di Fero", "Svinina Bombardino", "Pipi Kiwi", "Pipi Corni", "Raccooni Jandelini", "BloxInformer"}
local AllTraits = {"None", "Fire", "Snowy", "Rain", "Strawberry", "Skibidi", "Nyan", "Spider"}
local AllMutations = {"None", "Gold", "Diamond", "Rainbow", "Lava", "Radioactive"}

-- Seçim Durumları
local SelectedBrainrot = AllBrainrots[1]
local SelectedTraits = {}
local SelectedMutations = {}

-- Workspace içerisinde düzen sağlamak için klasör
local SpawnContainer = workspace:FindFirstChild("SpawnedBrainrots") or Instance.new("Folder", workspace)
SpawnContainer.Name = "SpawnedBrainrots"

local MainTab = Window:CreateTab("Spawner", 4483362458)

--- UI Dropdowns ---

MainTab:CreateDropdown({
    Name = "Select Brainrot",
    Options = AllBrainrots,
    CurrentOption = {AllBrainrots[1]},
    MultipleOptions = false,
    Callback = function(Option)
        SelectedBrainrot = Option[1]
    end,
})

MainTab:CreateDropdown({
    Name = "Select Traits",
    Options = AllTraits,
    CurrentOption = {"None"},
    MultipleOptions = true,
    Callback = function(Options)
        SelectedTraits = Options
    end,
})

MainTab:CreateDropdown({
    Name = "Select Mutations",
    Options = AllMutations,
    CurrentOption = {"None"},
    MultipleOptions = true,
    Callback = function(Options)
        SelectedMutations = Options
    end,
})

--- Main Functions ---

MainTab:CreateSection("Control Panel")

MainTab:CreateButton({
    Name = "Spawn Entity",
    Callback = function()
        local brainrotFolder = game.ReplicatedStorage:FindFirstChild("Brainrots")
        
        if not brainrotFolder then
            Rayfield:Notify({Title = "Error", Content = "Folder 'Brainrots' not found in ReplicatedStorage!", Duration = 5})
            return
        end

        local model = brainrotFolder:FindFirstChild(SelectedBrainrot)
        if model and model:IsA("Model") then
            local clone = model:Clone()
            clone.Parent = SpawnContainer
            
            local character = game.Players.LocalPlayer.Character
            if character and character:FindFirstChild("HumanoidRootPart") then
                clone:SetPrimaryPartCFrame(character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -7))
            end

            local root = clone.PrimaryPart or clone:FindFirstChildWhichIsA("BasePart")

            -- Traits Logic
            if table.find(SelectedTraits, "Fire") then
                Instance.new("Fire", root)
            end
            if table.find(SelectedTraits, "Snowy") then
                local p = Instance.new("ParticleEmitter", root)
                p.Texture = "rbxassetid://284205403"
                p.Rate = 20
            end

            -- Mutations Logic
            if table.find(SelectedMutations, "Gold") then
                root.Color = Color3.fromRGB(255, 215, 0)
                root.Material = Enum.Material.Metal
            end
            if table.find(SelectedMutations, "Rainbow") then
                task.spawn(function()
                    while clone.Parent do
                        root.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
                        task.wait()
                    end
                end)
            end

            Rayfield:Notify({Title = "Success", Content = SelectedBrainrot .. " has been summoned!", Duration = 3})
        else
            Rayfield:Notify({Title = "Error", Content = "Model not found!", Duration = 5})
        end
    end,
})

MainTab:CreateButton({
    Name = "Remove All Spawned",
    Callback = function()
        SpawnContainer:ClearAllChildren()
        Rayfield:Notify({Title = "Cleared", Content = "All entities removed from workspace.", Duration = 3})
    end,
})
