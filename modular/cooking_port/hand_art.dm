// The source PR has no in-hand frames for the new cookware/ingredients.
// Derive a small held rendering from that same item's original inventory art.
/obj/item/proc/cooking_port_hand_overlay(slot)
	var/image/held = image(icon, icon_state = icon_state)
	held.color = color
	held.transform = matrix().Scale(0.4)
	held.pixel_x = slot == WEAR_L_HAND ? 6 : -6
	held.pixel_y = -5
	return held

/obj/item/reagent_container/cooking/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/tortilla/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/raw_bacon/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/bacon/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/meat/patty/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/meat/patty_raw/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()

/obj/item/reagent_container/food/snacks/meat/ground_meat/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return cooking_port_hand_overlay(slot)
	return ..()
