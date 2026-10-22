local talkaction = TalkAction("/save")

function talkaction.onSay(player, words, param)
	print(string.format("[Save] /save requested by %s.", player:getName()))
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Server save started.")
	saveServer()
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE,
		"Server save completed.")
	return false
end

talkaction:accountType(ACCOUNT_TYPE_GOD)
local registered = talkaction:register()
print("[Save] TalkAction /save registration: " .. tostring(registered))
