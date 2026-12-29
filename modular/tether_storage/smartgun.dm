/obj/item/clothing/suit
	var/armature_icon = "wire_rope"
	var/armature_range = 2
	var/obj/item/weapon/gun/smartgun/connected_gun

/obj/item/clothing/suit/storage/marine/smartgunner
	//var/gyroscopic_armature = "potato_arm"
	armature_icon = "wire_rope"
	armature_range = 2

	/// the smartie thats currently connected via tethering
	connected_gun = null

/obj/item/clothing/suit/storage/marine/smartgunner/get_examine_text(mob/user)
	. = ..()

	if(connected_gun)
		. += SPAN_HELPFUL("The [src] is connected to [connected_gun] via the gyroscopic armature.")

/obj/item/clothing/suit/storage/marine/smartgunner/Destroy()
	connected_gun?.detach_harness()
	return ..()

/obj/item/clothing/suit/storage/marine/smartgunner/attackby(obj/item/attacking_object, mob/user)
	if(istype(attacking_object, /obj/item/device/multitool) && connected_gun)
		connected_gun.attempt_disconnect_harness(user, src)
		return TRUE

	return ..()


// SMARTGUN RETRIEVAL START (or whats essentially just a very stripped down initial version of drop_retrieval.dm)

/datum/element/drop_retrieval/smartgun
	parent_type = /datum/element/drop_retrieval/gun
	id_arg_index = 3
	compatible_types = list(/obj/item/weapon/gun/smartgun)
	var/obj/item/weapon/gun/smartgun/gun
	var/obj/item/clothing/suit/harness
	var/datum/effects/tethering/active_tether
	var/armature_icon
	var/armature_range

/datum/element/drop_retrieval/smartgun/Attach(datum/target, slot, obj/item/clothing/suit/new_harness, icon, range)
	. = ..(target, slot)
	if(.)
		return
	gun = target
	harness = new_harness
	armature_icon = icon
	armature_range = range
	RegisterSignal(target, COMSIG_MOVABLE_MOVED, PROC_REF(check_tether))
	RegisterSignal(harness, COMSIG_MOVABLE_MOVED, PROC_REF(harness_moved))
	RegisterSignal(harness, COMSIG_DROP_RETRIEVAL_CHECK, PROC_REF(dr_check))

/datum/element/drop_retrieval/smartgun/Detach(datum/source, force)
	if(active_tether)
		UnregisterSignal(active_tether, COMSIG_PARENT_QDELETING)
		QDEL_NULL(active_tether)
	UnregisterSignal(source, list(COMSIG_MOVABLE_MOVED, COMSIG_ITEM_HOLSTER))
	if(harness)
		UnregisterSignal(harness, list(COMSIG_MOVABLE_MOVED, COMSIG_DROP_RETRIEVAL_CHECK))
	gun = null
	harness = null
	return ..()

/datum/element/drop_retrieval/smartgun/dropped(obj/item/weapon/gun/smartgun/smartie, mob/user)
	. = ..()
	maintain_tether()

/datum/element/drop_retrieval/smartgun/proc/check_tether(atom/movable/source)
	SIGNAL_HANDLER

	if(active_tether)
		if(source.loc == harness)
			QDEL_NULL(active_tether)
			return
		var/atom/current_target = active_tether.tethered?.affected_atom
		var/atom/desired_target = get_tether_target()
		if(current_target != desired_target)
			qdel(active_tether)

	maintain_tether()

/datum/element/drop_retrieval/smartgun/proc/harness_moved(datum/source)
	SIGNAL_HANDLER

	if(active_tether)
		var/atom/current_anchor = active_tether.affected_atom
		var/atom/desired_anchor = get_anchor()
		if(current_anchor != desired_anchor)
			qdel(active_tether)

	maintain_tether()

/datum/element/drop_retrieval/smartgun/proc/tether_deleted(datum/source)
	SIGNAL_HANDLER

	if(active_tether == source)
		active_tether = null

	maintain_tether()

