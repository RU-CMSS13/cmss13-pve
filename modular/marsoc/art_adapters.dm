/obj/item/proc/marsoc_hand_art(mob/user, slot, state)
	if(slot != WEAR_L_HAND && slot != WEAR_R_HAND)
		return null
	var/hand_icon = slot == WEAR_L_HAND ? 'modular/marsoc/icons/items_left.dmi' : 'modular/marsoc/icons/items_right.dmi'
	if(ishuman(user))
		var/mob/living/carbon/human/human = user
		return human.species.get_offset_overlay_image(FALSE, hand_icon, state, color, slot)
	return overlay_image(hand_icon, state, color, RESET_COLOR)

/obj/item/clothing/accessory/health/ceramic_plate/marine/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "plate_marsoc") || ..()

/obj/item/clothing/accessory/patch/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "marsoc_patch") || ..()

/obj/item/clothing/under/marine/veteran/marsoc/lighter/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "d_marine_jumpsuit") || ..()

/obj/item/device/radio/marsoc_civilian/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "radio") || ..()

/obj/item/storage/pouch/tools/tactical/marsoc/get_mob_overlay(mob/user, slot)
	return marsoc_hand_art(user, slot, "soctools") || ..()
