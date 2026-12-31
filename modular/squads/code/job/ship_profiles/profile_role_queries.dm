/datum/authority/branch/role/proc/get_active_ship_lowpop_roles()
	switch(MAIN_SHIP_PLATOON)
		if(/datum/squad/marine/iasf, /datum/squad/marine/rust_rat, /datum/squad/marine/marsoc)
			var/datum/modular_ship_platoon_profile/profile = get_ship_platoon_profile_datum(MAIN_SHIP_PLATOON)
			return profile.get_lowpop_roles()
	return GLOB.platoon_to_role_list[MAIN_SHIP_PLATOON]

/datum/authority/branch/role/proc/refresh_ship_lobby_roles()
	var/list/ship_roles = get_active_ship_lowpop_roles()
	GLOB.gamemode_roles["Distress Signal: Lowpop"] = ship_roles
	GLOB.gamemode_roles["Distress Signal: Lowpop (No Spawn)"] = ship_roles
	GLOB.gamemode_roles["Distress Signal"] = get_active_ship_distress_roles()

/datum/authority/branch/role/proc/get_active_ship_distress_roles()
	if(MAIN_SHIP_PLATOON == /datum/squad/marine/marsoc)
		var/datum/modular_ship_platoon_profile/profile = get_ship_platoon_profile_datum(MAIN_SHIP_PLATOON)
		return profile.get_distress_roles()
	return GLOB.ROLES_DISTRESS_SIGNAL