/datum/element/drop_retrieval/smartgun/proc/maintain_tether()
	if(active_tether)
		return

	if(!gun || gun.loc == harness)
		return

	var/atom/anchor = get_anchor()
	var/atom/target = get_tether_target()

	if(!anchor || !target || anchor == target) // lets not tether to self
		return

	if(anchor.z != target.z || get_dist(anchor, target) > armature_range) // really annoying edgecase code i needed to do here if the storage item is picked up farther than the armature_range yet phone.dm has this handled safely somehow, probably some element limitation or something w/e - nihi
		if(istype(target, /obj/structure/closet))
			gun?.detach_harness() // unsling as at this point as theyre deliberately trying something
			return

		if(anchor.z == target.z && get_dist(anchor, target) <= armature_range + 1 && step_towards(target, anchor))
			if(QDELETED(anchor))
				return
			if(!QDELETED(anchor) && iscarbon(anchor))
				var/mob/living/carbon/tetherer = anchor
				tetherer.Slow(1)
			if(!QDELETED(anchor) && !QDELETED(target) && anchor.z && anchor.z == target.z && get_dist(anchor, target) <= armature_range)
				return

		if(!QDELETED(anchor) && iscarbon(anchor))
			var/mob/living/carbon/tetherer = anchor
			tetherer.Superslow(2)
		if(!QDELETED(gun))
			gun.detach_harness()
		return

	var/list/tether_data = apply_tether(anchor, target, range = armature_range, icon = armature_icon)
	active_tether = tether_data["tetherer_tether"]
	RegisterSignal(active_tether, COMSIG_PARENT_QDELETING, PROC_REF(tether_deleted))

/datum/element/drop_retrieval/smartgun/proc/get_anchor()
	var/atom/object = harness
	var/i = 0
	while(object && !ismob(object) && i < 10)
		if(isturf(object.loc))
			return object
		object = object.loc
		i++
	if(ismob(object))
		return object
	return harness

/datum/element/drop_retrieval/smartgun/proc/get_tether_target()
	var/atom/item = gun
	var/i = 0
	while(item && !ismob(item) && i < 10)
		if(isturf(item.loc))
			return item
		item = item.loc
		i++
	if(ismob(item))
		return item
	return gun

// SMARTGUN RETRIEVAL END

/obj/item/clothing/suit/marine/smartgunner
	//var/gyroscopic_armature = "potato_arm"
	armature_icon = "wire_rope"
	armature_range = 2

	/// the smartie thats currently connected via tethering
	connected_gun = null

/obj/item/clothing/suit/marine/smartgunner/get_examine_text(mob/user)
	. = ..()

	if(connected_gun)
		. += SPAN_HELPFUL("The [src] is connected to [connected_gun] via the gyroscopic armature.")

/obj/item/clothing/suit/marine/smartgunner/Destroy()
	connected_gun?.detach_harness()
	return ..()

/obj/item/clothing/suit/marine/smartgunner/attackby(obj/item/attacking_object, mob/user)
	if(istype(attacking_object, /obj/item/device/multitool) && connected_gun)
		connected_gun.attempt_disconnect_harness(user, src)
		return TRUE

	return ..()



/obj/item/weapon/gun/smartgun/proc/attempt_disconnect_harness(mob/user, atom/alert_source = src)
	if(!connected_harness || !user)
		return FALSE

	if(user.action_busy)
		to_chat(user, SPAN_WARNING("You are a bit preoccupied to disconnect the harness at the moment."))
		return FALSE
	if(!do_after(user, 1 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD, alert_source))
		return FALSE
	if(!connected_harness || QDELETED(connected_harness) || QDELETED(src))
		return FALSE

	user.visible_message(SPAN_NOTICE("[user] disconnects [src] from [connected_harness]'s gyroscopic armature."),
		SPAN_NOTICE("You disconnect [src] from [connected_harness]'s gyroscopic armature."))
	alert_source.balloon_alert(user, "armature disconnected")
	playsound(alert_source, 'sound/machines/click.ogg', 25, TRUE)
	return detach_harness()


/obj/item/weapon/gun/smartgun/proc/detach_harness()
	if(!connected_harness)
		return FALSE

	RemoveElement(/datum/element/drop_retrieval/smartgun, auto_retrieval_slot, connected_harness, connected_harness.armature_icon, connected_harness.armature_range)
	connected_harness.connected_gun = null
	connected_harness = null
	return TRUE


/obj/item/weapon/gun/smartgun/equipped(mob/user, slot)
	. = ..()
	if(slot == WEAR_J_STORE && ishuman(user))
		var/mob/living/carbon/human/gunner = user
		var/obj/item/clothing/suit/harness = gunner.wear_suit

		if(connected_harness == harness)
			return

		if(requires_harness && harness && (harness.flags_inventory & SMARTGUN_HARNESS)) // might as well check the flag too, makes sense really
			detach_harness()
			RemoveElement(/datum/element/drop_retrieval/gun, auto_retrieval_slot)
			AddElement(/datum/element/drop_retrieval/smartgun, auto_retrieval_slot, harness, harness.armature_icon, harness.armature_range)

			connected_harness = harness
			connected_harness.connected_gun = src

			to_chat(gunner, SPAN_NOTICE("You connect [src] to [connected_harness] via the gyroscopic armature."))
			balloon_alert(gunner, "armature connected")

/obj/item/weapon/gun/smartgun
	var/obj/item/clothing/suit/connected_harness

/obj/item/storage/large_holster/machete/smartgunner
	allow_drop_retrieval = TRUE
