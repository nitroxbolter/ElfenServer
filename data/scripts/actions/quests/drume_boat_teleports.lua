-- Teleports for the two Drume area boats.
local destinations = {
	[59602] = Position(32422, 32449, 7),
	[59603] = Position(33183, 31754, 7),
}

local boatTeleport = Action()

function boatTeleport.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local destination = destinations[item.actionid]
	if not destination then
		return false
	end

	player:teleportTo(destination)
	destination:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

boatTeleport:aid(59602, 59603)
boatTeleport:register()
