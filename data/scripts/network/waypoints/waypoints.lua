-- Waypoints use the shared extended opcode 66. The JSON cmd/model pair routes
-- these messages independently from other systems using the same opcode.

local CONFIG = dofile("data/scripts/network/waypoints/waypoints_config.lua")
local Opcode66Manager = _G.Opcode66Manager or dofile("data/scripts/network/opcode66_manager.lua")
local COMMAND = "waypoints"
local MODEL = "waypoints"
local SESSION_TIMEOUT = 60

local waypointById = {}
local openSessions = {}

for _, waypoint in ipairs(CONFIG.waypoints) do
	waypointById[waypoint.id] = waypoint
end

local function getPlayerBestiaryKills(player)
	if CONFIG.requireBestiary ~= true then
		return nil
	end

	if not CustomBestiary or not CustomBestiary.isEnabled or not CustomBestiary.isEnabled() then
		return nil
	end

	if Game.getBestiaryKills then
		return Game.getBestiaryKills(player:getGuid()) or {}
	end

	local kills = {}
	local resultId = db.storeQuery("SELECT `raceid`, `kills` FROM `player_bestiary_kills` WHERE `player_id` = " .. player:getGuid())
	if resultId ~= false then
		repeat
			kills[result.getDataInt(resultId, "raceid")] = result.getDataInt(resultId, "kills")
		until not result.next(resultId)
		result.free(resultId)
	end
	return kills
end

local function isAtWaypoint(player, waypoint)
	local destination = waypoint.position
	if not destination then
		return false
	end

	local position = player:getPosition()
	return position.x == destination.x and position.y == destination.y and position.z == destination.z
end

local function isUnlocked(player, waypoint, bestiaryKills)
	if isAtWaypoint(player, waypoint) then
		return false
	end

	if waypoint.storage then
		local requiredValue = tonumber(waypoint.storageValue) or 1
		if player:getStorageValue(waypoint.storage) < requiredValue then
			return false
		end
	end

	if CONFIG.requireBestiary == true and waypoint.bestiaryRaceIds then
		if not bestiaryKills or not CustomBestiary or not CustomBestiary.getMonster then
			return false
		end

		for _, raceId in ipairs(waypoint.bestiaryRaceIds) do
			local monster = CustomBestiary.getMonster(raceId)
			if not monster or (tonumber(bestiaryKills[raceId]) or 0) < (tonumber(monster.toKill) or math.huge) then
				return false
			end
		end
	end

	return true
end

local function buildWaypointList(player)
	local result = {}
	local bestiaryKills = getPlayerBestiaryKills(player)
	for _, waypoint in ipairs(CONFIG.waypoints) do
		table.insert(result, {
			id = waypoint.id,
			name = waypoint.name,
			outfit = waypoint.outfit,
			unlocked = isUnlocked(player, waypoint, bestiaryKills),
		})
	end
	return result
end

local function samePosition(left, right)
	return left.x == right.x and left.y == right.y and left.z == right.z
end

local function openWaypointWindow(player)
	local position = player:getPosition()
	openSessions[player:getId()] = {
		position = { x = position.x, y = position.y, z = position.z },
		expiresAt = os.time() + SESSION_TIMEOUT,
	}

	Opcode66Manager.sendData(player, COMMAND, MODEL, {
		waypoints = buildWaypointList(player),
		origin = openSessions[player:getId()].position,
	}, "open")
	return true
end

local stepIn = MoveEvent()

function stepIn.onStepIn(creature, item, position, fromPosition)
	local player = creature and creature:getPlayer()
	if not player then
		return true
	end

	return openWaypointWindow(player)
end

stepIn:type("stepin")
stepIn:aid(CONFIG.triggerActionId)
stepIn:register()

local stepOut = MoveEvent()

function stepOut.onStepOut(creature, item, position, fromPosition)
	local player = creature and creature:getPlayer()
	if player then
		openSessions[player:getId()] = nil
	end
	return true
end

stepOut:type("stepout")
stepOut:aid(CONFIG.triggerActionId)
stepOut:register()

local function handleWaypointMessage(player, payload)
	local action = payload.action or (payload.info and payload.info.action)
	local info = type(payload.info) == "table" and payload.info or {}
	local waypointId = tostring(info.waypointId or "")
	if action ~= "travel" then
		return false
	end

	local playerId = player:getId()
	local session = openSessions[playerId]
	local currentPosition = player:getPosition()
	if not session or session.expiresAt < os.time() or not samePosition(session.position, currentPosition) then
		openSessions[playerId] = nil
		return false
	end

	local waypoint = waypointById[waypointId]
	local bestiaryKills = getPlayerBestiaryKills(player)
	if not waypoint or not isUnlocked(player, waypoint, bestiaryKills) then
		Opcode66Manager.sendData(player, COMMAND, MODEL, { waypoints = buildWaypointList(player), origin = session.position }, "open")
		return false
	end

	local destination = Position(waypoint.position.x, waypoint.position.y, waypoint.position.z)
	if player:teleportTo(destination) then
		openSessions[playerId] = nil
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end

	Opcode66Manager.sendData(player, COMMAND, MODEL, { waypoints = buildWaypointList(player), origin = session.position }, "open")
	return false
end

Opcode66Manager.registerHandler(COMMAND, MODEL, handleWaypointMessage)
