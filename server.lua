local sent = {}
RegisterCommand('meet', function(src, args)
    if src == 0 then return end
    local function reply(text)
        TriggerClientEvent('meetpin:notice', src, text)
    end
    local id = tonumber(args[1])
    if not id or id < 1 or id > 65535 or id % 1 ~= 0 or id == src then
        return reply('Use /meet followed by another player ID.')
    end
    if sent[src] and os.time() - sent[src] < 10 then
        return reply('Wait 10 seconds between pins.')
    end
    if not GetPlayerName(id) or GetPlayerRoutingBucket(src) ~= GetPlayerRoutingBucket(id) then
        return reply('Player unavailable.')
    end
    local ped = GetPlayerPed(src)
    if ped == 0 then return reply('Location unavailable.') end
    local pos = GetEntityCoords(ped)
    sent[src] = os.time()
    TriggerClientEvent('meetpin:offer', id, src, pos.x, pos.y)
    reply(('Pin sent to player %d.'):format(id))
end, false)

AddEventHandler('playerDropped', function()
    sent[source] = nil
end)
