local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateCallback('qb-scoreboard:server:GetActivity', function(source, cb)
    local players = QBCore.Functions.GetPlayers()
    local totalPlayers = #players
    local playerPing = GetPlayerPing(source)
    if playerPing == -1 or playerPing == 0 then playerPing = 5 end -- Localhost ping normalization
    
    local jobCounts = { police = 0, ambulance = 0, mechanic = 0, cardealer = 0 }
    local connectedPlayersList = {} 

    -- Process all found players
    for _, v in pairs(players) do
        local Player = QBCore.Functions.GetPlayer(v)
        if Player then
            -- Track job totals
            local jobName = Player.PlayerData.job.name
            if jobCounts[jobName] ~= nil and Player.PlayerData.job.onduty then
                jobCounts[jobName] = jobCounts[jobName] + 1
            end

            -- Gather name details
            local firstName = Player.PlayerData.charinfo.firstname or "Local"
            local lastName = Player.PlayerData.charinfo.lastname or "Tester"
            local pPing = GetPlayerPing(v)
            if pPing == -1 or pPing == 0 then pPing = 5 end

            table.insert(connectedPlayersList, {
                id = v,
                name = firstName .. " " .. lastName,
                ping = pPing
            })
        end
    end

    -- LOCAL SERVER WORKAROUND: If table returns completely empty but you are online
    if #connectedPlayersList == 0 then
        local SelfPlayer = QBCore.Functions.GetPlayer(source)
        if SelfPlayer then
            table.insert(connectedPlayersList, {
                id = source,
                name = (SelfPlayer.PlayerData.charinfo.firstname .. " " .. SelfPlayer.PlayerData.charinfo.lastname) or "Local Tester",
                ping = playerPing
            })
            totalPlayers = 1
        end
    end

    cb({
        totalPlayers = totalPlayers,
        playerPing = playerPing,
        jobCounts = jobCounts,
        playersList = connectedPlayersList -- Guaranteed to have at least your own data now!
    })
end)
