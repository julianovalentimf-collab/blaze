local function applySpawn(spawnData)
    local ped = PlayerPedId()
    local coords = spawnData.coords
    local heading = spawnData.heading or 0.0

    DoScreenFadeOut(750)
    while not IsScreenFadedOut() do
        Wait(0)
    end

    RequestCollisionAtCoord(coords.x, coords.y, coords.z)
    SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false)
    SetEntityHeading(ped, heading)
    FreezeEntityPosition(ped, true)
    ShutdownLoadingScreenNui()
    Citizen.Wait(500)
    FreezeEntityPosition(ped, false)

    DoScreenFadeIn(1000)
end

RegisterNetEvent('rp_core:spawnPlayer', function(payload)
    local spawnData = payload and payload.spawn or Config.Spawns.default
    if not spawnData then
        TriggerEvent('chat:addMessage', {
            args = { '^1RP Core', 'Nenhum spawn configurado no Config.Spawns.' }
        })
        return
    end

    applySpawn(spawnData)
    TriggerServerEvent('rp_core:spawnComplete')
end)
