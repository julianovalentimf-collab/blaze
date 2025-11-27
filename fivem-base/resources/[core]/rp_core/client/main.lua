local hasOxLib = GetResourceState('ox_lib') == 'started'
local statusTick = (Config.StatusTick or 60) * 1000
local playerReady = false

local function notify(message, notifType)
    if hasOxLib and lib and lib.notify then
        lib.notify({
            title = 'RP Core',
            description = message,
            type = notifType or 'inform'
        })
    else
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(message)
        EndTextCommandThefeedPostTicker(false, false)
    end
end

RegisterNetEvent('rp_core:notify', function(payload)
    notify(payload.message or 'Notificação', payload.type)
end)

AddEventHandler('playerSpawned', function()
    if playerReady then return end
    playerReady = true
    TriggerServerEvent('rp_core:playerReady')
end)

RegisterNetEvent('rp_core:client:forceRespawn', function(spawnKey)
    TriggerEvent('rp_core:requestSpawn', spawnKey)
end)

RegisterNetEvent('rp_core:requestSpawn', function(spawnKey)
    local spawns = Config.Spawns or {}
    local data = spawns[spawnKey] or spawns.default
    if not data then
        notify('Nenhum ponto de spawn configurado.', 'error')
        return
    end
    TriggerEvent('rp_core:spawnPlayer', { spawn = data })
end)

RegisterNetEvent('rp_core:client:syncProfile', function(profile)
    LocalPlayer.state:set('rpProfile', profile, true)
end)

RegisterNetEvent('rp_core:client:deleteVehicle', function()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)

    if veh == 0 then
        veh = GetVehiclePedIsIn(ped, true)
    end

    if veh == 0 then
        local coords = GetEntityCoords(ped)
        veh = GetClosestVehicle(coords.x, coords.y, coords.z, 5.0, 0, 70)
    end

    if veh ~= 0 then
        SetVehicleHasBeenOwnedByPlayer(veh, false)
        SetEntityAsMissionEntity(veh, true, true)
        DeleteVehicle(veh)
    end
end)

CreateThread(function()
    while true do
        Wait(statusTick)
        if playerReady then
            TriggerServerEvent('rp_core:syncStatus')
        end
    end
end)
