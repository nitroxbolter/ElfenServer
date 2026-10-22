local config = {
    actionId = 27106, 
    bossName = "Grand Master Oberon",
    bossPosition = Position(33363, 31314, 9),
    bossArea = {
        fromPos = Position(33358, 31314, 9),
        toPos = Position(33370, 31323, 9),
        entrancePos = Position(33363, 31322, 9),
        exitPosition = Position(33297, 31285, 9)
    },
    participantsAllowAnyCount = true, 
    participantsPos = {
        Position(33363, 31344, 9),
        Position(33364, 31344, 9),
        Position(33365, 31344, 9),
        Position(33366, 31344, 9),
        Position(33362, 31344, 9)
    },
    attempts = {
        level = 200, 
        storage = 720018, 
        seconds = 7200 -- 2h
    },
    kickParticipantAfterSeconds = 60 * 25, 
    leverIds = {2772, 2773} -- left lever, pulled/right lever
}

local function getSpectators()
    return Game.getSpectators(config.bossArea.fromPos, config.bossArea.toPos, false, false)
end

local gorzindelAction = Action()

function gorzindelAction.onUse(player, item, fromPos, target, toPos, isHotkey)
    local currentLeverId = item:getId()
    if currentLeverId ~= config.leverIds[1] and currentLeverId ~= config.leverIds[2] then
        player:sendCancelMessage("This is not a valid Oberon lever.")
        print(string.format("[Oberon] Unexpected lever item id %d (expected %d or %d).",
            currentLeverId, config.leverIds[1], config.leverIds[2]))
        return true
    end

    local participants = {}
    local playerIsOnParticipantField = false
    local missingParticipantTiles = {}
    for index, pos in ipairs(config.participantsPos) do
        local tile = Tile(pos)
        if not tile then
            missingParticipantTiles[#missingParticipantTiles + 1] = string.format("%d,%d,%d", pos.x, pos.y, pos.z)
        else
            local participant
            for _, creature in ipairs(tile:getCreatures() or {}) do
                if creature:isPlayer() then
                    participant = creature
                    break
                end
            end
            if participant then
                if participant:getId() == player:getId() then
                    playerIsOnParticipantField = true
                end

                if participant:getStorageValue(config.attempts.storage) >= os.time() then
                    local cooldown = (participant:getStorageValue(config.attempts.storage) - os.time()) / 60
                    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format(
                        "The player %s must wait %d minutes before being able to enter again.",
                        participant:getName(), math.floor(cooldown)))
                    return true
                elseif participant:getLevel() < config.attempts.level then
                    player:sendCancelMessage(string.format("The player %s is not level %d.", participant:getName(), config.attempts.level))
                    return true
                end
                participants[#participants + 1] = participant
            end
        end
    end

    if #participants == 0 then
        if #missingParticipantTiles > 0 then
            local coordinates = table.concat(missingParticipantTiles, "; ")
            print(string.format("[Oberon] Participant map tiles not found: %s", coordinates))
            player:sendCancelMessage("Oberon entrance fields are missing from the map. Check the server log for their coordinates.")
        else
            player:sendCancelMessage("A player must stand on the entrance fields before the lever is used.")
        end
        return true
    end

    if not playerIsOnParticipantField then
        player:sendCancelMessage("Stand on one of the five participant fields to pull this lever.")
        return true
    end

    if #missingParticipantTiles > 0 then
        print(string.format("[Oberon] Participant map tiles not found: %s", table.concat(missingParticipantTiles, "; ")))
    end

    local spectators = getSpectators()
    for _, spectator in pairs(spectators) do
        if spectator:isPlayer() then
            player:sendCancelMessage("At this time the room is occupied, please try again later.")
            return true
        end
    end

    for _, spectator in pairs(spectators) do spectator:remove() end
    local boss = Game.createMonster(config.bossName, config.bossPosition)
    if not boss then error(Game.getReturnMessage(RETURNVALUE_NOTENOUGHROOM)) end
    boss:registerEvent("grandMasterOberonDeath")
    for _, participant in ipairs(participants) do
        participant:getPosition():sendMagicEffect(CONST_ME_POFF)
        participant:teleportTo(config.bossArea.entrancePos, false)
        config.bossArea.entrancePos:sendMagicEffect(CONST_ME_TELEPORT)
        participant:setStorageValue(config.attempts.storage, os.time() + config.attempts.seconds)
    end

    config.kickEventId = addEvent(function ()
        for _, spectator in pairs(getSpectators()) do
            if spectator:isPlayer() then
                spectator:getPosition():sendMagicEffect(CONST_ME_POFF)
                spectator:teleportTo(config.bossArea.exitPosition, false)
                config.bossArea.exitPosition:sendMagicEffect(CONST_ME_TELEPORT)
                spectator:sendTextMessage(MESSAGE_INFO_DESCR, "It's been a long time and you haven't managed to defeat the boss.")
            else
                spectator:remove()
            end
        end
    end, config.kickParticipantAfterSeconds * 1000)

    if currentLeverId == config.leverIds[1] then
        item:transform(config.leverIds[2])
    else
        item:transform(config.leverIds[1])
    end
    return true
end

gorzindelAction:aid(config.actionId)
gorzindelAction:register()

local creatureEvent = CreatureEvent("grandMasterOberonDeath")

function creatureEvent.onDeath()
    stopEvent(config.kickEventId)
    -- The exit teleport is permanent and configured directly on the map.
    return true
end

creatureEvent:register()
