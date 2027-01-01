/obj/item/storage/pouch/pistol/clicked(mob/user, list/mods)
	if(mods[CTRL_CLICK] && mods[ALT_CLICK] && loc == user && !user.is_mob_incapacitated() && tether_storage_self(user))
		return TRUE
	return ..()

/mob/proc/detach_slot_holster_cord(slot_id)
	var/obj/item/storage/pouch/pistol/holster = get_item_by_slot(slot_id)
	return istype(holster) && holster.loc == src && holster.tether_storage_self(src)

/obj/item/storage/pouch/pistol/get_examine_text(mob/user)
	. = ..()
	if(slung_item && loc == user)
		. += SPAN_NOTICE("Ctrl + Alt + Click the holster to detach the cord while wearing it.")

/obj/item/storage/pouch/pistol/mag_carrier
	name = "sidearm carrier"
	desc = "You could carry a pistol in this; more importantly, you could draw it quickly, and although it lacks a cord, it can carry an extra magazine, of any kind, provided it fits the damn thing. Useful for emergencies."
	storage_slots = 2 // one pistol, one mag
	icon_state = "pistol_pouch"
	can_hold = list(
		/obj/item/weapon/gun/pistol,
		/obj/item/weapon/gun/revolver,
		/obj/item/weapon/gun/flare,
		/obj/item/weapon/gun/energy/taser,
		// magazine
		/obj/item/ammo_magazine/rifle,
		/obj/item/ammo_magazine/smg,
		/obj/item/ammo_magazine/pistol,
		/obj/item/ammo_magazine/revolver,
		/obj/item/ammo_magazine/sniper,
		/obj/item/ammo_magazine/handful,
	)
	allow_drop_retrieval = FALSE
	var/obj/item/ammo_magazine/inserted_mag

	icon_x = -3
	icon_y = 0


/obj/item/storage/pouch/pistol/mag_carrier/Destroy()
	inserted_mag = null
	. = ..()


/obj/item/storage/pouch/pistol/mag_carrier/on_stored_atom_del(atom/movable/AM)
	if(AM == inserted_mag)
		inserted_mag = null
		update_icon()
	..()


/obj/item/storage/pouch/pistol/mag_carrier/can_be_inserted(obj/item/object, mob/user, stop_messages = FALSE)
	. = ..()
	if(!.)
		return
	if(inserted_mag && istype(object, /obj/item/ammo_magazine))
		if(!stop_messages)
			to_chat(usr, SPAN_WARNING("[src] already holds a magazine."))
		return FALSE


/obj/item/storage/pouch/pistol/mag_carrier/_item_insertion(obj/item/object, prevent_warning = 0, mob/user)
	if(istype(object, /obj/item/ammo_magazine))
		inserted_mag = object
		update_icon()
	..()


/obj/item/storage/pouch/pistol/mag_carrier/_item_removal(obj/item/object, atom/new_location)
	if(object == inserted_mag)
		inserted_mag = null
		update_icon()
	..()


/obj/item/storage/pouch/pistol/mag_carrier/update_icon()
	overlays.Cut()
	if(inserted_mag)
		overlays += "+pistol_pouch_mag"


/obj/item/storage/pouch/pistol/mag_carrier/attack_hand(mob/user, mods)
	if(current_gun && ishuman(user) && loc == user) // probably best to make the entire proc a flag i think, but lets worry about that another time
		if(mods && mods[ALT_CLICK] && length(contents) > 1) //Withdraw the most recently inserted nongun item if possible.
			var/obj/item/object = contents[length(contents)]
			if(isgun(object))
				object = contents[length(contents) - 1]
			object.attack_hand(user)
		else
			current_gun.attack_hand(user)
		return
	..()


/obj/item/storage/pouch/pistol/mag_carrier
	icon = 'modular/tether_storage/icons/obj/items/clothing/pouches.dmi'
