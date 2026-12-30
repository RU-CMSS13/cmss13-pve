//========================//=LACN=\\=============================\\
//===============================================================\\


//===============================================================\\


/obj/item/clothing/suit/storage/marine/light/vest/lacn
	name = "\improper AF2 flak armor"
	desc = "A distant cousin of the USCM's M3-VL pattern flak vest, designed for usage by the Fusiliers of the lacn and primarly intended for usage in shipside engagements. Protects the chest from ballistics, bladed objects and accidents. It also has a small leather pouch strapped to it for limited storage."
	icon_state = "lacn_armor"
	item_state = "lacn_armor"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UA.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UA.dmi'
	)

	flags_armor_protection = BODY_FLAG_CHEST|BODY_FLAG_GROIN|BODY_FLAG_LEGS // no bracers = no arm protection
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW
	armor_bullet = CLOTHING_ARMOR_MEDIUM
	armor_bio = CLOTHING_ARMOR_MEDIUMLOW
	armor_internaldamage = CLOTHING_ARMOR_LOW
	movement_compensation = SLOWDOWN_ARMOR_LIGHT
	flags_atom = NO_SNOW_TYPE|NO_NAME_OVERRIDE
	storage_slots = 3


/obj/item/clothing/suit/storage/jacket/marine/lacn/flight
	name = "\improper AF1-M4 flak vest"
	desc = "A distant cousin of the USCM's M70 flak jacket, designed for usage by areospace crews and pilots of the lacn. Protects the chest from ballistics, bladed objects and accidents. It also has a small leather pouch strapped to it for limited storage."
	icon_state = "lacn_flight"
	item_state = "lacn_flight"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UA.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UA.dmi'
	)

	blood_overlay_type = "armor"
	flags_armor_protection = BODY_FLAG_CHEST
	flags_cold_protection = BODY_FLAG_CHEST
	flags_heat_protection = BODY_FLAG_CHEST
	flags_bodypart_hidden = BODY_FLAG_CHEST
	armor_melee = CLOTHING_ARMOR_VERYLOW //XvH victim
	armor_bullet = CLOTHING_ARMOR_MEDIUMLOW //HvH demon
	armor_bomb = CLOTHING_ARMOR_MEDIUMLOW
	armor_bio = CLOTHING_ARMOR_VERYLOW
	armor_rad = CLOTHING_ARMOR_NONE
	armor_laser = CLOTHING_ARMOR_NONE
	armor_energy = CLOTHING_ARMOR_NONE
	armor_internaldamage = CLOTHING_ARMOR_LOW
	flags_atom = NO_SNOW_TYPE
	slowdown =  SLOWDOWN_ARMOR_VERY_LIGHT
	has_buttons = FALSE
	storage_slots = 3
	time_to_unequip = 0.5 SECONDS
	time_to_equip = 1 SECONDS
	siemens_coefficient = 0.7
	uniform_restricted = null


/obj/item/clothing/suit/storage/marine/light/vest/lacn/police
	name = "\improper AF2-P flak armor"
	desc = "A distant cousin of the USCM's M3-VL pattern flak vest, designed for usage by the Army Policia of the lacn and primarly intended for usage in shipside engagements. Protects the chest from ballistics, bladed objects and accidents. It also has a small leather pouch strapped to it for limited storage."
	icon_state = "lacn_police"
	item_state = "lacn_police"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UA.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UA.dmi'
	)

	armor_bullet = CLOTHING_ARMOR_MEDIUMHIGH


/obj/item/clothing/suit/storage/webbing/brown/lacn
	icon_state = "lacn_extwebbing"
	item_state = "lacn_extwebbing"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UA.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UA.dmi'
	)


/obj/item/clothing/suit/storage/jacket/marine/lacn/bridgecoat
	name = "\improper LACN commander bridge coat"
	desc = "A heavy coat custom fitted for an LACN Commander. Much like bridge coats of the USCM it too is based on a classical design, this coat is quite nice on cold nights in the Air conditioned CIC or a miserable cold night on a barren world."
	icon_state = "lacn_bridge_coat"
	item_state = "lacn_bridge_coat"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UA.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UA.dmi'
	)

	blood_overlay_type = "coat"
	flags_armor_protection = BODY_FLAG_CHEST|BODY_FLAG_GROIN|BODY_FLAG_ARMS
	flags_cold_protection = BODY_FLAG_CHEST|BODY_FLAG_GROIN|BODY_FLAG_ARMS
	flags_bodypart_hidden = BODY_FLAG_CHEST|BODY_FLAG_ARMS
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW
	armor_bullet = CLOTHING_ARMOR_MEDIUMLOW
	armor_energy = CLOTHING_ARMOR_LOW
	armor_bomb = CLOTHING_ARMOR_LOW
	armor_bio = CLOTHING_ARMOR_LOW
	armor_internaldamage = CLOTHING_ARMOR_LOW
	flags_atom = NO_SNOW_TYPE
	has_buttons = FALSE
