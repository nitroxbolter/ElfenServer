-- Waypoint destinations. Add new entries here; the client list is built from
-- this table, so no client module edit is needed when adding a destination.
-- A waypoint can require one or more completed bestiary entries. Every race ID
-- in bestiaryRaceIds must be complete. Storage and bestiary requirements are
-- combined (both must pass when both are configured). Set storage = nil to
-- leave out a storage requirement.
-- outfit is optional. Use the creature's lookType as type; head/body/legs/feet
-- and addons can be added for outfits with customizable colors.

return {
	-- Action ID assigned to every floor tile that should open the waypoint list.
	triggerActionId = 56001,
	-- true: destinations with bestiaryRaceIds require all listed entries complete.
	-- false: ignore bestiary requirements; storage requirements still apply.
	requireBestiary = false,

	waypoints = {
		{
			id = "thais",
			name = "Thais",
			position = { x = 32369, y = 32235, z = 7 },
			outfit = { type = 21 }, -- Rat
			storage = nil,
		},
		{
			id = "skeletin",
			name = "Skeletin",
			position = { x = 33110, y = 32388, z = 7 },
			outfit = { type = 33 }, -- Skeleton
		},
		{
			id = "werelion",
			name = "Werelion",
			position = { x = 33137, y = 32328, z = 12 },
			outfit = { type = 1301, head = 58, body = 2, legs = 94, feet = 10, addons = 3 }, -- Werelion
			bestiaryRaceIds = { 1965 }, -- Werelion
		},
		{
			id = "prision",
			name = "Prision",
			position = { x = 33565, y = 32436, z = 8 },
			outfit = { type = 298 }, -- Jailer
			bestiaryRaceIds = { 285 }, -- Dark Torturer
		},
		{
			id = "falcon_bastion",
			name = "Falcon Bastion",
			position = { x = 33363, y = 31341, z = 7 },
			outfit = { type = 1071, head = 57, body = 96, legs = 38, feet = 105, addons = 1 }, -- Falcon Knight
			bestiaryRaceIds = { 1646, 1647 }, -- Falcon Knight + Falcon Paladin
		},
		{
			id = "cobra_bastion",
			name = "Cobra Bastion",
			position = { x = 33392, y = 32624, z = 7 },
			outfit = { type = 1217, head = 2, body = 2, legs = 77, feet = 19, addons = 1 }, -- Cobra Assassin
			bestiaryRaceIds = { 1775, 1776 }, -- Cobra Assassin + Cobra Scout
		},
		{
			id = "ferumbras_paths",
			name = "Caminhos Ferumbras",
			position = { x = 33323, y = 32319, z = 12 },
			outfit = { type = 35 }, -- Demon
		},
		{
			id = "summer_court",
			name = "Summer Court",
			position = { x = 33667, y = 32234, z = 7 },
			outfit = { type = 1137, head = 114, body = 93, legs = 3, feet = 83, addons = 1 }, -- Crazed Summer Vanguard
			bestiaryRaceIds = { 1733 }, -- Crazed Summer Rearguard
		},
		{
			id = "winter_court",
			name = "Winter Court",
			position = { x = 33673, y = 32146, z = 7 },
			outfit = { type = 1137, head = 8, body = 67, legs = 8, feet = 1, addons = 1 }, -- Crazed Winter Vanguard
			bestiaryRaceIds = { 1731 }, -- Crazed Winter Rearguard
		},
		{
			id = "true_asura",
			name = "True Asura",
			position = { x = 32876, y = 32819, z = 10 },
			outfit = { type = 1068, head = 114, body = 94, legs = 79, feet = 121, addons = 1 }, -- True Dawnfire Asura
			bestiaryRaceIds = { 1621 }, -- True Midnight Asura
		},
		{
			id = "livraria",
			name = "Livraria",
			position = { x = 32513, y = 32533, z = 12 },
			outfit = { type = 1066 }, -- Biting Book
			bestiaryRaceIds = { 1664 }, -- Icecold Book
		},
		{
			id = "soul_war",
			name = "Soul War",
			position = { x = 33621, y = 31425, z = 10 },
			outfit = { type = 1299 }, -- Brachiodemon
		},
	},
}
