local PlayerRegistry = {}
RPCore = RPCore or {}
RPCore.Version = Config.Version

local function log(message)
    print(('[RP_CORE] %s'):format(message))
end

local function getIdentifier(src, prefix)
    prefix = prefix or 'license'
    for _, identifier in ipairs(GetPlayerIdentifiers(src)) do
        if identifier:find(prefix .. ':', 1, true) then
            return identifier
        end
    end
    return nil
end

local function ensureWhitelist(identifier)
    if not Config.UseWhitelist then
        return true
    end

    local allowed = MySQL.scalar.await('SELECT allow FROM whitelist WHERE identifier = ?', { identifier })
    return allowed == 1
end

local function ensureProfile(identifier, identifiers, playerName)
    local row = MySQL.single.await('SELECT * FROM players WHERE identifier = ?', { identifier })
    if row then
        return row
    end

    local payload = {
        identifier,
        identifiers.license2,
        identifiers.discord,
        playerName,
        Config.DefaultCash,
        Config.DefaultBank,
        Config.DefaultJob.name,
        Config.DefaultJob.grade,
        'user'
    }

    local insertQuery = [[
        INSERT INTO players (identifier, license, discord, name, cash, bank, job, job_grade, group_name)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    ]]

    MySQL.insert.await(insertQuery, payload)
    log(('Perfil criado para %s'):format(identifier))

    return MySQL.single.await('SELECT * FROM players WHERE identifier = ?', { identifier })
end

local function buildIdentifiers(src)
    return {
        license = getIdentifier(src, 'license'),
        license2 = getIdentifier(src, 'license2'),
        rockstar = getIdentifier(src, 'live'),
        discord = getIdentifier(src, 'discord'),
        fivem = getIdentifier(src, 'fivem')
    }
end

local function registerPlayer(src, profile)
    PlayerRegistry[src] = profile
end

local function removePlayer(src)
    PlayerRegistry[src] = nil
end

AddEventHandler('playerConnecting', function(playerName, setKickReason, deferrals)
    local src = source
    deferrals.defer()
    deferrals.update(_L('connecting'))

    local identifiers = buildIdentifiers(src)
    local primary = identifiers.license or identifiers.fivem

    if not primary then
        deferrals.done(_L('missing_identifier'))
        return
    end

    if not ensureWhitelist(primary) then
        deferrals.done(_L('not_whitelisted'))
        return
    end

    local profile = ensureProfile(primary, identifiers, playerName)
    registerPlayer(src, profile)

    deferrals.done()
end)

RegisterNetEvent('rp_core:playerReady', function()
    local src = source
    local profile = PlayerRegistry[src]

    if not profile then
        log(('Perfil não encontrado para %s'):format(src))
        DropPlayer(src, 'Erro interno: perfil não carregado')
        return
    end

    profile.name = GetPlayerName(src)

    TriggerClientEvent('rp_core:client:syncProfile', src, profile)
    TriggerClientEvent('rp_core:spawnPlayer', src, { spawn = Config.Spawns.default })
    TriggerClientEvent('rp_core:notify', src, {
        message = _L('welcome_back', profile.name or 'cidadão'),
        type = 'success'
    })
end)

RegisterNetEvent('rp_core:syncStatus', function()
    local src = source
    local profile = PlayerRegistry[src]
    if not profile then return end

    profile.updated_at = os.time()
end)

RegisterNetEvent('rp_core:spawnComplete', function()
    local src = source
    log(('Jogador %s finalizou spawn.'):format(src))
end)

AddEventHandler('playerDropped', function()
    local src = source
    removePlayer(src)
end)

function RPCore.IsAdmin(src)
    local profile = PlayerRegistry[src]
    if not profile then return false end
    return Config.AdminGroups[profile.group_name or 'user'] == true
end

function RPCore.GetPlayerProfile(src)
    if not src then return nil end
    return PlayerRegistry[src]
end

function RPCore.GetPlayers()
    return PlayerRegistry
end

function RPCore.Notify(src, message, notifType)
    TriggerClientEvent('rp_core:notify', src, {
        message = message,
        type = notifType
    })
end

exports('IsAdmin', function(src)
    return RPCore.IsAdmin(src)
end)

exports('GetPlayerProfile', function(src)
    return RPCore.GetPlayerProfile(src)
end)

exports('GetPlayers', function()
    return RPCore.GetPlayers()
end)
