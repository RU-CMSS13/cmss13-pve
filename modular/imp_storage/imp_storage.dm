/obj/item/storage
	var/obj/item/storage/backpack/marine/imp_panel_owner

/obj/item/storage/proc/refresh_imp_panel()
	var/obj/item/storage/backpack/marine/pack = imp_panel_owner
	var/mob/wearer = pack?.loc
	if(istype(wearer) && wearer.s_active == pack)
		pack.draw_imp_panel(wearer)

/obj/item/storage/backpack/marine
	var/list/atom/movable/screen/imp_storage_slot/imp_panel_slots
	var/list/obj/item/storage/pouch/imp_panel_pouches
	var/mob/imp_panel_viewer

/obj/item/storage/backpack/marine/proc/uses_imp_panel()
	return istype(src, /obj/item/storage/backpack/marine/imp) || istypestrict(src, /obj/item/storage/backpack/marine) || istypestrict(src, /obj/item/storage/backpack/marine/standard) || istype(src, /obj/item/storage/backpack/marine/satchel/big)

/obj/item/storage/backpack/marine/show_to(mob/user)
	. = ..()
	if(user.s_active == src && user.back == src && uses_imp_panel())
		draw_imp_panel(user)

/obj/item/storage/backpack/marine/hide_from(mob/user)
	if(user == imp_panel_viewer)
		clear_imp_panel(user)
	return ..()

/obj/item/storage/backpack/marine/proc/clear_imp_panel(mob/user)
	user?.client?.remove_from_screen(imp_panel_slots)
	QDEL_NULL_LIST(imp_panel_slots)
	for(var/obj/item/storage/pouch/pouch as anything in imp_panel_pouches)
		if(pouch.imp_panel_owner == src)
			pouch.imp_panel_owner = null
	imp_panel_pouches = null
	imp_panel_viewer = null

/obj/item/storage/backpack/marine/proc/imp_attachment(slot)
	for(var/obj/item/accessory in accessories)
		if(!QDELETED(accessory) && get_imp_slot(accessory) == slot)
			return accessory

/obj/item/storage/backpack/marine/proc/draw_imp_panel(mob/living/carbon/human/user)
	clear_imp_panel(user)
	if(!istype(user) || !user.client || user.back != src || user.s_active != src)
		return

	imp_panel_viewer = user
	imp_panel_slots = list()
	imp_panel_pouches = list()
	for(var/obj/item/storage/pouch/pouch in accessories)
		imp_panel_pouches += pouch

	for(var/obj/item/storage/pouch/magazine/pouch in list(user.l_store, user.r_store))
		if(length(imp_panel_pouches) >= 2)
			break
		imp_panel_pouches |= pouch

	var/tool_column = 10
	for(var/index in 1 to 2)
		var/obj/item/storage/pouch/pouch = LAZYACCESS(imp_panel_pouches, index)
		var/row = 2 + index
		if(!pouch)
			add_imp_slot(user, 4, row, "Подсумок [index]", null, null, IMP_SLOT_POUCH)
			continue
		pouch.imp_panel_owner = src
		add_imp_slot(user, 4, row, pouch.name, pouch, pouch)
		var/slots = max(1, pouch.storage_slots, length(pouch.contents))
		tool_column = max(tool_column, 6 + slots)
		for(var/slot_index in 1 to slots)
			var/obj/item/item = LAZYACCESS(pouch.contents, slot_index)
			add_imp_slot(user, 4 + slot_index, row, item ? item.name : "Свободное место", pouch, item)

	var/obj/item/bedroll = imp_attachment(IMP_SLOT_BEDROLL)
	var/obj/item/shovel = imp_attachment(IMP_SLOT_ETOOL)
	add_imp_slot(user, tool_column, 4, "Спальник", null, bedroll, IMP_SLOT_BEDROLL)
	add_imp_slot(user, tool_column, 3, "Лопатка", null, shovel, IMP_SLOT_ETOOL)
	var/obj/item/sadar = imp_attachment(IMP_SLOT_SADAR)
	if(sadar)
		add_imp_slot(user, tool_column + 1, 4, sadar.name, null, sadar, IMP_SLOT_SADAR)

/obj/item/storage/backpack/marine/proc/add_imp_slot(mob/user, column, row, label, obj/item/storage/pouch/pouch, obj/item/item, mount)
	var/atom/movable/screen/imp_storage_slot/slot = new
	slot.pack = src
	slot.pouch = pouch
	slot.item = item
	slot.mount = mount
	slot.name = label
	slot.screen_loc = "[column]:16,[row]:16"
	if(item)
		slot.overlays += image(getFlatIcon(item, no_anim = TRUE, appearance_flags = TRUE))
	else if(mount)
		var/mount_icon
		switch(mount)
			if(IMP_SLOT_POUCH)
				mount_icon = "+imp_leftpouch"
			if(IMP_SLOT_ETOOL)
				mount_icon = "+imp_shovel"
			if(IMP_SLOT_BEDROLL)
				mount_icon = "+imp_bedroll"
		var/image/placeholder = image('modular/imp_storage/mounts.dmi', icon_state = mount_icon)
		placeholder.alpha = 100
		slot.overlays += placeholder
	imp_panel_slots += slot
	user.client.add_to_screen(slot)

/atom/movable/screen/imp_storage_slot
	icon_state = "block"
	mouse_opacity = MOUSE_OPACITY_OPAQUE
	var/obj/item/storage/backpack/marine/pack
	var/obj/item/storage/pouch/pouch
	var/obj/item/item
	var/mount

/atom/movable/screen/imp_storage_slot/clicked(mob/user, list/mods)
	if(!pack || user.back != pack || user.s_active != pack || !user.can_use_hands() || user.is_mob_incapacitated())
		return TRUE
	var/obj/item/held = user.get_active_hand()
	if(mods[SHIFT_CLICK])
		if(item)
			item.examine(user)
		return TRUE
	if(pouch)
		var/mob/living/carbon/human/wearer = user
		if(!istype(wearer) || (wearer.l_store != pouch && wearer.r_store != pouch && !(pouch in pack.accessories)))
			return TRUE
		if(item == pouch || !item)
			if(held && pouch.can_be_inserted(held, user))
				pouch.handle_item_insertion(held, FALSE, user)
			return TRUE
		if(item.loc == pouch && !item.anchored && (!held || !user.get_inactive_hand()))
			var/obj/item/selected_item = item
			var/obj/item/storage/pouch/selected_pouch = pouch
			selected_pouch.remove_from_storage(selected_item, get_turf(user))
			selected_item.add_fingerprint(user)
			if(!user.put_in_hands(selected_item, FALSE) && !QDELETED(selected_item))
				selected_pouch.handle_item_insertion(selected_item, TRUE)
		return TRUE

	if(item && (!held || !user.get_inactive_hand()))
		pack.remove_accessory(user, item)
	else if(!item && held && pack.get_imp_slot(held) == mount)
		pack.attach_accessory(user, held)
	pack.draw_imp_panel(user)
	return TRUE
