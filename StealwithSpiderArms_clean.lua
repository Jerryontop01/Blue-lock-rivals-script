local coreGui = game:GetService("CoreGui")
local runService = game:GetService("RunService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local players = game:GetService("Players")
local proximityPromptService = game:GetService("ProximityPromptService")

if coreGui:FindFirstChild("ToraScript") then
  coreGui.ToraScript:Destroy()
end

local librarynew = loadstring(game:HttpGet(
  "https://raw.githubusercontent.com/Jerryontop01/Blue-lock-rivals-script/refs/heads/main/librarynew.txt
  ))()

local window = librarynew:CreateWindow("Steal Spider Arms")

task.spawn(function()
  local v1 = tick()

  while task.wait() do
    if tick() - v1 >= 1 then
      v1 = tick()
    end
  end
end)

local localPlayer = players.LocalPlayer
local v2 = "Meadow"
local v3 = "Best Rarity"

_G.Steal = false
_G.Place = false

local v4 = false

local v5 = {
  Basic = 1,
  Rare = 2,
  Epic = 3,
  Legendary = 4,
  Mythic = 5,
  Abyssal = 6,
  Astral = 7,
}

local v6 = {
  Meadow = "Chicken",
  Jungle = "Frog",
  Desert = "Scorpion",
  Swamp = "Crocodile",
  Cave = "Spider",
  Tundra = "Mammoth",
  Canyon = "Rex",
  Beach = "Whale",
  Ocean = "Kraken",
  Void = "Dragon",
  Volcano = "Ogre",
  Sky = "Guardian",
  Cosmos = "Titan",
  Candy = "Santa",
}

local function f1()
  local map = workspace:FindFirstChild("Map")
  local floor = map and map:FindFirstChild("Floor")
  local safeZoneLineTop = floor and floor:FindFirstChild("SafeZoneLine_Top")

  if safeZoneLineTop then
    return safeZoneLineTop.CFrame * CFrame.new(0, 5, 10)
  end

  return nil
end

local function f2(p1)
  if p1:IsA("Model") then
    local getExtentsSize = p1:GetExtentsSize()
    return getExtentsSize.X * getExtentsSize.Y * getExtentsSize.Z
  end

  if p1:IsA("BasePart") then
    local size = p1.Size
    return size.X * size.Y * size.Z
  end

  return 0
end

local v7 = false

local function f3()
  local carriedEggs = workspace:FindFirstChild("CarriedEggs")

  if not carriedEggs then
    return nil
  else
    local findFirstChild = carriedEggs:FindFirstChild(tostring(localPlayer.UserId))

    if not findFirstChild then
      return nil
    end

    return findFirstChild:FindFirstChildOfClass("Model")
  end
end

local v8 = {}
local connect = nil
local connect2

local function f4()
  local f5

  if v7 then
    return
  else
    v7 = true
    local character = localPlayer.Character

    if not character then
      return
    end

    function f5(p2)
      if not p2:IsA("BasePart") then
        return
      end

      if v8[p2] == nil then
        v8[p2] = p2.CanCollide
      end

      p2.CanCollide = false
    end

    for index, value in ipairs(character:GetDescendants()) do
      f5(value)
    end

    connect = character.DescendantAdded:Connect(function(descendant)
      if v7 then
        f5(descendant)
      end
    end)

    connect2 = runService.Stepped:Connect(function()
      if not v7 then
        return
      end

      for key in pairs(v8) do
        if key and key.Parent then
          key.CanCollide = false
        end
      end
    end)

    return
  end
end

local function f6(p3)
  local rarity = p3:GetAttribute("Rarity") or p3:GetAttribute("Rank")

  if typeof(rarity) == "string" then
    return v5[rarity] or 0
  end

  if typeof(rarity) == "number" then
    return rarity
  end

  return tonumber(p3.Name:match("(%d+)$")) or 0
end

local function f7(p4)
  return p4:FindFirstChildWhichIsA("ProximityPrompt", true)
end

local function f8(p5)
  if p5:IsA("BasePart") then
    return p5
  end

  if p5:IsA("Model") then
    return p5.PrimaryPart or p5:FindFirstChildWhichIsA("BasePart", true)
  end

  return p5:FindFirstChildWhichIsA("BasePart", true)
end

local function f9()
  v7 = false

  if connect2 then
    connect2:Disconnect()
    connect2 = nil
  end

  if connect then
    connect:Disconnect()
    connect = nil
  end

  for key2, value2 in pairs(v8) do
    if key2 and key2.Parent then
      key2.CanCollide = value2
    end
  end

  table.clear(v8)
end

local function f10()
  local map2 = workspace:FindFirstChild("Map")
  local bases = map2 and map2:FindFirstChild("Bases")
  local plot = localPlayer:GetAttribute("Plot")

  if not bases or not plot then
    return nil
  else
    local findFirstChild2 = bases:FindFirstChild("Base" .. tostring(plot))

    if not findFirstChild2 then
      return nil
    else
      local v9 = findFirstChild2:FindFirstChild("Spawn")
      local v10 = not v9
      local fence = findFirstChild2:FindFirstChild("Fence")

      if v10 or not fence then
        return nil
      end

      return v9.CFrame * CFrame.new(0, 5, -10), fence
    end
  end
end

local f11

local function f12()
  local v11 = f11()
  return v11 and v11.Visible == true
end

function f11()
  local playerGui = localPlayer:FindFirstChild("PlayerGui")
  local runHUD = playerGui and playerGui:FindFirstChild("RunHUD")
  local bottom = runHUD and runHUD:FindFirstChild("Bottom")
  return bottom and bottom:FindFirstChild("Drop")
end

local function f13()
  return f3() ~= nil
end

local f14

local function f15(p6, p7)
  local character2 = localPlayer.Character
  local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart then
    return false
  end

  f4()
  local v12 = false
  local v13 = false
  local connect3 = nil

  local f16

  function f16()
    if v12 then
      return
    end

    v12 = true

    if connect3 then
      connect3:Disconnect()
      connect3 = nil
    end

    f9()
  end

  connect3 = runService.Heartbeat:Connect(function(delta)
    if not _G.Steal or not humanoidRootPart.Parent then
      f16()
      return
    elseif p7 and not p7(humanoidRootPart) then
      f16()
      return
    else
      local magnitude = (p6.Position - humanoidRootPart.Position).Magnitude

      if magnitude < 0.5 then
        humanoidRootPart.CFrame = p6 * CFrame.new(0, 5, 0)
        v13 = true
        f16()
        return
      else
        local v14 = f14()

        humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

        humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(p6, math.min(
          v14 * delta / magnitude, 1
        ))

        return
      end
    end
  end)

  while not v12 do
    task.wait()
  end

  return v13
end

function f14()
  local v15 = require(replicatedStorage:WaitForChild("SpiderArms"):WaitForChild("Config"))
  local strength = localPlayer:GetAttribute("Strength")
  local v16 = math.log10(math.max(strength or 1, 1))
  local v17 = math.log10(v15.SpeedMaxStrength)
  local v18 = math.clamp(v16 / v17, 0, 1)

  return v15.WalkSpeed
    * (v15.SpeedAtZero + (v15.SpeedAtMax - v15.SpeedAtZero) * v18 ^ v15.SpeedCurve) * 1.7
end

local function f17()
  local v19 = workspace
  local v20 = workspace
  local v21 = { v19:FindFirstChild("Eggs"), v20:FindFirstChild("EggsGlow") }
  local v22 = v6[v2]

  if not v22 then
    return nil
  else
    local v23 = nil
    local v24 = -1

    for index2, value3 in ipairs(v21) do
      if value3 then
        for index3, value4 in ipairs(value3:GetChildren()) do
          if value4:GetAttribute("Creature") == v22 then
            local v25 = nil

            if v3 == "Best Rarity" then
              v25 = f6(value4)
            elseif v3 == "Best Size" then
              v25 = f2(value4)
            end

            if v25 and v25 > v24 then
              v24 = v25
              v23 = value4
            end
          end
        end
      end
    end

    return v23
  end
end

local f18

local function f19()
  if not _G.Place or _G.Steal then
    return
  end

  if f13() then
    f18()
  end
end

local function f20()
  local v26

  if f12() then
    v26 = f1()

    if not v26 then
      return
    end

    if not f15(v26, function(p8)
      if not _G.Steal then
        return false
      end

      if f12() then
        return true
      end

      return (p8.Position - v26.Position).Magnitude < 8
    end) or not _G.Steal then
      return
    end

    if _G.Place then
      local v27 = f10()

      if v27 then
        if f15(v27, function() return _G.Steal end) and _G.Steal then
          f18()
          task.wait(0.5)
        end
      end
    else
      replicatedStorage.PetGame.Remotes.Action:FireServer("PutEggs")
    end

    return
  else
    local v28 = f17()

    if not v28 then
      return
    else
      local v29 = f8(v28)
      local v30 = not v29
      local v31 = f7(v28)

      if v30 or not v31 then
        return
      end

      if f15(v29.CFrame, function() return _G.Steal and not f12() end) and _G.Steal
        and not f12() then
        if v31.Parent then
          replicatedStorage.PetGame.Remotes.Action:FireServer("PutEggs")
          fireproximityprompt(v31)
          local v32 = os.clock()

          while _G.Steal and not f12() and not f13() do
            if os.clock() - v32 > 5 then
              break
            end

            task.wait(0.1)
          end
        end
      end

      return
    end
  end
end

function f18()
  if not _G.Place then
    return false
  elseif not f13() then
    return false
  else
    local v33, v34 = f10()

    if not v34 then
      return false
    end

    replicatedStorage.EggDrop:FireServer("Plant", v34:GetPivot().Position)
    return true
  end
end

local function f21()
  if v4 then
    return
  end

  v4 = true

  task.spawn(function()
    while _G.Steal or _G.Place do
      if _G.Steal then
        f20()
      elseif _G.Place then
        f19()
      end

      task.wait(0.25)
    end

    f9()
    v4 = false
  end)
end

window:AddList({
  text = "Select Biome",
  flag = "SelectBiome",
  value = "Meadow",
  values = {
    "Meadow", "Jungle", "Desert", "Swamp", "Cave", "Tundra", "Canyon", "Beach", "Ocean", "Void",
    "Volcano", "Sky", "Cosmos", "Candy",
  },
  callback = function(p9) v2 = p9 end,
})

window:AddList({
  text = "Select Priority",
  flag = "SelectPriority",
  value = "Best Rarity",
  values = { "Best Rarity", "Best Size" },
  callback = function(p10) v3 = p10 end,
})

window:AddToggle({
  text = "Auto Steal",
  flag = "AutoSteal",
  state = false,
  callback = function(p11)
    _G.Steal = p11

    if p11 then
      f21()
    elseif not _G.Place then
      f9()
    end
  end,
})

window:AddToggle({
  text = "Auto Place",
  flag = "AutoPlace",
  state = false,
  callback = function(p12)
    _G.Place = p12

    if p12 then
      f21()
    elseif not _G.Steal then
      f9()
    end
  end,
})

window:AddToggle({
  text = "Auto Hatch",
  flag = "toggle",
  state = false,
  callback = function(p13)
    _G.Hatch = p13
    print("Hatch: ", p13)

    if p13 then
      Hatch()
    end
  end,
})

function Hatch()
  spawn(function()
    _G.Hatch = true

    while _G.Hatch do
      wait()

      pcall(function()
        local localPlayer2 = players.LocalPlayer

        for key3, value5 in pairs(workspace.Map.Bases["Base" .. localPlayer2:GetAttribute("Plot")].GrowingEggs:GetChildren()) do
          local v35 = tonumber(value5.Name)
          replicatedStorage.PetGame.Remotes.Action:FireServer(unpack({ [1] = "Hatch", [2] = v35 }))
          wait(1)
        end

        wait(2)
      end)
    end
  end)
end

window:AddToggle({
  text = "Equip Best",
  flag = "toggle",
  state = false,
  callback = function(p14)
    _G.Equip = p14
    print("Equip: ", p14)

    if p14 then
      Equip()
    end
  end,
})

function Equip()
  spawn(function()
    _G.Equip = true

    while _G.Equip do
      wait()

      pcall(function()
        replicatedStorage.PetGame.Remotes.Action:FireServer("EquipBest")
        wait(4)
      end)
    end
  end)
end

window:AddToggle({
  text = "Upgrade All",
  flag = "toggle",
  state = false,
  callback = function(p15)
    _G.Upgrade = p15
    print("Upgrade: ", p15)

    if p15 then
      Upgrade()
    end
  end,
})

function Upgrade()
  spawn(function()
    _G.Upgrade = true

    while _G.Upgrade do
      wait()

      pcall(function()
        replicatedStorage.Bases.Remotes.UpgradeSmasher:FireServer()
        replicatedStorage.Bases.Remotes.Upgrade:FireServer()
        replicatedStorage.Bases.Remotes.UpgradeTrainer:FireServer()

        local localPlayer3 = players.LocalPlayer
        local stomp = replicatedStorage:WaitForChild("SpiderArms"):WaitForChild("Stomp")
        local v36 = require(replicatedStorage.SpiderArms:WaitForChild("Stomps"))
        local stomp2 = localPlayer3:GetAttribute("Stomp")
        local v37

        for index4, value6 in ipairs(v36.List) do
          if value6.id == stomp2 then
            v37 = v36.List[index4 + 1]
            break
          end
        end

        if not v37 then
          return
        end

        stomp:FireServer("Buy", v37.id)
        task.wait(0.5)
        stomp:FireServer("Equip", v37.id)
        wait(1)
      end)
    end
  end)
end

window:AddLabel({ text = "YouTube: Tora IsMe" })
librarynew:Init()

proximityPromptService.PromptButtonHoldBegan:Connect(function(player)
  fireproximityprompt(player)
end)
