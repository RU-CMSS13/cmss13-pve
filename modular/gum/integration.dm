/proc/gum_taste_reagents(mob/target, datum/reagents/tasted)
	var/list/reagent_weights = list()
	for(var/datum/reagent/reagent as anything in tasted.reagent_list)
		var/weight = round(reagent.volume * 1000, 1)
		if(weight > 0)
			reagent_weights[reagent] = weight
	if(!length(reagent_weights))
		return
	var/datum/reagent/chosen_reagent = pick_weight(reagent_weights)
	to_chat(target, SPAN_NOTICE("You taste [chosen_reagent.flavor ? chosen_reagent.flavor : chosen_reagent]."))

/obj/item/proc/can_be_inserted_into_storage()
	return TRUE

/obj/effect/decal/cleanable
	var/cleaning_reagents_needed = CLEANABLE_BY_WATER|CLEANABLE_BY_CLEANER|CLEANABLE_BY_SOAP

/obj/effect/decal/cleanable/proc/gum_allows_cleanup(cleaning_reagent, override)
	return override || ((cleaning_reagent == "water" || isnull(cleaning_reagent)) && (cleaning_reagents_needed & CLEANABLE_BY_WATER)) || (cleaning_reagent == "cleaner" && (cleaning_reagents_needed & CLEANABLE_BY_CLEANER)) || (cleaning_reagent == "soap" && (cleaning_reagents_needed & CLEANABLE_BY_SOAP))

/obj/structure/surface/table
	var/list/stuck_gums = list()

/obj/structure/surface/table/get_examine_text(mob/user)
	. = ..()
	if(flipped && length(stuck_gums))
		. += SPAN_WARNING("Looks like someones stuck some gum under it! Gross!")

/obj/structure/surface/table/proc/gum_flip(direction)
	for(var/obj/item/reagent_container/food/gum/wad as anything in stuck_gums.Copy())
		if(QDELETED(wad))
			stuck_gums -= wad
			continue
		wad.forceMove(get_turf(src))
		wad.layer = layer + 0.01
		if(direction == SOUTH)
			wad.alpha = 150
		if(direction == EAST)
			wad.pixel_x = 12
		if(direction == WEST)
			wad.pixel_x = -12

/obj/structure/surface/table/proc/gum_unflip()
	for(var/obj/item/reagent_container/food/gum/wad as anything in stuck_gums)
		wad.forceMove(src)

/mob/living/carbon/human/proc/gum_clean_face(cleaning_reagent)
	if(cleaning_reagent != "soap" && cleaning_reagent != "cleaner")
		return FALSE
	for(var/obj/bubblegum_bubble/gummy_mess in vis_contents.Copy())
		if(gummy_mess.popped)
			vis_contents -= gummy_mess
			qdel(gummy_mess)
			. = TRUE

/mob/living/carbon/human/proc/gum_examine_face()
	for(var/obj/bubblegum_bubble/gum_bubble in vis_contents)
		if(gum_bubble.popped)
			return SPAN_WARNING("A burst gum bubble covers [src]'s face! That isn't coming off with only water..\n")
		return "[src] is chewing gum!\n"
