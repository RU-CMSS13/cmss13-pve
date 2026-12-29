#ifndef IMP_SLOT_ETOOL
#define IMP_SLOT_ETOOL   "imp_etool"
#define IMP_SLOT_BEDROLL "imp_bedroll"
#define IMP_SLOT_SADAR   "imp_sadar"
#define IMP_SLOT_POUCH   "imp_pouch"
#endif

/obj/item/storage/backpack/marine/imp
	name = "\improper IMP backpack"
	desc = "A lightweight backpack developed for the Marine 70 program, dubbed the IMP (Individual Mounting Points) backpack. There are various clips around the backpack to attach specialized gear to. Click with an attachable item to attach it. Right-click while in hand to remove attached items."
	icon_state = "imp"
	item_state = "imp"
	has_gamemode_skin = FALSE
	xeno_types = null

/obj/item/storage/backpack/marine // SS220 EDIT: expose IMP mounts on the compatible standard packs.
	var/list/valid_imp_slots = list(IMP_SLOT_ETOOL, IMP_SLOT_BEDROLL, IMP_SLOT_SADAR, IMP_SLOT_POUCH)
	var/list/restricted_imp_slots = list(IMP_SLOT_ETOOL, IMP_SLOT_BEDROLL, IMP_SLOT_SADAR)
	var/list/accessories = list()
	var/max_pouches = 2

/obj/item/storage/backpack/marine/Destroy()
	clear_imp_panel(imp_panel_viewer) // SS220 EDIT: clear native IMP HUD
	for(var/obj/item/I in accessories)
		qdel(I)
	accessories.Cut()
	return ..()

/obj/item/storage/backpack/marine/proc/get_imp_slot(obj/item/I)
	if(istype(I, /obj/item/tool/shovel/etool))
		return IMP_SLOT_ETOOL
	if(istype(I, /obj/item/roller/bedroll))
		return IMP_SLOT_BEDROLL
	if(istype(I, /obj/item/prop/folded_anti_tank_sadar))
		return IMP_SLOT_SADAR
	if(istype(I, /obj/item/storage/pouch))
		return IMP_SLOT_POUCH
	return null

/obj/item/storage/backpack/marine/proc/can_attach_accessory(obj/item/I)
	if(!uses_imp_panel()) // SS220 EDIT: only IMP packs expose mounts
		return FALSE
	var/slot = get_imp_slot(I)
	if(!slot)
		return FALSE

	if(!(slot in valid_imp_slots))
		return FALSE

	if(slot in restricted_imp_slots)
		for(var/obj/item/AC in accessories)
			if(get_imp_slot(AC) == slot)
				return FALSE

	if(slot == IMP_SLOT_POUCH)
		var/pouch_count = 0
		for(var/obj/item/AC in accessories)
			if(get_imp_slot(AC) == IMP_SLOT_POUCH)
				pouch_count++
		if(pouch_count >= max_pouches)
			return FALSE

	if(istype(I, /obj/item/tool/shovel/etool))
		var/obj/item/tool/shovel/etool/et = I
		if(!et.folded)
			return FALSE
	if(istype(I, /obj/item/weapon/gun/launcher/rocket/anti_tank/disposable))
		return FALSE

	return TRUE

/obj/item/storage/backpack/marine/proc/attach_accessory(mob/user, obj/item/I, silent = FALSE)
	if(!can_attach_accessory(I))
		return FALSE

	if(!user.drop_inv_item_to_loc(I, null))
		to_chat(user, SPAN_WARNING("You cannot detach [I] from your hand."))
		return FALSE

	accessories += I

	var/slot = get_imp_slot(I)
	var/msg = ""
	switch(slot)
		if(IMP_SLOT_ETOOL)
			msg = "You attach the folded e-tool to the side of [src]."
		if(IMP_SLOT_BEDROLL)
			msg = "You strap the bedroll to the bottom of [src]."
		if(IMP_SLOT_SADAR)
			msg = "You clip the folded SADAR to the front of [src]."
		if(IMP_SLOT_POUCH)
			var/pouch_count = 0
			for(var/obj/item/P in accessories)
				if(get_imp_slot(P) == IMP_SLOT_POUCH)
					pouch_count++
			msg = "You attach the [I] to the waist belt of [src]. ([pouch_count]/[max_pouches] pouches)"

	if(!silent && msg)
		to_chat(user, SPAN_NOTICE(msg))

	update_icon()
	if(length(accessories))
		verbs += /obj/item/storage/backpack/marine/proc/remove_accessory_verb
	return TRUE

/obj/item/storage/backpack/marine/proc/remove_accessory(mob/user, obj/item/I)
	if(!(I in accessories))
		return FALSE

	accessories -= I
	I.forceMove(user.loc)
	if(user.put_in_hands(I))
		to_chat(user, SPAN_NOTICE("You take the [I.name] from [src]."))
	else
		to_chat(user, SPAN_NOTICE("You drop the [I.name] from [src] on the ground."))
	update_icon()

	if(!length(accessories))
		verbs -= /obj/item/storage/backpack/marine/proc/remove_accessory_verb
	return TRUE

