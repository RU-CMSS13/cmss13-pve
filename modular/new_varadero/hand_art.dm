// Original hand frames from pinned source 6d8a2d57f7.
GLOBAL_LIST_INIT(varadero_original_hand_art, list(
	/obj/item/clothing/glasses/regular/hipster = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/glasses_lefthand.dmi', "hipster_glasses"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/glasses_righthand.dmi', "hipster_glasses")),
	/obj/item/clothing/gloves/marine/brown = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_lefthand.dmi', "brown"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_righthand.dmi', "brown")),
	/obj/item/reagent_container/spray/pepper = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/security_lefthand.dmi', "pepperspray"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/security_righthand.dmi', "pepperspray")),
	/obj/item/device/radio = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_lefthand.dmi', "walkietalkie"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_righthand.dmi', "walkietalkie")),
	/obj/item/clothing/mask/surgical = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/masks_lefthand.dmi', "sterile"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/masks_righthand.dmi', "sterile")),
	/obj/item/clothing/glasses/hud/health = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/glasses_lefthand.dmi', "healthhud"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/glasses_righthand.dmi', "healthhud")),
	/obj/item/storage/belt/medical/full/with_defib_and_analyzer = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/masks_lefthand.dmi', "medical"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/masks_righthand.dmi', "medical")),
	/obj/item/device/assembly/igniter = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_lefthand.dmi', "igniter"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_righthand.dmi', "igniter")),
	/obj/item/device/assembly/timer = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_lefthand.dmi', "timer"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/devices_righthand.dmi', "timer")),
	/obj/item/clothing/suit/storage/hazardvest/yellow = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/suits_lefthand.dmi', "hazard_yellow"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/suits_righthand.dmi', "hazard_yellow")),
	/obj/item/clothing/shoes/laceup = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_lefthand.dmi', "laceups"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_righthand.dmi', "laceups")),
	/obj/item/storage/beer_pack = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi', "souto_classic"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/items/food_righthand.dmi', "souto_classic")),
	/obj/item/clothing/shoes/sandal = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_lefthand.dmi', "sandals"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/boots_righthand.dmi', "sandals")),
	/obj/item/clothing/suit/storage/hazardvest/blue = list(WEAR_L_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/suits_lefthand.dmi', "hazard_blue"), WEAR_R_HAND = list('modular/new_varadero/icons/mob/humans/onmob/inhands/clothing/suits_righthand.dmi', "hazard_blue")),
))

/obj/item/proc/varadero_original_hand(slot, state)
	var/list/slots = GLOB.varadero_original_hand_art[type]
	var/list/art = slots?[slot]
	if(art && art[2] == state)
		return art[1]
	return null
