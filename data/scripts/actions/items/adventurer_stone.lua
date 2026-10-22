local ADVENTURER_STONE_ID = 16277
local COOLDOWN = 60 * 1000
local COOLDOWN_KEY = PlayerStorageKeys.adventurerStoneCooldown
local ADVENTURERS_GUILD_POSITION = Position(32201, 32297, 6)

local adventurerStone = Action()

function adventurerStone.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:hasExhaustion(COOLDOWN_KEY) then
		player:sendCancelMessage("You must wait before using the adventurer's stone again.")
		return true
	end

	player:setExhaustion(COOLDOWN_KEY, COOLDOWN)
	player:teleportTo(ADVENTURERS_GUILD_POSITION, false, CONST_ME_TELEPORT)
	return true
end

adventurerStone:id(ADVENTURER_STONE_ID)
adventurerStone:register()
