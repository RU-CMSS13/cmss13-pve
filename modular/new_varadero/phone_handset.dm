/obj/item/phone/varadero
	parent_type = /obj/item
	name = "telephone"
	icon = 'modular/new_varadero/icons/obj/structures/phone.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/tools_lefthand.dmi',
		WEAR_R_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/tools_righthand.dmi'
	)
	icon_state = "rpb_phone"

	w_class = SIZE_LARGE

	var/obj/structure/transmitter/attached_to
	var/datum/effects/tethering/tether_effect

	var/raised = FALSE
	var/can_be_raised = TRUE


/obj/item/phone/varadero/Initialize(mapload)
	. = ..()
	if(istype(loc, /obj/structure/transmitter))
		attach_to(loc)


/obj/item/phone/varadero/Destroy()
	remove_attached()
	return ..()


/obj/item/phone/varadero/proc/handle_speak(mob/speaking, message, datum/language/L)
	SIGNAL_HANDLER

	if(!attached_to || loc == attached_to)
		UnregisterSignal(speaking, COMSIG_LIVING_SPEAK)
		return

	attached_to.handle_speak(message, L, speaking)


/obj/item/phone/varadero/proc/handle_hear(message, datum/language/L, mob/speaking)
	if(!attached_to)
		return

	var/obj/structure/transmitter/T = attached_to.get_calling_phone()

	if(!T)
		return

	if(!ismob(loc))
		return

	var/loudness = 0
	if(raised)
		loudness = 3

	var/mob/M = loc
	var/vname = T.phone_id

	if(M == speaking)
		vname = attached_to.phone_id

	M.hear_radio(
		message, "says", L, part_a = "<span class='purple'><span class='name'>",
		part_b = "</span><span class='message'> ", vname = vname,
		speaker = speaking, command = loudness, no_paygrade = TRUE)


/obj/item/phone/varadero/proc/attach_to(obj/structure/transmitter/to_attach)
	if(!istype(to_attach))
		return

	remove_attached()

	attached_to = to_attach



/obj/item/phone/varadero/proc/remove_attached()
	attached_to = null
	reset_tether()


/obj/item/phone/varadero/proc/reset_tether()
	SIGNAL_HANDLER
	if (tether_effect)
		UnregisterSignal(tether_effect, COMSIG_PARENT_QDELETING)
		if(!QDESTROYING(tether_effect))
			qdel(tether_effect)
		tether_effect = null
	on_beam_removed()


/obj/item/phone/varadero/attack_hand(mob/user)
	if(attached_to && get_dist(user, attached_to) > attached_to.range)
		return FALSE
	return ..()



/obj/item/phone/varadero/proc/on_beam_removed()
	if(!attached_to)
		return

	if(loc == attached_to)
		return

	if(get_dist(attached_to, src) > attached_to.range || !tether_phone_same_level(attached_to, src))
		attached_to.recall_phone()
		return

	var/atom/tether_to = src

	if(loc != get_turf(src))
		tether_to = loc
		if(tether_to.loc != get_turf(tether_to))
			attached_to.recall_phone()
			return

	var/atom/tether_from = attached_to

	if(attached_to.tether_holder)
		tether_from = attached_to.tether_holder

	if(tether_from == tether_to)
		return

	var/list/tether_effects = apply_tether(tether_from, tether_to, range = attached_to.range, icon = "wire", always_face = FALSE)
	tether_effect = tether_effects["tetherer_tether"]
	RegisterSignal(tether_effect, COMSIG_PARENT_QDELETING, PROC_REF(reset_tether))


/obj/item/phone/varadero/attack_self(mob/user)
	..()
	if(can_be_raised)
		if(raised)
			set_raised(FALSE, user)
			to_chat(user, SPAN_NOTICE("You lower [src]."))
		else
			set_raised(TRUE, user)
			to_chat(user, SPAN_NOTICE("You raise [src] to your ear."))
	else
		set_raised(TRUE, user)



/obj/item/phone/varadero/proc/set_raised(to_raise, mob/living/carbon/human/H)
	if(!istype(H))
		return

	if(!can_be_raised)
		return

	if(!to_raise)
		raised = FALSE
		item_state = "rpb_phone"

		var/obj/item/device/radio/R = H.get_type_in_ears(/obj/item/device/radio)
		R?.on = TRUE
	else
		raised = TRUE
		item_state = "rpb_phone_ear"

		var/obj/item/device/radio/R = H.get_type_in_ears(/obj/item/device/radio)
		R?.on = FALSE

	H.update_inv_r_hand()
	H.update_inv_l_hand()


/obj/item/phone/varadero/dropped(mob/user)
	. = ..()
	UnregisterSignal(user, COMSIG_LIVING_SPEAK)

	set_raised(FALSE, user)
	var/scout_helmet = text2path("/obj/item/clothing/head/helmet/marine/radio_helmet/scout")
	if(scout_helmet && istype(attached_to.loc, scout_helmet))
		if(attached_to != loc)
			attached_to.recall_phone()




/obj/item/phone/varadero/on_enter_storage(obj/item/storage/S)
	. = ..()
	if(attached_to)
		attached_to.recall_phone()


/obj/item/phone/varadero/pickup(mob/user)
	. = ..()
	RegisterSignal(user, COMSIG_LIVING_SPEAK, PROC_REF(handle_speak))


/obj/item/phone/varadero/forceMove(atom/dest)
	. = ..()
	if(.)
		reset_tether()
