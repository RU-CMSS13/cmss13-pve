GLOBAL_DATUM_INIT(twe_tacmap_status, /datum/tacmap/drawing/status_tab_view/twe, new)

/datum/tacmap/drawing/status_tab_view/twe/New()
	. = ..()
	allowed_flags = MINIMAP_FLAG_TWE

/mob/living/carbon/human/proc/ship_status_map()
	if(faction == FACTION_TWE || faction == FACTION_IASF)
		return GLOB.twe_tacmap_status
	if(istype(assigned_squad, /datum/squad/marine/rust_rat))
		return GLOB.rust_rat_tacmap_status
