local internalNpcName = "Edgar"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName
npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 132,
	lookHead = 0,
	lookBody = 39,
	lookLegs = 99,
	lookFeet = 116,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

-- buy = preço que o jogador paga para comprar do Edgar.
-- Nenhum item possui preço de sell: o NPC não compra itens dos jogadores.
npcConfig.shop = {
	{ itemName = "knight axe", clientId = 3318, buy = 2200 },
	{ itemName = "knight armor", clientId = 3370, buy = 5500 },
	{ itemName = "knight legs", clientId = 3371, buy = 5500 },
	{ itemName = "plate armor", clientId = 3357, buy = 440 },
	{ itemName = "plate legs", clientId = 3557, buy = 127 },
	{ itemName = "steel helmet", clientId = 3351, buy = 323 },
	{ itemName = "crown helmet", clientId = 3385, buy = 2750 },
	{ itemName = "crown armor", clientId = 3381, buy = 13200 },
	{ itemName = "crown legs", clientId = 3382, buy = 13200 },
	{ itemName = "boots of haste", clientId = 3079, buy = 33000 },
	{ itemName = "crusader helmet", clientId = 3391, buy = 6600 },
	{ itemName = "magic plate armor", clientId = 3366, buy = 99000 },
	{ itemName = "war hammer", clientId = 3279, buy = 1320 },
	{ itemName = "fire sword", clientId = 3280, buy = 4400 },
	{ itemName = "fire axe", clientId = 3320, buy = 8800 },
	{ itemName = "guardian halberd", clientId = 3315, buy = 12100 },
	{ itemName = "vile axe", clientId = 7388, buy = 33000 },
	{ itemName = "crimson sword", clientId = 7385, buy = 1500 },
	{ itemName = "wyvern fang", clientId = 7408, buy = 1650 },
	{ itemName = "dragon slayer", clientId = 7402, buy = 16500 },
	{ itemName = "giant sword", clientId = 3281, buy = 18700 },
	{ itemName = "iron hammer", clientId = 3310, buy = 10 },
	{ itemName = "daramian mace", clientId = 3327, buy = 121 },
	{ itemName = "dragon hammer", clientId = 3322, buy = 2200 },
	{ itemName = "skull staff", clientId = 3324, buy = 6600 },
	{ itemName = "fists of enlightenment", clientId = 50271, buy = 220 },
	{ itemName = "traditional sai", clientId = 10389, buy = 18150 },
	{ itemName = "nunchaku of enlightenment", clientId = 50273, buy = 550 },
	{ itemName = "vampire shield", clientId = 3434, buy = 16500 },
	{ itemName = "tower shield", clientId = 3428, buy = 8800 },
	{ itemName = "guardian shield", clientId = 3415, buy = 2200 },
	{ itemName = "dragon shield", clientId = 3416, buy = 4400 },
	{ itemName = "demon shield", clientId = 3420, buy = 33000 },
	{ itemName = "mastermind shield", clientId = 3414, buy = 55000 },
	{ itemName = "medusa shield", clientId = 3436, buy = 9900 },
	{ itemName = "paladin armor", clientId = 8063, buy = 16500 },
	{ itemName = "blue legs", clientId = 645, buy = 16500 },
	{ itemName = "focus cape", clientId = 8043, buy = 6600 },
	{ itemName = "golden armor", clientId = 3360, buy = 22000 },
	{ itemName = "golden helmet", clientId = 3365, buy = 462 },
	{ itemName = "golden legs", clientId = 3364, buy = 33000 },
	{ itemName = "golden boots", clientId = 3555, buy = 30000 },
	{ itemName = "steel boots", clientId = 3554, buy = 33000 },
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "wares", "offer" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Tenho armas e armaduras para vender. Diga {trade} para ver os itens.",
})

npcHandler:setMessage(MESSAGE_GREET, "Olá, |PLAYERNAME|! Tenho armas e armaduras à venda. Diga {trade} para conferir.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Até mais, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Até mais, |PLAYERNAME|!")
npcHandler:setMessage(MESSAGE_SENDTRADE, "Confira os itens disponíveis.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
