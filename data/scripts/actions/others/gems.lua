-- Feyrist elemental shrine travel, ported from CrystalServer.
local shrineByGem = {
	[3029] = {
		actionId = 15001,
		destination = Position(33430, 32278, 7),
		effect = CONST_ME_ICEATTACK,
	}, -- small sapphire: ice shrine
	[3030] = {
		actionId = 15002,
		destination = Position(33586, 32263, 7),
		effect = CONST_ME_MAGIC_RED,
	}, -- small ruby: fire shrine
	[3032] = {
		actionId = 15003,
		destination = Position(33539, 32209, 7),
		effect = CONST_ME_SMALLPLANTS,
	}, -- small emerald: earth shrine
	[3033] = {
		actionId = 15004,
		destination = Position(33527, 32301, 4),
		effect = CONST_ME_ENERGYHIT,
	}, -- small amethyst: energy shrine
}

-- Feyrist shrine item variants (the four tiles for each elemental shrine).
-- Using any shrine returns the player to the Thais temple.
local returnShrineItemIds = {
	146, 147, 148, 149, -- fire
	150, 151, 152, 153, -- ice
	154, 155, 156, 157, -- energy
	158, 159, 160, 161, -- earth
}
local thaisTemple = Position(32369, 32237, 7)

local gems = Action()

function gems.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	for _, shrineItemId in ipairs(returnShrineItemIds) do
		if item.itemid == shrineItemId then
			player:teleportTo(thaisTemple)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end

	if not target then
		return false
	end

	for gemId, shrine in pairs(shrineByGem) do
		if target.actionid == shrine.actionId then
			if item.itemid ~= gemId then
				player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
				return true
			end

			player:teleportTo(shrine.destination)
			player:getPosition():sendMagicEffect(shrine.effect)
			item:remove(1)
			return true
		end
	end

	return false
end

for gemId in pairs(shrineByGem) do
	gems:id(gemId)
end
for _, shrineItemId in ipairs(returnShrineItemIds) do
	gems:id(shrineItemId)
end

gems:register()
