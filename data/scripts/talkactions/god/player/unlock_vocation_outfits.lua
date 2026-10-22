local talk = TalkAction("/unlockvocationoutfits")

local function isAllowedForVocation(outfit, baseVocationId)
	local allowedVocations = outfit.allowedVocations
	if type(allowedVocations) ~= "table" then
		return false
	end

	if #allowedVocations == 0 then
		return true
	end

	for _, vocationId in ipairs(allowedVocations) do
		if vocationId == baseVocationId then
			return true
		end
	end

	return false
end

function talk.onSay(player, words, param)
	local targetName = param:trim()
	if targetName == "" then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /unlockvocationoutfits player name")
		return false
	end

	local target = Player(targetName)
	if not target then
		player:sendCancelMessage("Player not found or not online.")
		return false
	end

	local vocation = target:getVocation()
	if not vocation then
		player:sendCancelMessage("Could not determine the target player's vocation.")
		return false
	end

	local baseVocation = vocation:getDemotion() or vocation
	local baseVocationId = baseVocation:getId()
	local outfits = Game.getOutfits(target:getSex()) or {}
	local monkEnabled = configManager.getBoolean(configKeys.MONK_VOCATION_ENABLED)
	local unlocked = 0

	for _, outfit in ipairs(outfits) do
		local lookType = outfit.lookType or outfit.type or outfit.looktype
		local isEnabled = outfit.name ~= "Monk" or monkEnabled
		if lookType and isEnabled and isAllowedForVocation(outfit, baseVocationId) then
			target:addOutfitAddon(lookType, 3)
			unlocked = unlocked + 1
		end
	end

	target:sendTextMessage(MESSAGE_INFO_DESCR, "All outfits allowed for your vocation have been unlocked.")
	target:sendOutfitWindow()
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Unlocked " .. unlocked .. " vocation outfits for " .. target:getName() .. ".")
	return false
end

talk:separator(" ")
talk:accountType(ACCOUNT_TYPE_GOD)
talk:access(true)
talk:register()
