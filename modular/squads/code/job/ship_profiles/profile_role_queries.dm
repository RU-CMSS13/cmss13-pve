/datum/authority/branch/role/proc/get_active_ship_lowpop_roles()
	switch(MAIN_SHIP_PLATOON)
		if(/datum/squad/marine/iasf, /datum/squad/marine/rust_rat, /datum/squad/marine/marsoc)
			var/datum/modular_ship_platoon_profile/profile = get_ship_platoon_profile_datum(MAIN_SHIP_PLATOON)
			return profile.get_lowpop_roles()
	return GLOB.platoon_to_role_list[MAIN_SHIP_PLATOON]
