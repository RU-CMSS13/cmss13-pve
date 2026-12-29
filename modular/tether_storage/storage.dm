/obj/item/storage
	var/allow_drop_retrieval = FALSE
	var/obj/item/slung_item
	var/sling_range = 4
	var/retrieval_name = "retrieval cable"
	var/tether_icon = "wire_rope"

/obj/item/storage/get_examine_text(mob/user)
	. = ..()
	if(storage_flags & STORAGE_ALLOW_DRAWING_METHOD_TOGGLE)
		. += SPAN_ORANGE("Ctrl + Click to swap storage drawing method.")
	if(allow_drop_retrieval)
		if(slung_item)
			. += SPAN_HELPFUL("[slung_item] is attached to the [retrieval_name].")
			. += SPAN_NOTICE("You can use the [name] in-hand to safely detach [slung_item].")
			if(iscarbon(user))
				var/obj/item/held_item = user.get_active_hand()
				if(held_item && (held_item.sharp || held_item.edge))
					. += SPAN_NOTICE("You can use [held_item] to cut the [retrieval_name] faster!")
		else
			. += SPAN_HELPFUL("You can insert an item into the [name] to use its [retrieval_name].")


/obj/item/storage/proc/unsling(forced = FALSE, cut = FALSE)
	if(!slung_item)
		return
	if(forced)
		if(cut)
			to_chat(loc, SPAN_WARNING("\The [retrieval_name] is cut from \the [slung_item]!"))
		else
			to_chat(loc, SPAN_WARNING("\The [retrieval_name] is forcibly detached from \the [slung_item]!"))
	slung_item.RemoveElement(/datum/element/drop_retrieval/storage, src)
	slung_item = null


/obj/item/storage/proc/sling_return(mob/living/carbon/human/user)
	if(!slung_item || !slung_item.loc)
		return FALSE
	if(slung_item.loc == user)
		return TRUE
	if(!isturf(slung_item.loc))
		return FALSE
	if(get_dist(slung_item, src) > sling_range)
		return FALSE
	if(handle_item_insertion(slung_item, TRUE))
		if(user)
			to_chat(user, SPAN_NOTICE("\The [slung_item] snaps back into [src]!"))
		return TRUE
	return FALSE


/obj/item/storage/proc/attempt_retrieval(mob/living/carbon/human/user)
	if(sling_return(user))
		return
	unsling()
	if(user && src.loc == user) // honestly dont know how this could happen
		to_chat(user, SPAN_WARNING("The [retrieval_name] of your [src] snaps back empty!"))


/obj/item/storage/proc/handle_retrieval(mob/living/carbon/human/user)
	if(slung_item && slung_item.loc == src)
		return
	addtimer(CALLBACK(src, PROC_REF(attempt_retrieval), user), 5 DECISECONDS, TIMER_UNIQUE|TIMER_NO_HASH_WAIT)


/obj/item/storage/proc/tether_storage_can_insert(obj/item/object, mob/user, stop_messages)
	if(!allow_drop_retrieval)
		return TRUE
	if(slung_item && slung_item != object)
		if(!stop_messages)
			to_chat(user, SPAN_WARNING("[slung_item] is already attached to the [retrieval_name]."))
		return FALSE
	if(!slung_item && (SEND_SIGNAL(object, COMSIG_DROP_RETRIEVAL_CHECK) & COMPONENT_DROP_RETRIEVAL_PRESENT))
		if(!stop_messages)
			to_chat(user, SPAN_WARNING("[object] already has a retrieval system."))
		return FALSE
	return TRUE
/obj/item/storage/proc/tether_storage_insert(obj/item/object, prevent_warning, mob/user)
	if(!allow_drop_retrieval || slung_item)
		return
	slung_item = object
	slung_item.AddElement(/datum/element/drop_retrieval/storage, src)
	if(!prevent_warning && user)
		to_chat(user, SPAN_HELPFUL("You attach the [retrieval_name] to [object]."))
/obj/item/storage/proc/tether_storage_self(mob/user)
	if(!allow_drop_retrieval || !slung_item)
		return FALSE
	to_chat(user, SPAN_NOTICE("You retract the [retrieval_name] from [slung_item]."))
	unsling()
	return TRUE
