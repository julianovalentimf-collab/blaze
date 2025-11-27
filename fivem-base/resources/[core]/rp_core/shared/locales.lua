Locales = {}

Locales["pt"] = {
    connecting = "Validando seus dados...",
    not_whitelisted = "Você ainda não está liberado na whitelist.",
    welcome_back = "Bem-vindo de volta, %s!",
    created_profile = "Perfil criado! Seja bem-vindo a cidade.",
    missing_identifier = "Não foi possível validar seu identificador. Reinicie o FiveM.",
    no_permissions = "Você não tem permissão para este comando.",
    job_set = "Você definiu %s como %s (%s).",
    job_received = "Seu emprego agora é %s (%s).",
    bill_sent = "Fatura enviada para %s no valor de $%s.",
    bill_received = "Você recebeu uma multa no valor de $%s.",
    vehicle_deleted = "Veículo removido.",
    player_not_found = "Jogador offline ou inválido.",
    log_job = "[RP_CORE] %s setou %s em %s (%s)."
}

Locales["en"] = {
    connecting = "Validating your data...",
    not_whitelisted = "You are not whitelisted yet.",
    welcome_back = "Welcome back, %s!",
    created_profile = "Character created. Welcome to the city!",
    missing_identifier = "Unable to validate your identifier. Please restart FiveM.",
    no_permissions = "You do not have permission for this command.",
    job_set = "You set %s as %s (%s).",
    job_received = "Your job is now %s (%s).",
    bill_sent = "Invoice sent to %s for $%s.",
    bill_received = "You received a bill of $%s.",
    vehicle_deleted = "Vehicle deleted.",
    player_not_found = "Player not found.",
    log_job = "[RP_CORE] %s set %s to %s (%s)."
}

function _L(key, ...)
    local lang = Config.Locale or "pt"
    local dict = Locales[lang] or Locales["pt"]
    local phrase = dict[key] or key

    if select("#", ...) > 0 then
        return phrase:format(...)
    end

    return phrase
end
