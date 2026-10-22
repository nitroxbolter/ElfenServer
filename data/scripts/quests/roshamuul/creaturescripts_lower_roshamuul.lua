-- Lower Roshamuul kill counters used by Sandomo's Inquisition Gold rewards.
local roshamuulKillStorage = {
	frazzlemaw = 20201,
	silencer = 20202,
}

local roshamuulKillsDeath = CreatureEvent("RoshamuulKillsDeath")

function roshamuulKillsDeath.onDeath(creature, _corpse, _lastHitKiller, mostDamageKiller)
	local storage = roshamuulKillStorage[creature:getName():lower()]
	if not storage then
		return true
	end

	onDeathForParty(creature, mostDamageKiller, function(_, player)
		player:setStorageValue(storage, math.max(0, player:getStorageValue(storage)) + 1)
	end)
	return true
end

roshamuulKillsDeath:register()
