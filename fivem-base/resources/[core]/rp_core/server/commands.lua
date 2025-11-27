local function hasPermission(src)
    if src == 0 then
        return true
    end
    return RPCore.IsAdmin(src)
end

local function findPlayer(targetId)
    local id = tonumber(targetId)
    if not id then
        return nil, _L('player_not_found')
    end

    if not RPCore.GetPlayerProfile(id) then
        return nil, _L('player_not_found')
    end

    return id, nil
end

RegisterCommand('setjob', function(source, args)
    if not hasPermission(source) then
        RPCore.Notify(source, _L('no_permissions'), 'error')
        return
    end

    local targetId, err = findPlayer(args[1])
    if not targetId then
        RPCore.Notify(source, err, 'error')
        return
    end

    local job = args[2] or Config.DefaultJob.name
    local grade = args[3] or Config.DefaultJob.grade

    MySQL.update.await('UPDATE players SET job = ?, job_grade = ? WHERE identifier = ?', {
        job,
        grade,
        RPCore.GetPlayerProfile(targetId).identifier
    })

    local profile = RPCore.GetPlayerProfile(targetId)
    profile.job = job
    profile.job_grade = grade

    RPCore.Notify(source, _L('job_set', profile.name or targetId, job, grade), 'success')
    RPCore.Notify(targetId, _L('job_received', job, grade), 'inform')

    if Config.Webhooks.jobHistory and Config.Webhooks.jobHistory ~= '' then
        PerformHttpRequest(Config.Webhooks.jobHistory, function() end, 'POST', json.encode({
            content = _L('log_job', GetPlayerName(source) or 'console', profile.name or targetId, job, grade)
        }), { ['Content-Type'] = 'application/json' })
    end

    MySQL.insert.await('INSERT INTO job_history (player_identifier, job, grade, author_identifier) VALUES (?, ?, ?, ?)', {
        profile.identifier,
        job,
        grade,
        RPCore.GetPlayerProfile(source) and RPCore.GetPlayerProfile(source).identifier or 'console'
    })
end, false)

RegisterCommand('bill', function(source, args)
    if not hasPermission(source) then
        RPCore.Notify(source, _L('no_permissions'), 'error')
        return
    end

    local targetId, err = findPlayer(args[1])
    if not targetId then
        RPCore.Notify(source, err, 'error')
        return
    end

    local amount = tonumber(args[2]) or 0
    if amount <= 0 then
        RPCore.Notify(source, 'Valor inválido.', 'error')
        return
    end

    local reason = table.concat(args, ' ', 3)
    TriggerClientEvent('rp_core:notify', targetId, {
        message = _L('bill_received', amount),
        type = 'error'
    })

    RPCore.Notify(source, _L('bill_sent', GetPlayerName(targetId) or targetId, amount), 'success')

    -- Aqui você pode integrar com o seu sistema de multas/mecânica bancária
end, false)

RegisterCommand('dv', function(source)
    if not hasPermission(source) then
        RPCore.Notify(source, _L('no_permissions'), 'error')
        return
    end

    TriggerClientEvent('rp_core:client:deleteVehicle', source)
    RPCore.Notify(source, _L('vehicle_deleted'), 'inform')
end, false)