/obj/item/storage/backpack/marine/proc/pick_accessory_to_remove(mob/user)
	if(!length(accessories))
		return null

	var/list/removables = list()
	var/list/choice_to_item = list()

	for(var/obj/item/I in accessories)
		var/display_name
		var/icon_state_ov
		var/slot = get_imp_slot(I)
		switch(slot)
			if(IMP_SLOT_ETOOL)
				display_name = "E-Tool"
				icon_state_ov = "+imp_shovel"
			if(IMP_SLOT_BEDROLL)
				display_name = "Bedroll"
				icon_state_ov = "+imp_bedroll"
			if(IMP_SLOT_SADAR)
				display_name = "SADAR"
				icon_state_ov = "+imp_sadar"
			if(IMP_SLOT_POUCH)
				var/index = 1
				var/pouch_num = 0
				for(var/obj/item/P in accessories)
					if(get_imp_slot(P) == IMP_SLOT_POUCH)
						pouch_num++
						if(P == I)
							index = pouch_num
							break
				display_name = "Pouch [index] ([I.name])"
				icon_state_ov = (index == 1) ? "+imp_leftpouch" : "+imp_rightpouch"

		if(display_name)
			removables[display_name] = image(icon = 'modular/imp_storage/mounts.dmi', icon_state = icon_state_ov)
			choice_to_item[display_name] = I

	if(!length(removables))
		return null

	var/use_radials = user.client?.prefs?.no_radials_preference ? FALSE : TRUE
	var/choice
	if(use_radials)
		choice = show_radial_menu(user, user, removables, require_near = FALSE)
	else
		choice = tgui_input_list(user, "Select an accessory to remove from [src]", "Remove accessory", removables)

	if(!choice)
		return null

	if(!user.Adjacent(src))
		to_chat(user, SPAN_WARNING("You're too far away!"))
		return null

	return choice_to_item[choice]

/obj/item/storage/backpack/marine/proc/remove_accessory_verb()
	set name = "Remove Accessory"
	set category = "Object"
	set src in usr

	if(!usr.can_use_hands() || usr.is_mob_incapacitated())
		return

	if(usr.get_active_hand() != src && usr.l_hand != src && usr.r_hand != src && usr.back != src)
		to_chat(usr, SPAN_WARNING("You must be holding or wearing [src] to remove accessories."))
		return

	var/obj/item/to_remove = pick_accessory_to_remove(usr)
	if(to_remove)
		remove_accessory(usr, to_remove)

/obj/item/storage/backpack/marine/attackby(obj/item/I, mob/user)
	if(!uses_imp_panel()) // SS220 EDIT: keep other packs on their normal path
		return ..()
	if(istype(I, /obj/item/weapon/gun/launcher/rocket/anti_tank/disposable))
		to_chat(user, SPAN_WARNING("You'll need to fold the [I] before attaching it to the [src]."))
		return TRUE

	if(can_attach_accessory(I))
		attach_accessory(user, I)
		return TRUE

	return ..()

/obj/item/storage/backpack/marine/attack_self(mob/user)
	if(!uses_imp_panel()) // SS220 EDIT: keep other packs on their normal path
		return ..()
	if(!user.can_use_hands() || user.is_mob_incapacitated())
		return
	if(length(accessories))
		var/obj/item/to_remove = pick_accessory_to_remove(user)
		if(to_remove)
			remove_accessory(user, to_remove)
	else
		return ..()

/obj/item/storage/backpack/marine/update_icon()
	..()
	var/pouch_count = 0
	for(var/obj/item/I in accessories)
		var/slot = get_imp_slot(I)
		switch(slot)
			if(IMP_SLOT_ETOOL)
				overlays += image(icon = 'modular/imp_storage/mounts.dmi', icon_state = "+imp_shovel")
			if(IMP_SLOT_BEDROLL)
				overlays += image(icon = 'modular/imp_storage/mounts.dmi', icon_state = "+imp_bedroll")
			if(IMP_SLOT_SADAR)
				overlays += image(icon = 'modular/imp_storage/mounts.dmi', icon_state = "+imp_sadar")
			if(IMP_SLOT_POUCH)
				pouch_count++
				var/icon_state_ov = (pouch_count == 1) ? "+imp_leftpouch" : "+imp_rightpouch"
				overlays += image(icon = 'modular/imp_storage/mounts.dmi', icon_state = icon_state_ov)

/obj/item/storage/backpack/marine/examine(mob/user)
	..()
	if(!uses_imp_panel()) // SS220 EDIT: only show mounting information on IMP packs
		return
	if(!length(accessories))
		to_chat(user, SPAN_NOTICE("It has nothing attached."))
		return

	var/msg = "It has attached: "
	var/list/names = list()
	var/pouch_idx = 1
	for(var/obj/item/I in accessories)
		var/slot = get_imp_slot(I)
		switch(slot)
			if(IMP_SLOT_ETOOL)
				names += "a folded e-tool"
			if(IMP_SLOT_BEDROLL)
				names += "a bedroll"
			if(IMP_SLOT_SADAR)
				names += "a folded SADAR"
			if(IMP_SLOT_POUCH)
				names += "[I.name] (pouch [pouch_idx])"
				pouch_idx++
	to_chat(user, SPAN_NOTICE(msg + english_list(names)))
