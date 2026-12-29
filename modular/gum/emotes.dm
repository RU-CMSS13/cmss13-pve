////////////////////// Bubblegum emotes //////////////////////

/datum/emote/living/carbon/human/blow_bubble
	key = "blowbubble"
	emote_type = EMOTE_VISIBLE
	cooldown = 5 SECONDS

/datum/emote/living/carbon/human/blow_bubble/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	. = ..()
	if(!.)
		return FALSE
	if(!istype(user.wear_mask, /obj/item/reagent_container/food/gum))
		if(intentional)
			to_chat(user, SPAN_WARNING("You need to be chewing gum to blow a bubble!"))
		return FALSE
	return TRUE

/datum/emote/living/carbon/human/blow_bubble/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	var/mob/living/carbon/human/human_user = user
	var/obj/item/reagent_container/food/gum/gum = human_user.wear_mask
	gum.update_icon()
	gum.blow_bubble(human_user)


/datum/emote/living/carbon/human/blow_bubbles
	key = "blowbubbles"
	emote_type = EMOTE_VISIBLE
	cooldown = 1 MINUTES

/datum/emote/living/carbon/human/blow_bubbles/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	. = ..()
	if(!.)
		return FALSE
	if(!istype(user.wear_mask, /obj/item/reagent_container/food/gum))
		if(intentional)
			to_chat(user, SPAN_WARNING("You need to be chewing gum to blow bubbles!"))
		return FALSE
	return TRUE

/datum/emote/living/carbon/human/blow_bubbles/run_emote(mob/user, params, type_override, intentional)
	. = ..()

	var/mob/living/carbon/human/human_user = user
	var/obj/item/reagent_container/food/gum/gum = human_user.wear_mask
	gum.blow_bubbles(human_user)


/datum/emote/living/carbon/human/stop_blowing
	key = "stopblowing"
	emote_type = EMOTE_VISIBLE

/datum/emote/living/carbon/human/stop_blowing/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	. = ..()
	if(!.)
		return FALSE
	if(!istype(user.wear_mask, /obj/item/reagent_container/food/gum))
		if(intentional)
			to_chat(user, SPAN_WARNING("You need to be chewing gum to blow bubbles!"))
		return FALSE
	return TRUE

/datum/emote/living/carbon/human/stop_blowing/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	var/mob/living/carbon/human/human_user = user
	var/obj/item/reagent_container/food/gum/gum = human_user.wear_mask
	gum.stop_blowsing()
