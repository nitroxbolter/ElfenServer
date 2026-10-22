-- Shared JSON router for systems that use extended opcode 66.
-- Messages are dispatched by the logical cmd/model pair in the JSON body.

if _G.Opcode66Manager then
	return _G.Opcode66Manager
end

local OPCODE = 66
local handlers = {}

local manager = {}

function manager.registerHandler(cmd, model, handler)
	if type(cmd) ~= "string" or cmd == "" or type(model) ~= "string" or model == "" or type(handler) ~= "function" then
		return false
	end

	handlers[cmd] = handlers[cmd] or {}
	handlers[cmd][model] = handler
	return true
end

function manager.unregisterHandler(cmd, model)
	if handlers[cmd] and handlers[cmd][model] then
		handlers[cmd][model] = nil
		return true
	end
	return false
end

function manager.sendData(player, cmd, model, info, action)
	if not player or not player:isPlayer() then
		return false
	end

	local payload = { cmd = cmd, model = model, info = info or {} }
	if action ~= nil then
		payload.action = action
	end

	local ok, encoded = pcall(json.encode, payload)
	if not ok then
		return false
	end

	return player:sendExtendedOpcode(OPCODE, encoded)
end

function manager.processMessage(player, buffer)
	if not player or not player:isPlayer() then
		return false
	end

	local ok, payload = pcall(json.decode, buffer)
	if not ok or type(payload) ~= "table" or type(payload.cmd) ~= "string" or type(payload.model) ~= "string" then
		return false
	end

	local byModel = handlers[payload.cmd]
	local handler = byModel and byModel[payload.model]
	if not handler then
		return false
	end

	local handlerData = {
		info = type(payload.info) == "table" and payload.info or {},
		action = payload.action,
		data = payload.data or payload.info or {},
	}

	local success, result = pcall(handler, player, handlerData)
	return success and result ~= false
end

local extendedOpcode = CreatureEvent("ExtendedOpcode")
extendedOpcode:type("extendedopcode")

function extendedOpcode.onExtendedOpcode(player, opcode, buffer)
	if opcode ~= OPCODE then
		return false
	end
	return manager.processMessage(player, buffer)
end

extendedOpcode:register()

_G.Opcode66Manager = manager
return manager
