local info = {
	bossName = "Scarlett Etzel",
	bossPosition = Position(33396, 32641, 6),
	fromPos = Position(33385, 32638, 6),
	toPos = Position(33406, 32660, 6),
	exitPos = Position(33395, 32659, 6),
	entryPosition = Position(33396, 32651, 6),
	cobraScoutPositions = {
		Position(33395, 32641, 6),
		Position(33397, 32641, 6),
	},
	cobraVizierPositions = {
		Position(33393, 32641, 6),
		Position(33399, 32641, 6),
	},
	playerPositions = {
		Position(33395, 32661, 6),
		Position(33394, 32662, 6),
		Position(33396, 32662, 6),
		Position(33395, 32662, 6),
		Position(33395, 32663, 6),
	},
	timer = 24854,
	armorId = 31482,
	armorPos = Position(33398, 32640, 6),
}

local entry = {
	metalWallId = 31449,
	roomEntryPos = Position(33395, 32666, 6),
	roomExitPos = Position(33395, 32668, 6)
}

local transformTo = {
	[31474] = 31475,
	[31475] = 31476,
	[31476] = 31477,
	[31477] = 31474
}

local function createArmor(id, amount, pos)
	local armor = Game.createItem(id, amount, pos)
	if armor then armor:setActionId(40003) end
end

-- These helpers existed in Rookland's global.lua; keep the ElfenServer
-- encounter self-contained instead of adding global functions.
local function isBossRoomAvailable(player, bossName, fromPos, toPos)
	for x = fromPos.x, toPos.x do
		for y = fromPos.y, toPos.y do
			for z = fromPos.z, toPos.z do
				local tile = Tile(Position(x, y, z))
				for _, creature in ipairs(tile and tile:getCreatures() or {}) do
					if creature:isPlayer() then
						player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
							"You must wait. Someone is challenging " .. bossName .. " now.")
						return false
					end
				end
			end
		end
	end

	for x = fromPos.x, toPos.x do
		for y = fromPos.y, toPos.y do
			for z = fromPos.z, toPos.z do
				local tile = Tile(Position(x, y, z))
				for _, creature in ipairs(tile and tile:getCreatures() or {}) do
					if creature:isMonster() then
						creature:remove()
					end
				end
			end
		end
	end
	return true
end

local function kickEncounterPlayers(players, fromPos, toPos, exitPos)
	for _, playerId in ipairs(players) do
		local player = Player(playerId)
		if player and player:getPosition():isInRange(fromPos, toPos) then
			player:teleportTo(exitPos)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE,
				"You were kicked for exceeding the time inside the boss room.")
		end
	end
end

local scarlettMayTransform = false
local scarlettKickEvent = nil
local scarlettBonusDamageInProgress = {}
local scarlettHalfHealthSummoned = false
local scarlettActiveQuadrant = nil
local tryScarlettAlignment

local mirror = {
	fromPos = Position(33389, 32641, 6),
	toPos = Position(33403, 32655, 6),
	mirrors = {31474, 31475, 31476, 31477}
}

local function isScarlettMirrorPosition(position)
	return position.z == mirror.fromPos.z
		and position.x >= mirror.fromPos.x and position.x <= mirror.toPos.x
		and position.y >= mirror.fromPos.y and position.y <= mirror.toPos.y
end

local function findScarlettInRoom()
	for x = info.fromPos.x, info.toPos.x do
		for y = info.fromPos.y, info.toPos.y do
			local tile = Tile(Position(x, y, info.bossPosition.z))
			for _, creature in ipairs(tile and tile:getCreatures() or {}) do
				if creature:isMonster() and creature:getName() == info.bossName then
					return creature
				end
			end
		end
	end
	return nil
end

