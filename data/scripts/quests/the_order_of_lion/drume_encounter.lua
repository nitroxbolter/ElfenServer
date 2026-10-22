-- Drume encounter adapted from CrystalServer.
-- This is intentionally independent of The Order of the Lion quest progress.

local config = {
	actionId = 59601,
	room = {
		center = Position(32439, 32523, 7),
		fromPos = Position(32417, 32507, 7),
		toPos = Position(32461, 32539, 7),
		exitPosition = Position(32453, 32502, 7),
		entryPosition = Position(32451, 32511, 7),
	},
	lineup = {
		Position(32457, 32508, 6),
		Position(32458, 32508, 6),
		Position(32459, 32508, 6),
		Position(32460, 32508, 6),
		Position(32461, 32508, 6),
	},
	monsters = {
		{ name = "Lion Commander", positions = {
			Position(32444, 32512, 7),
			Position(32449, 32516, 7),
			Position(32444, 32520, 7),
		}},
		{ name = "Usurper Commander", positions = {
			Position(32450, 32520, 7),
			Position(32444, 32516, 7),
			Position(32448, 32512, 7),
		}},
	},
	kesarPosition = Position(32444, 32515, 7),
	drumePosition = Position(32444, 32516, 7),
	timeLimitMinutes = 20,
	cooldownStorage = 720019,
	cooldownSeconds = 20 * 60 * 60,
}

local encounter = {
	active = false,
	ending = false,
	lionsRemaining = 0,
	usurpersRemaining = 0,
	timeoutEvent = nil,
}

local function getRoomCreatures()
	return Game.getSpectators(config.room.fromPos, config.room.toPos, false, false) or {}
end

local function removeRoomMonsters()
	for _, creature in ipairs(getRoomCreatures()) do
		if creature:isMonster() then
			creature:remove()
		end
	end
end

local function finishEncounter(message, teleportPlayers)
	if encounter.timeoutEvent then
		stopEvent(encounter.timeoutEvent)
		encounter.timeoutEvent = nil
	end
	encounter.active = false
	encounter.ending = true
	for _, creature in ipairs(getRoomCreatures()) do
		if creature:isPlayer() and teleportPlayers then
			creature:getPosition():sendMagicEffect(CONST_ME_POFF)
			creature:teleportTo(config.room.exitPosition, false)
			config.room.exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
			if message then
				creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, message)
			end
		elseif creature:isMonster() then
			creature:remove()
		end
	end
	encounter.lionsRemaining = 0
	encounter.usurpersRemaining = 0
	encounter.ending = false
end

local function spawnDrume()
	if not encounter.active then
		return
	end

	local kesar = Game.createMonster("Kesar", config.kesarPosition)
	local drume = Game.createMonster("Drume", config.drumePosition)
	if not kesar or not drume then
		finishEncounter("The encounter could not be started. Please contact an administrator.", true)
		return
	end
	encounter.drumeSpawned = true
	drume:registerEvent("DrumeEncounterBossDeath")
	config.drumePosition:sendMagicEffect(CONST_ME_TELEPORT)
end

local commanderDeath = CreatureEvent("DrumeEncounterCommanderDeath")
function commanderDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	if not encounter.active or encounter.ending then
		return true
	end

	local name = creature:getName():lower()
	if name == "usurper commander" and encounter.usurpersRemaining > 0 then
		encounter.usurpersRemaining = encounter.usurpersRemaining - 1
		if encounter.usurpersRemaining == 0 then
			spawnDrume()
		end
	elseif name == "lion commander" and not encounter.drumeSpawned and encounter.lionsRemaining > 0 then
		encounter.lionsRemaining = encounter.lionsRemaining - 1
		if encounter.lionsRemaining == 0 then
			finishEncounter("Your group was defeated. All Lion Commanders have fallen.", true)
		end
	end
	return true
end
commanderDeath:register()

local bossDeath = CreatureEvent("DrumeEncounterBossDeath")
function bossDeath.onDeath(creature, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
	if encounter.active then
		if encounter.timeoutEvent then
			stopEvent(encounter.timeoutEvent)
			encounter.timeoutEvent = nil
		end
		encounter.active = false
		encounter.lionsRemaining = 0
		encounter.usurpersRemaining = 0
	end
	return true
end
bossDeath:register()

local drumeLever = Action()
function drumeLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if encounter.active then
		player:sendCancelMessage("The Drume encounter is already in progress.")
		return true
	end

	local participants = {}
	for _, position in ipairs(config.lineup) do
		local tile = Tile(position)
		if tile then
			for _, creature in ipairs(tile:getCreatures() or {}) do
				if creature:isPlayer() then
					participants[#participants + 1] = creature
				end
			end
		end
	end
	if #participants == 0 then
		player:sendCancelMessage("Players must stand on the five entrance tiles before using the rope.")
		return true
	end

	for _, creature in ipairs(getRoomCreatures()) do
		if creature:isPlayer() then
			player:sendCancelMessage("Someone is already inside Drume's room.")
			return true
		end
	end

	for _, participant in ipairs(participants) do
		local cooldownUntil = participant:getStorageValue(config.cooldownStorage)
		if cooldownUntil > os.time() then
			local minutes = math.ceil((cooldownUntil - os.time()) / 60)
			player:sendCancelMessage(string.format("%s must wait %d minutes before fighting Drume again.", participant:getName(), minutes))
			return true
		end
	end

	removeRoomMonsters()
	encounter.active = true
	encounter.drumeSpawned = false
	encounter.lionsRemaining = 0
	encounter.usurpersRemaining = 0

	for _, group in ipairs(config.monsters) do
		for _, position in ipairs(group.positions) do
			local monster = Game.createMonster(group.name, position, true)
			if not monster then
				finishEncounter("The encounter could not be started. Please contact an administrator.", false)
				return true
			end
			monster:registerEvent("DrumeEncounterCommanderDeath")
			if group.name == "Lion Commander" then
				encounter.lionsRemaining = encounter.lionsRemaining + 1
			elseif group.name == "Usurper Commander" then
				encounter.usurpersRemaining = encounter.usurpersRemaining + 1
			end
		end
	end

	for _, participant in ipairs(participants) do
		participant:setStorageValue(config.cooldownStorage, os.time() + config.cooldownSeconds)
		participant:getPosition():sendMagicEffect(CONST_ME_POFF)
		participant:teleportTo(config.room.entryPosition, false)
		config.room.entryPosition:sendMagicEffect(CONST_ME_TELEPORT)
		participant:sendTextMessage(MESSAGE_EVENT_ADVANCE,
			"Defeat all Usurper Commanders to summon Drume. You have " .. config.timeLimitMinutes .. " minutes.")
	end

	encounter.timeoutEvent = addEvent(function()
		if encounter.active then
			finishEncounter("Your time is over.", true)
		end
	end, config.timeLimitMinutes * 60 * 1000)
	return true
end
drumeLever:aid(config.actionId)
drumeLever:register()
