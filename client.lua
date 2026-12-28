local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end

local pending
RegisterNetEvent('meetpin:notice', notify)
RegisterNetEvent('meetpin:offer', function(sender, x, y)
    local offer = {x=x, y=y}
    pending = offer
    notify(('Player %d shared a pin. /meetaccept within 30s'):format(sender))
    SetTimeout(30000, function()
        if pending == offer then pending = nil end
    end)
end)

RegisterCommand('meetaccept', function()
    if not pending then return notify('No active invitation.') end
    SetNewWaypoint(pending.x, pending.y)
    pending = nil
end, false)
