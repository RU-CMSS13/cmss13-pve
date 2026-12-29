/obj/item/storage/fancy/cigarettes/belomor
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)
/obj/item/storage/fancy/cigar/spanish
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigars.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)
/obj/item/cigar_packet
	item_state = "cigar2_off"
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)
/obj/item/trash/spanish_cigar
	icon = 'modular/smoking_port/icons/obj/items/trash.dmi'
/obj/structure/machinery/vending/cigarette/upp
	icon = 'modular/smoking_port/icons/obj/structures/machinery/vending.dmi'
/obj/item/clothing/head/proc/smoking_port_garb_icon(state)
	if(state in list("hat_cig_belomor", "hat_cig_redstar", "hat_cig_elite", "hat_cig_camel", "hat_cig_laikapacket", "helmet_cig_belomor", "helmet_cig_redstar", "helmet_cig_elite", "helmet_cig_camel", "helmet_cig_laikapacket"))
		return 'modular/smoking_port/icons/mob/humans/onmob/clothing/helmet_garb/smoking.dmi'
	return 'icons/mob/humans/onmob/helmet_garb.dmi'

/obj/item/storage/fancy/cigarettes/red_star
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)

/obj/item/storage/fancy/cigarettes/air_force_one
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)

/obj/item/storage/fancy/cigarettes/camel
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)

/obj/item/storage/fancy/cigarettes/laika
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)

/obj/item/clothing/mask/cigarette/pipe
	icon = 'icons/obj/items/clothing/masks.dmi'
/obj/item/clothing/mask/cigarette/fluff/ghostdex
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigars.dmi'
	icon_off = "cigar2_off"
