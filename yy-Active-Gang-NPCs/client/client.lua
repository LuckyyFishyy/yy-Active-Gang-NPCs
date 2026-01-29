QBCore = exports['qb-core']:GetCoreObject()

local PlayerData = {}
local aggressiveNPCs = {}

-- Initialize player data
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    PlayerData = QBCore.Functions.GetPlayerData()
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
    PlayerData.job = JobInfo
end)

-- Check if specific NPC is hostile to player's job
local function IsNPCHostileToJob(npcModel, playerJob)
    if not playerJob then 
        if Config.Debug then
            print("DEBUG: No player job found")
        end
        return false 
    end

    if Config.Debug then
        print("DEBUG: Checking NPC model: " .. npcModel .. " for player job: " .. playerJob)
    end

    -- Check specific NPC hostility first (FIXED)
    for modelName, hostileJobs in pairs(Config.SpecificNPCHostility) do
        if npcModel == GetHashKey(modelName) then
            for _, hostileJob in pairs(hostileJobs) do
                if playerJob == hostileJob then
                    if Config.Debug then
                        print("DEBUG: Player job matches specific hostility - returning true")
                    end
                    return true
                end
            end
            if Config.Debug then
                print("DEBUG: Player job doesn't match specific hostility - returning false")
            end
            return false -- Specific NPC but not hostile to this job
        end
    end

    -- Check general hostility, but only if player has a hostile job
    for _, hostileModel in pairs(Config.HostileNPCTypes) do
        if npcModel == GetHashKey(hostileModel) then
            for _, job in pairs(Config.HostileJobs) do
                if playerJob == job then
                    if Config.Debug then
                        print("DEBUG: Player job matches general hostility - returning true")
                    end
                    return true
                end
            end
            if Config.Debug then
                print("DEBUG: Player job doesn't match general hostility - continuing to check other models")
            end
        end
    end

    if Config.Debug then
        print("DEBUG: NPC is not in any hostile lists - returning false")
    end
    return false
end

-- Check if NPC model is hostile (general check)
local function IsHostileNPC(model)
    for _, hostileModel in pairs(Config.HostileNPCTypes) do
        if model == GetHashKey(hostileModel) then
            return true
        end
    end
    return false
end

-- Check if player is in restricted area
local function IsInRestrictedArea()
    local playerCoords = GetEntityCoords(PlayerPedId())
    
    -- Check if in restricted areas
    if #Config.RestrictedAreas > 0 then
        local inRestrictedArea = false
        for _, area in pairs(Config.RestrictedAreas) do
            local distance = #(playerCoords - vector3(area.x, area.y, area.z))
            if distance <= area.radius then
                inRestrictedArea = true
                break
            end
        end
        if not inRestrictedArea then return false end
    end
    
    -- Check if in excluded areas
    for _, area in pairs(Config.ExcludeAreas) do
        local distance = #(playerCoords - vector3(area.x, area.y, area.z))
        if distance <= area.radius then
            return false
        end
    end
    
    return true
end

-- Check if NPC is in a vehicle
local function IsNPCInVehicle(npc)
    return IsPedInAnyVehicle(npc, false)
end

-- Make NPC aggressive
local function GiveRandomWeaponToNPC(npc, npcModel)
    local weaponChances = Config.NPCWeaponChances and Config.NPCWeaponChances[npcModel]
    if not weaponChances then return end

    local roll = math.random(1, 100)
    local cumulative = 0
    for _, entry in ipairs(weaponChances) do
        cumulative = cumulative + entry.chance
        if roll <= cumulative then
            GiveWeaponToPed(npc, GetHashKey(entry.weapon), 255, false, true)
            return
        end
    end
    -- If roll is higher than total, NPC gets no weapon
end

local function MakeNPCAggressive(npc)
    if not DoesEntityExist(npc) then return end

    if Config.ExcludeNPCsInVehicles and IsNPCInVehicle(npc) then
        return
    end

    local npcModel = GetEntityModel(npc)
    local playerJob = PlayerData.job and PlayerData.job.name or nil

    if not IsNPCHostileToJob(npcModel, playerJob) then
        return
    end

    if aggressiveNPCs[npc] then return end

    local playerPed = PlayerPedId()
    local npcGroup = GetPedRelationshipGroupHash(npc)
    local playerGroup = GetPedRelationshipGroupHash(playerPed)
    SetRelationshipBetweenGroups(5, npcGroup, playerGroup) -- Hate
    SetRelationshipBetweenGroups(5, playerGroup, npcGroup)

    SetPedCombatAttributes(npc, 46, true)
    SetPedCombatAttributes(npc, 5, true)
    SetPedCombatAttributes(npc, 2, true)
    SetPedCombatAttributes(npc, 17, true)
    SetPedCombatAttributes(npc, 1424, true)

    SetPedFleeAttributes(npc, 0, false)
    SetBlockingOfNonTemporaryEvents(npc, true)

    GiveRandomWeaponToNPC(npc, npcModel)
    TaskCombatPed(npc, playerPed, 0, 16)

    aggressiveNPCs[npc] = GetGameTimer()

    if Config.Debug then
        print("Made NPC aggressive: " .. npcModel .. " (Job: " .. (playerJob or "None") .. ")")
    end
end

-- Main thread to check for nearby NPCs (NO HasHostileJob filter)
CreateThread(function()
    while true do
        local sleep = 1000

        if Config.Debug then
            print("DEBUG: Main thread running - IsInRestrictedArea: " .. tostring(IsInRestrictedArea()))
        end

        if IsInRestrictedArea() then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local npcs = GetGamePool('CPed')

            if Config.Debug then
                print("DEBUG: Found " .. #npcs .. " NPCs in pool")
            end

            for _, npc in pairs(npcs) do
                if DoesEntityExist(npc) and not IsPedAPlayer(npc) and not IsPedDeadOrDying(npc, true) then
                    if Config.ExcludeNPCsInVehicles and IsNPCInVehicle(npc) then
                        if Config.Debug then
                            print("DEBUG: Skipping NPC in vehicle")
                        end
                        goto continue
                    end

                    local npcCoords = GetEntityCoords(npc)
                    local distance = #(playerCoords - npcCoords)

                    if distance <= Config.DetectionDistance then
                        if Config.Debug then
                            print("DEBUG: NPC within detection distance, attempting to make aggressive")
                        end
                        MakeNPCAggressive(npc)
                        sleep = 100 -- Check more frequently when near NPCs
                    end
                end
                ::continue::
            end
        end

        Wait(sleep)
    end
end)

-- Clean up aggressive NPCs after duration
CreateThread(function()
    while true do
        Wait(5000) -- Check every 5 seconds

        local currentTime = GetGameTimer()
        for npc, startTime in pairs(aggressiveNPCs) do
            if not DoesEntityExist(npc) or currentTime - startTime > Config.AggressionDuration then
                aggressiveNPCs[npc] = nil
            end
        end
    end
end)

-- Debug command
if Config.Debug then
    RegisterCommand('npcdebug', function()
        print("Player Job: " .. (PlayerData.job and PlayerData.job.name or "None"))
        print("Has Hostile Job: " .. tostring(HasHostileJob()))
        print("In Restricted Area: " .. tostring(IsInRestrictedArea()))
        print("Aggressive NPCs: " .. #aggressiveNPCs)
        print("Exclude NPCs in Vehicles: " .. tostring(Config.ExcludeNPCsInVehicles))
    end, false)
end

math.randomseed(GetGameTimer())

