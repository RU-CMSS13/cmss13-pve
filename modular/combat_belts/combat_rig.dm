/obj/item/storage/belt/gun/combat_rig
	name = "\improper M276 pattern combat sidearm rig"
	desc = "The M276 is the standard load-bearing equipment of the USCM. It consists of a modular belt with various clips. This version has a holster assembly that allows one to carry the most common pistols. It also contains side pouches that can store most pistol and rifle magazines."
	icon_state = "mag_holster"
	storage_slots = 6 // 3 rifle mags + 2 pistol mags + 1 sidearm. Handfuls aren't counted towards limit but occupy slot.
	holster_slots = list(
		"1" = list(
			"icon_x" = 5,
			"icon_y" = -2))
	can_hold = list(
		//sidearms,
		/obj/item/weapon/gun/flare,
		/obj/item/weapon/gun/pistol,
		/obj/item/weapon/gun/revolver,
		//sidearm ammo,
		/obj/item/ammo_magazine/pistol,
		/obj/item/ammo_magazine/revolver,
		//longarm ammo,
		/obj/item/ammo_magazine/rifle,
		/obj/item/ammo_magazine/smg,
		/obj/item/ammo_magazine/sniper,
		//Handfuls,
		/obj/item/ammo_magazine/handful,
	)
	flags_atom = FPRINT
	has_gamemode_skin = TRUE

	var/rifle_mags = 0
	var/pistol_mags = 0

/obj/item/storage/belt/gun/combat_rig/Destroy()
	rifle_mags = 0
	pistol_mags = 0
	. = ..()

/obj/item/storage/belt/gun/combat_rig/can_be_inserted(obj/item/inserted_item, mob/user, stop_messages = FALSE)
	. = ..()
	if(!.)
		return

	if(is_type_in_list(inserted_item, GLOB.sidearm_ammo))
		if(pistol_mags >= 2)
			if(!stop_messages)
				to_chat(user, SPAN_WARNING("[src] can't hold more sidearm magazines."))
			return FALSE
		return TRUE

	if(is_type_in_list(inserted_item, GLOB.longarm_ammo))
		if(rifle_mags >= 3)
			if(!stop_messages)
				to_chat(user, SPAN_WARNING("[src] can't hold more longarm magazines."))
			return FALSE
		return TRUE

/obj/item/storage/belt/gun/combat_rig/_item_insertion(obj/item/inserted_item, prevent_warning = 0, mob/user)
	if(is_type_in_list(inserted_item, GLOB.sidearm_ammo))
		pistol_mags++
	else if(is_type_in_list(inserted_item, GLOB.longarm_ammo))
		rifle_mags++

	..()

/obj/item/storage/belt/gun/combat_rig/_item_removal(obj/item/inserted_item, atom/new_location)
	if(is_type_in_list(inserted_item, GLOB.sidearm_ammo))
		pistol_mags = max(pistol_mags - 1, 0)
	else if(is_type_in_list(inserted_item, GLOB.longarm_ammo))
		rifle_mags = max(rifle_mags - 1, 0)

	..()


/obj/item/storage/belt/gun/combat_rig/on_stored_atom_del(atom/movable/item)
	if(is_type_in_list(item, GLOB.sidearm_ammo))
		pistol_mags = max(pistol_mags - 1, 0)
	else if(is_type_in_list(item, GLOB.longarm_ammo))
		rifle_mags = max(rifle_mags - 1, 0)
	return ..()
