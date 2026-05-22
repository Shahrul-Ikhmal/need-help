local QBCore = exports['qb-core']:GetCoreObject()
local scoreboardOpen = false

-- Single command that switches between open and closed states
RegisterCommand('toggleScoreboardNew', function()
    if not scoreboardOpen then
        -- Action: OPEN
        QBCore.Functions.TriggerCallback('qb-scoreboard:server:GetActivity', function(data)
            SendNUIMessage({
                action = "open",
                players = data.totalPlayers,
                maxPlayers = GetConvarInt('sv_maxclients', 48),
                ping = data.playerPing,
                id = GetPlayerServerId(PlayerId()),
                jobs = data.jobCounts,
                playersList = data.playersList
            })
            scoreboardOpen = true
            SetNuiFocus(true, false)      -- Keeps mouse active
            SetNuiFocusKeepInput(true)    -- Keeps camera/character movement active
        end)
    else
        -- Action: CLOSE
        SendNUIMessage({ action = "close" })
        scoreboardOpen = false
        SetNuiFocus(false, false)
        SetNuiFocusKeepInput(false)
    end
end, false)

-- Register the HOME key to fire the toggle switch command
RegisterKeyMapping('toggleScoreboardNew', 'Toggle Server Scoreboard', 'keyboard', 'HOME')

-- Keeps support for clicking ESC key just in case
RegisterNUICallback('closeScoreboard', function(_, cb)
    scoreboardOpen = false
    SetNuiFocus(false, false)
    SetNuiFocusKeepInput(false)
    cb('ok')
end)
