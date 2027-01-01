/obj/item/tool/yautja_cleaner
	name = "cleanser gel vial"
	desc = "A small vial containing a liquid capable of dissolving the gear of the fallen whilst in the field."
	icon = 'icons/obj/items/hunter/pred_gear.dmi'
	icon_state = "dissolving_vial"
	force = 0
	throwforce = 1
	w_class = SIZE_SMALL
	flags_item = ITEM_PREDATOR
	black_market_value = 150


/obj/item/tool/yautja_cleaner/afterattack(obj/item/target, mob/user, proximity)
	if(!isitem(target))
		return
	if(loc != user) //Early returns if the cleaner has been inserted into a container. Whether or not this happens is based on the user's intent; see storage.dm for info.
		return
	if(!can_dissolve(target, user))
		return
	handle_dissolve(target, user)

///Checks for permission and items unallowed to be dissolved.
/obj/item/tool/yautja_cleaner/proc/can_dissolve(obj/item/target, mob/user)
	if(!HAS_TRAIT(user, TRAIT_YAUTJA_TECH))
		to_chat(user, SPAN_WARNING("You have no idea what this even does."))
		return FALSE
	if(HAS_TRAIT(target, "yautja_gel_dissolving"))
		to_chat(user, SPAN_WARNING("\The [target] is already covered in dissolving gel."))
		return FALSE
	if(HAS_TRAIT(user,TRAIT_CLOAKED))
		to_chat(user, SPAN_WARNING("It would not be safe to attempt this while cloaked!"))
		return FALSE
	if(target.anchored)
		to_chat(user, SPAN_WARNING("\The [target] cannot be moved by any means, why dissolve it?"))
		return FALSE
	if(isliving(target.loc))
		to_chat(user, SPAN_WARNING("You cannot dissolve the [target] while it is being held."))
		return
	if(istype(target, /obj/item/tool/yautja_cleaner))
		to_chat(user, SPAN_WARNING("You cannot dissolve more dissolving fluid."))
		return FALSE
	return TRUE

///Actual action of using the vial on an item.
/obj/item/tool/yautja_cleaner/proc/handle_dissolve(obj/item/target, mob/user)
	user.visible_message(SPAN_DANGER("[user] uncaps a vial and begins to pour out a vibrant blue liquid over [target]!"),
					SPAN_NOTICE("You begin to spread dissolving gel onto [target]!"))
	if(!do_after(user, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE))
		user.visible_message(SPAN_WARNING("[user] stops pouring liquid on to [target]!"),
					SPAN_NOTICE("You decide not to cover [target] with dissolving gel."))
		return
	if(QDELETED(target) || !can_dissolve(target, user) || get_dist(target, user) > 1) //Late check to ensure the item hasn't moved out of range.
		return
	user.visible_message(SPAN_DANGER("[user] pours blue liquid all over [target]!"),
				SPAN_NOTICE("You cover [target] with dissolving gel!"))
	var/image/dissolving_image = image(icon, icon_state = "dissolving_gel")
	target.overlays += dissolving_image
	playsound(target.loc, 'sound/effects/acid_sizzle4.ogg', 25)
	QDEL_IN(target, 15 SECONDS)
	ADD_TRAIT(target, "yautja_gel_dissolving", TRAIT_SOURCE_ITEM)
	log_attack("[key_name(user)] dissolved [target] with Yautja Cleaner.")
