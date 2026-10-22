local DropLoot = CreatureEvent("DropLoot")
function DropLoot.onDeath(player, corpse)
	local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
	if backpack then
		if not corpse or not backpack:moveTo(corpse) then
			backpack:remove()
		end
	end

	return true
end
DropLoot:register()

local login = CreatureEvent("DropLogin")
function login.onLogin(player)
	player:registerEvent("DropLoot")
	return true
end
login:register()
