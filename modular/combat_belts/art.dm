/obj/item/storage/belt/gun
	var/holster_underlay_icon

/obj/item/storage/belt/gun/combat_rig/post_skin_selection()
	. = ..()
	holster_underlay_icon = icon
	apply_combat_belt_art()

/obj/item/storage/belt/marine/smartgunner/post_skin_selection()
	. = ..()
	if(icon_state == "sgbelt_ammo")
		apply_combat_belt_art()

/obj/item/storage/belt/proc/apply_combat_belt_art()
	var/map_skin = has_gamemode_skin ? SSmapping.configs[GROUND_MAP].camouflage_type : "jungle"
	item_icons = item_icons.Copy()
	switch(map_skin)
		if("classic")
			icon = 'modular/combat_belts/icons/obj/items/clothing/belts/belts_by_map/classic.dmi'
			item_icons[WEAR_WAIST] = 'modular/combat_belts/icons/mob/humans/onmob/clothing/belts/belts_by_map/classic.dmi'
		if("desert")
			icon = 'modular/combat_belts/icons/obj/items/clothing/belts/belts_by_map/desert.dmi'
			item_icons[WEAR_WAIST] = 'modular/combat_belts/icons/mob/humans/onmob/clothing/belts/belts_by_map/desert.dmi'
		if("snow")
			icon = 'modular/combat_belts/icons/obj/items/clothing/belts/belts_by_map/snow.dmi'
			item_icons[WEAR_WAIST] = 'modular/combat_belts/icons/mob/humans/onmob/clothing/belts/belts_by_map/snow.dmi'
		if("urban")
			icon = 'modular/combat_belts/icons/obj/items/clothing/belts/belts_by_map/urban.dmi'
			item_icons[WEAR_WAIST] = 'modular/combat_belts/icons/mob/humans/onmob/clothing/belts/belts_by_map/urban.dmi'
		else
			icon = 'modular/combat_belts/icons/obj/items/clothing/belts/belts_by_map/jungle.dmi'
			item_icons[WEAR_WAIST] = 'modular/combat_belts/icons/mob/humans/onmob/clothing/belts/belts_by_map/jungle.dmi'
	item_state = icon_state
