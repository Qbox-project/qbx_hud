lib.versionCheck('Qbox-project/qbx_hud')

local config = require 'config.server'
local sharedConfig = require 'config.shared'
local resetStress = false

---@param amount any
---@return boolean
local function isValidStressAmount(amount)
    return type(amount) == 'number' and amount == amount and amount > 0 and amount <= 100
end

-- Handlers

AddEventHandler('ox_inventory:openedInventory', function(source)
    TriggerClientEvent('qbx_hud:client:hideHud', source)
end)

AddEventHandler('ox_inventory:closedInventory', function(source)
    TriggerClientEvent('qbx_hud:client:showHud', source)
end)

-- Callbacks

lib.callback.register('hud:server:getMenu', function()
    return sharedConfig.menu
end)

-- Network Events

---@param amount number
---@param silent boolean? skip the notification when the caller already shows its own
RegisterNetEvent('hud:server:GainStress', function(amount, silent)
    if not sharedConfig.stress?.enableStress then return end
    if not isValidStressAmount(amount) then return end

    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    local newStress
    if not player or (config.stress.disableForLEO and player.PlayerData.job.type == 'leo') then return end
    if not resetStress then
        if not player.PlayerData.metadata.stress then
            player.PlayerData.metadata.stress = 0
        end
        newStress = player.PlayerData.metadata.stress + amount
        if newStress <= 0 then newStress = 0 end
    else
        newStress = 0
    end
    if newStress > 100 then
        newStress = 100
    end
    player.Functions.SetMetaData('stress', newStress)
    TriggerClientEvent('hud:client:UpdateStress', src, newStress)
    if silent == true then return end
    exports.qbx_core:Notify(src, locale('notify.stress_gain'), 'inform', 2500, nil, nil, {'#141517', '#ffffff'}, 'brain', '#C53030')
end)

---@param amount number
---@param silent boolean? skip the notification when the caller already shows its own
RegisterNetEvent('hud:server:RelieveStress', function(amount, silent)
    if not sharedConfig.stress?.enableStress then return end
    if not isValidStressAmount(amount) then return end

    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    local newStress
    if not player then return end
    if not resetStress then
        if not player.PlayerData.metadata.stress then
            player.PlayerData.metadata.stress = 0
        end
        newStress = player.PlayerData.metadata.stress - amount
        if newStress <= 0 then newStress = 0 end
    else
        newStress = 0
    end
    if newStress > 100 then
        newStress = 100
    end
    player.Functions.SetMetaData('stress', newStress)
    TriggerClientEvent('hud:client:UpdateStress', src, newStress)
    if silent == true then return end
    exports.qbx_core:Notify(src, locale('notify.stress_removed'), 'inform', 2500, nil, nil, {'#141517', '#ffffff'}, 'brain', '#0F52BA')
end)

-- Commands

lib.addCommand(locale('commands.cash'), {
    help = locale('commands.help.cash'),
    restricted = 'group.admin'
}, function(source)
    local player = exports.qbx_core:GetPlayer(source)
    local cashAmount = player.PlayerData.money.cash
    TriggerClientEvent('hud:client:ShowAccounts', source, 'cash', cashAmount)
end)

lib.addCommand(locale('commands.bank'), {
    help = locale('commands.help.bank'),
}, function(source)
    local player = exports.qbx_core:GetPlayer(source)
    local bankAmount = player.PlayerData.money.bank
    TriggerClientEvent('hud:client:ShowAccounts', source, 'bank', bankAmount)
end)

lib.addCommand('dev', {
    help = locale('commands.help.dev'),
    restricted = 'group.admin'
}, function(source)
    TriggerClientEvent('qb-admin:client:ToggleDevmode', source)
end)