local function backMirror()
    for x = mirror.fromPos.x, mirror.toPos.x do
		for y = mirror.fromPos.y, mirror.toPos.y do
			local sqm = Tile(Position(x, y, mirror.fromPos.z))
			if sqm then
				for _, id in pairs(mirror.mirrors) do
					local item = sqm:getItemById(id)
					if item then
						item:transform(mirror.mirrors[math.random(#mirror.mirrors)])
						item:getPosition():sendMagicEffect(CONST_ME_POFF)
					end
				end
			end
		end
	end
end

local graveScarlettUid = Action()
function graveScarlettUid.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getStorageValue(info.timer) > os.time() then
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:sendCancelMessage("You are still exhausted from your last battle.")
		return true
	end

	if not isBossRoomAvailable(player, info.bossName, info.fromPos, info.toPos) then
		return true
	end
	scarlettHalfHealthSummoned = false
	scarlettActiveQuadrant = nil

	local playersTable = {}
	local playersSeen = {}
	for _, position in ipairs(info.playerPositions) do
		local tile = Tile(position)
		for _, participant in ipairs(tile and tile:getCreatures() or {}) do
			if participant:isPlayer() and not playersSeen[participant:getId()] then
				if participant:getStorageValue(info.timer) > os.time() then
					participant:getPosition():sendMagicEffect(CONST_ME_POFF)
					participant:sendCancelMessage("You are still exhausted from your last battle.")
					return true
				end
				playersSeen[participant:getId()] = true
				playersTable[#playersTable + 1] = participant:getId()
			end
		end
	end
	if not playersSeen[player:getId()] then
		playersTable[#playersTable + 1] = player:getId()
	end

	local scarlett = Game.createMonster("Scarlett Etzel", info.bossPosition)
	if not scarlett then
		player:sendCancelMessage("Scarlett Etzel could not be created. Please contact an administrator.")
		return true
	end

	for _, scoutPosition in ipairs(info.cobraScoutPositions) do
		Game.createMonster("Cobra Scout", scoutPosition)
	end

	scarlett:setStorageValue(info.timer, 1)
	scarlett:registerEvent("scarlettThink")
	scarlett:registerEvent("scarlettHealth")
	scarlett:registerEvent("scarlettEncounterDeath")
	addEvent(backMirror, 5 * 1000)
	for _, playerId in ipairs(playersTable) do
		local participant = Player(playerId)
		if participant then
			local destination = participant:getClosestFreePosition(info.entryPosition, false)
			if destination.x == 0 then
				destination = info.entryPosition
			end
			participant:teleportTo(destination)
			participant:setStorageValue(info.timer, os.time() + 20 * 60 * 60)
			participant:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your timer has been set to expire in 20 hours.")
		end
	end

	scarlettMayTransform = false
	if scarlettKickEvent then
		stopEvent(scarlettKickEvent)
	end
	scarlettKickEvent = addEvent(kickEncounterPlayers, 20 * 60 * 1000,
		playersTable, info.fromPos, info.toPos, info.exitPos)
	return true
end

graveScarlettUid:uid(40028)
graveScarlettUid:aid(40028)
-- The clickable wall item is at y=32660; the player stands at y=32661 to use it.
graveScarlettUid:position(Position(33395, 32660, 6))
graveScarlettUid:register()



local graveScarlettAid = Action();
function graveScarlettAid.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	local actionId = item:getActionId()
	local itemPosition = item:getPosition()
	local nextMirrorId = transformTo[itemId]

	-- Mirror items on this encounter map rotate by item ID, even if the map
	-- editor did not assign ActionID 40003 to each of the mirrors.
	if nextMirrorId and isScarlettMirrorPosition(itemPosition) then
		local playerPosition = player:getPosition()
		if playerPosition.z ~= itemPosition.z
			or math.abs(playerPosition.x - itemPosition.x) > 1
			or math.abs(playerPosition.y - itemPosition.y) > 1 then
			player:sendCancelMessage(RETURNVALUE_TOOFARAWAY)
			return true
		end

		item:transform(nextMirrorId)
		itemPosition:sendMagicEffect(CONST_ME_POFF)
	elseif actionId == 40003 and itemId == info.armorId then
		item:getPosition():sendMagicEffect(CONST_ME_THUNDER)
		item:remove(1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You hold the old chestplate of Galthein in front of you. It does not fit and far too old to withstand any attack.")
		addEvent(createArmor, 20 * 1000, info.armorId, 1, info.armorPos)
		addEvent(backMirror, 10 * 1000)
		scarlettMayTransform = true
		addEvent(function()
			local scarlett = findScarlettInRoom()
			if scarlett and tryScarlettAlignment then
				tryScarlettAlignment(scarlett)
			end
		end, 50)
		addEvent(function()
			scarlettMayTransform = false
		end, 2 * 1000)
	elseif actionId == 40003 and itemId == entry.metalWallId then
		if player:getPosition().y == entry.roomExitPos.y then
			player:teleportTo(entry.roomEntryPos)
		else
			player:teleportTo(entry.roomExitPos)
		end
	end
	return true
end

-- Armor and wall share the same ActionID; register their item IDs here too,
-- otherwise the armor branch above can never receive onUse.
graveScarlettAid:id(31449, 31474, 31475, 31476, 31477, 31482)
graveScarlettAid:aid(40003)
graveScarlettAid:register()


local storage = 24854
local rooms = {
	[1] = {fromPos = Position(33390, 32642, 6), toPos = Position(33394, 32646, 6)},
	[2] = {fromPos = Position(33390, 32646, 6), toPos = Position(33394, 32650, 6)},
	[3] = {fromPos = Position(33390, 32650, 6), toPos = Position(33394, 32654, 6)},
	[4] = {fromPos = Position(33394, 32642, 6), toPos = Position(33398, 32646, 6)},
	[5] = {fromPos = Position(33394, 32646, 6), toPos = Position(33398, 32650, 6)},
	[6] = {fromPos = Position(33394, 32650, 6), toPos = Position(33398, 32654, 6)},
	[7] = {fromPos = Position(33398, 32642, 6), toPos = Position(33402, 32646, 6)},
	[8] = {fromPos = Position(33398, 32646, 6), toPos = Position(33402, 32650, 6)},
	[9] = {fromPos = Position(33398, 32650, 6), toPos = Position(33402, 32654, 6)}
}

local function isMirrorsCorrect(fromPosition, toPosition)
    local fromTile = Tile(fromPosition)
    local rightTile = Tile(Position(fromPosition.x + 4, fromPosition.y, fromPosition.z))
    local leftBottomTile = Tile(Position(toPosition.x - 4, toPosition.y, toPosition.z))
    local toTile = Tile(toPosition)
    if not fromTile or not rightTile or not leftBottomTile or not toTile then
        return false
    end

    local Pillar1 = fromTile:getItemById(31474)
    local Pillar2 = rightTile:getItemById(31475)
    local Pillar3 = leftBottomTile:getItemById(31477)
    local Pillar4 = toTile:getItemById(31476)

	return Pillar1 ~= nil and Pillar2 ~= nil and Pillar3 ~= nil and Pillar4 ~= nil
end

local function isScarlettInsideMirrorQuadrant(creature, fromPosition, toPosition)
	local position = creature:getPosition()
	return position.z == fromPosition.z
		and position.x >= fromPosition.x and position.x <= toPosition.x
		and position.y >= fromPosition.y and position.y <= toPosition.y
end

local function applyScarlettAgony(creature)
	local quadrant = scarlettActiveQuadrant
	if not quadrant then
		return
	end

	for x = quadrant.fromPos.x, quadrant.toPos.x do
		for y = quadrant.fromPos.y, quadrant.toPos.y do
			local tile = Tile(Position(x, y, quadrant.fromPos.z))
			for _, target in ipairs(tile and tile:getCreatures() or {}) do
				local position = target:getPosition()
				if target:isPlayer()
					and position.z == quadrant.fromPos.z
					and position.x >= quadrant.fromPos.x and position.x <= quadrant.toPos.x
					and position.y >= quadrant.fromPos.y and position.y <= quadrant.toPos.y then
					doTargetCombatHealth(creature:getId(), target, COMBAT_AGONYDAMAGE, -7500, -7500, CONST_ME_GROUNDSHAKER)
				end
			end
		end
	end
end

local function eventDoDamage(creatureId, attackerId, damageType)
	local creature = Creature(creatureId)
	local attacker = Creature(attackerId)
	if not creature or not attacker then
		return
	end

	local damage = creature:getMaxHealth() / 4
	creature:say("AHHHHHHHHHHH!", TALKTYPE_MONSTER_SAY)
	-- This scripted quarter-health hit triggers onHealthChange too. Mark it so
	-- that callback does not schedule another bonus hit recursively.
	scarlettBonusDamageInProgress[creatureId] = true
	doTargetCombatHealth(attackerId, creature, damageType, -damage, -damage, CONST_ME_POFF, ORIGIN_NONE)
	scarlettBonusDamageInProgress[creatureId] = nil
	applyScarlettAgony(creature)
end

local function summonHalfHealthCobraViziers(creatureId)
	local scarlett = Creature(creatureId)
	if not scarlett then
		return
	end

	for _, position in ipairs(info.cobraVizierPositions) do
		Game.createMonster("Cobra Vizier", position, true)
	end
end

local function removeScarlettFreeze(creatureId)
	local creature = Creature(creatureId)
	if creature and creature:isMovementBlocked() then
		creature:setMovementBlocked(false)
	end
	scarlettActiveQuadrant = nil
end

local function changeScarlett(creatureId)
	local creature = Creature(creatureId)
	if not creature then
		return
	end

	creature:say("Galthen... is that you?", TALKTYPE_MONSTER_SAY)
	scarlettMayTransform = false
	creature:setMovementBlocked(true)
	addEvent(removeScarlettFreeze, 5 * 1000, creature:getId())
end

tryScarlettAlignment = function(creature)
	if not scarlettMayTransform or not creature or not creature:isMonster() then
		return false
	end

	for _, room in pairs(rooms) do
		local insideQuadrant = isScarlettInsideMirrorQuadrant(creature, room.fromPos, room.toPos)
		local mirrorsCorrect = isMirrorsCorrect(room.fromPos, room.toPos)
		if insideQuadrant and mirrorsCorrect then
			scarlettActiveQuadrant = room
			changeScarlett(creature:getId())
			return true
		end
	end
	return false
end

local scarlettThink = CreatureEvent("scarlettThink")
function scarlettThink.onThink(creature)
	if not creature:isMonster() or not scarlettMayTransform then
		return true
	end
	tryScarlettAlignment(creature)
	return true
end
scarlettThink:register()

local scarlettHealth = CreatureEvent("scarlettHealth")
function scarlettHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not creature:isMonster() or creature:getStorageValue(storage) ~= 1 then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end

	local damageMultiplier = 1
	if not creature:isMovementBlocked() and not scarlettBonusDamageInProgress[creature:getId()] then
		damageMultiplier = 0.01
	end
	local effectiveDamage = (math.max(0, -primaryDamage) + math.max(0, -secondaryDamage)) * damageMultiplier
	local halfHealth = creature:getMaxHealth() / 2
	local currentHealth = creature:getHealth()
	if not scarlettHalfHealthSummoned
		and (currentHealth <= halfHealth or currentHealth - effectiveDamage <= halfHealth) then
		scarlettHalfHealthSummoned = true
		addEvent(summonHalfHealthCobraViziers, 50, creature:getId())
	end

	if scarlettBonusDamageInProgress[creature:getId()] then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end

	if not creature:isMovementBlocked() then
		return primaryDamage * 0.01, primaryType, secondaryDamage * 0.01, secondaryType
	end

	if attacker then
		addEvent(eventDoDamage, 200, creature:getId(), attacker:getId(), primaryType)
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end
scarlettHealth:register()

local scarlettDeath = CreatureEvent("scarlettEncounterDeath")
function scarlettDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	if scarlettKickEvent then
		stopEvent(scarlettKickEvent)
		scarlettKickEvent = nil
	end
	scarlettMayTransform = false
	scarlettActiveQuadrant = nil
	return true
end
scarlettDeath:register()
