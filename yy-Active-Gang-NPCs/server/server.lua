QBCore = exports['qb-core']:GetCoreObject()

-- Get player job from server
QBCore.Functions.CreateCallback('npc-behavior:server:GetPlayerJob', function(source, cb)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player then
        cb(Player.PlayerData.job)
    else
        cb(nil)
    end
end)

-- Validate if a job is hostile
QBCore.Functions.CreateCallback('npc-behavior:server:IsHostileJob', function(source, cb, jobName)
    local isHostile = false
    for _, job in pairs(Config.HostileJobs) do
        if jobName == job then
            isHostile = true
            break
        end
    end
    cb(isHostile)
end)

-- Event when player job changes
RegisterNetEvent('QBCore:Server:OnJobUpdate', function(source, newJob)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player then
        -- You can add additional logic here when job changes
        if Config.Debug then
            print("Player " .. Player.PlayerData.name .. " job changed to: " .. newJob.name)
        end
    end
end)

-- Get all hostile jobs (for client validation)
QBCore.Functions.CreateCallback('npc-behavior:server:GetHostileJobs', function(source, cb)
    cb(Config.HostileJobs)
end)

