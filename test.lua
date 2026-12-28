local commands = {}
function RegisterCommand(name, fn) commands[name] = fn end
function BeginTextCommandThefeedPost() end
local message
function AddTextComponentSubstringPlayerName(text) message = text end
function EndTextCommandThefeedPostTicker() end
local events, timer, pin = {}
function RegisterNetEvent(name, fn) events[name] = fn end
function SetTimeout(_, fn) timer = fn end
function SetNewWaypoint(x,y) pin = x+y end
dofile('client.lua')
events['meetpin:offer'](1,2,3)
local expire = timer
events['meetpin:offer'](2,5,6)
expire()
commands.meetaccept()
assert(pin == 11)
events['meetpin:offer'](2,9,9)
timer()
commands.meetaccept()
assert(pin == 11)
function AddEventHandler() end
function GetPlayerName() return 'player' end
function GetPlayerRoutingBucket() return 0 end
function GetPlayerPed() return 5 end
function GetEntityCoords() return {x=4,y=6} end
local offers = 0
function TriggerClientEvent(event, target)
    if event == 'meetpin:offer' then
        assert(target == 2)
        offers = offers + 1
    end
end
dofile('server.lua')
commands.meet(1,{'-1'})
commands.meet(1,{'2'})
commands.meet(1,{'2'})
assert(offers == 1)
-- A timed-out invitation cannot overwrite an existing waypoint.
events['meetpin:offer'](3,12,15)
timer()
commands.meetaccept()
assert(pin == 11 and message == 'No active invitation.')
print('Passed fivem-meetpin')
