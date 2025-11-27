Config = {}

Config.Version = "0.1.0"
Config.Debug = GetConvar("rp:debug", "false") == "true"
Config.Locale = "pt"
Config.UseWhitelist = GetConvar("rp:whitelist", "false") == "true"
Config.DefaultJob = { name = "civ", grade = "trainee" }
Config.DefaultCash = 2500
Config.DefaultBank = 5000
Config.AdminGroups = {
    admin = true,
    mod = true,
    staff = true
}
Config.Spawns = {
    default = {
        label = "Praça Principal",
        coords = vec3(-267.0, -957.2, 31.2),
        heading = 160.0
    },
    hospital = {
        label = "Pillbox",
        coords = vec3(296.7, -582.3, 43.2),
        heading = 70.0
    }
}
Config.Webhooks = {
    jobHistory = "",
    adminNotes = ""
}
Config.StatusTick = 60 -- segundos para salvar estados
