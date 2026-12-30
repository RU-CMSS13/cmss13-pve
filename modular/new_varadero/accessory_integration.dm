/obj/item/clothing/accessory
	/// Null preserves native accessory rules; imported source items specify their own limit.
	var/worn_accessory_limit
	var/list/style_postfix

/obj/structure/bed/medevac_stretcher/prop/toggle_medevac_beacon(mob/user)
	if(prop)
		to_chat(user, SPAN_NOTICE("[src]'s beacon is locked in the [stretcher_activated ? "on" : "off"] position."))
		return
	return ..()

/mob/living
	var/varadero_hushed_until = 0

/mob/living/proc/set_hushed(amount)
	varadero_hushed_until = world.time + max(amount, 0)

/obj/item/weapon/gun/pistol/m1911/custom/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/gun_hush)

/obj/item/clothing/accessory/armband/mp
	icon = 'modular/new_varadero/icons/obj/items/clothing/accessory/armbands.dmi'
	accessory_icons = list(WEAR_BODY = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/armbands.dmi', WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/armbands.dmi')
	worn_accessory_limit = 2

/obj/item/clothing/accessory/armband/mp/get_inv_overlay()
	return image('modular/new_varadero/icons/obj/items/clothing/accessory/inventory_overlays/armbands.dmi', icon_state = icon_state)

/obj/item/clothing/accessory/patch/cec_patch
	icon = 'modular/new_varadero/icons/obj/items/clothing/accessory/patches.dmi'
	accessory_icons = list(WEAR_BODY = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/patches.dmi', WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/patches.dmi')
	item_icons = list(WEAR_AS_GARB = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/patches_flairs.dmi')

/obj/item/clothing/accessory/patch/uasquare
	icon = 'modular/new_varadero/icons/obj/items/clothing/accessory/patches.dmi'
	accessory_icons = list(WEAR_BODY = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/patches.dmi', WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/patches.dmi')
	item_icons = list(WEAR_AS_GARB = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/patches_flairs.dmi')

/obj/item/clothing/accessory/rosary/get_mob_overlay(mob/user, slot)
	if(istype(loc, /obj/item/clothing) && (slot == WEAR_BODY || slot == WEAR_JACKET))
		return overlay_image(accessory_icons[slot], item_state, color, RESET_COLOR)
	return ..()

/obj/item/clothing/accessory/rosary/get_inv_overlay()
	return image('modular/new_varadero/icons/obj/items/clothing/accessory/inventory_overlays/misc.dmi', icon_state = item_state)

/obj/item/clothing/accessory/rosary/attack_self(mob/user)
	return unique_action(user)

/obj/item/clothing/accessory/rosary/proc/unique_action(mob/user)
	if(!length(style_postfix))
		return
	var/current_index = 0
	for(var/index in 1 to length(style_postfix))
		if(item_state == "[initial(icon_state)]_[style_postfix[index]]")
			current_index = index
			break
	item_state = "[initial(icon_state)]_[style_postfix[(current_index % length(style_postfix)) + 1]]"
	if(item_state in icon_states(item_icons[WEAR_AS_GARB]))
		LAZYSET(item_state_slots, WEAR_AS_GARB, item_state)
	update_clothing_icon()
	if(istype(loc, /obj/item/clothing))
		var/obj/item/clothing/parent_clothing = loc
		parent_clothing.update_clothing_icon()
