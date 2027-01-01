/obj/item/device/laptop_prop
	name = "\improper General Purpose Laptop"
	desc = "A laptop loaded with custom software appropriate to the owner's intended task, all packed into an ultra-tough carry case."
	icon = 'icons/obj/structures/machinery/computer.dmi'
	icon_state = "remoteflightcomp_cl"
	w_class = SIZE_SMALL
	unacidable = TRUE
	has_special_table_placement = TRUE

#define GM_LAPTOP_TEXT_LIMIT 1024

/obj/item/disk/gm_data
	name = "накопитель"
	desc = "Переносной накопитель для файлов задания."
	var/has_data = FALSE
	var/file_title = "Данные задания"
	var/file_body = "Файлы задания."

/obj/item/device/laptop_prop/gm
	name = "информационный ноутбук"
	desc = "Полевой ноутбук с информацией задания."
	has_special_table_placement = FALSE
	var/file_title = "Информация"
	var/file_body = "Информация пока не внесена."
	var/data_terminal = FALSE
	var/has_files = TRUE
	var/transfer_started = 0
	var/transfer_direction
	var/transfer_timer
	var/obj/item/disk/gm_data/inserted_disk

/obj/item/device/laptop_prop/gm/data
	name = "ноутбук с данными"
	data_terminal = TRUE

/obj/item/device/laptop_prop/gm/Destroy()
	if(transfer_timer)
		deltimer(transfer_timer)
	transfer_timer = null
	transfer_direction = null
	if(inserted_disk)
		inserted_disk.forceMove(get_turf(src))
		inserted_disk = null
	return ..()

/obj/item/device/laptop_prop/gm/proc/can_configure(mob/user)
	return user?.client && check_rights_for(user.client, R_ADMIN)

/obj/item/device/laptop_prop/gm/attack_self(mob/user)
	tgui_interact(user)

/obj/item/device/laptop_prop/gm/attack_hand(mob/user)
	if(!user.Adjacent(src))
		return
	tgui_interact(user)

/obj/item/device/laptop_prop/gm/ui_state(mob/user)
	if(can_configure(user))
		return GLOB.admin_state
	return GLOB.not_incapacitated_and_adjacent_state

/obj/item/device/laptop_prop/gm/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "GMLaptop", name)
		if(ui.open())
			open_lid()

/obj/item/device/laptop_prop/gm/proc/open_lid()
	icon_state = "remoteflightcomp"

/obj/item/device/laptop_prop/gm/ui_close(mob/user)
	. = ..()
	// tgui unregisters the closing window after calling this proc.
	if(length(SStgui.open_uis_by_src[REF(src)]) <= 1)
		icon_state = initial(icon_state)

/obj/item/device/laptop_prop/gm/ui_static_data(mob/user)
	return list("text_limit" = GM_LAPTOP_TEXT_LIMIT)

/obj/item/device/laptop_prop/gm/attackby(obj/item/item, mob/user)
	if(data_terminal && istype(item, /obj/item/disk/gm_data))
		if(transfer_direction || inserted_disk || !user.Adjacent(src))
			return
		if(!user.drop_inv_item_to_loc(item, src))
			return
		inserted_disk = item
		SStgui.update_uis(src)
		return
	return ..()

/obj/item/device/laptop_prop/gm/ui_data(mob/user)
	return list("title" = file_title, "body" = file_body, "data_terminal" = data_terminal, "has_files" = has_files, "disk" = !!inserted_disk, "disk_data" = inserted_disk?.has_data, "transfer" = transfer_direction, "progress" = transfer_direction ? clamp(round((world.time - transfer_started) / (10 MINUTES) * 100), 0, 100) : 0, "admin" = (user.client && check_rights_for(user.client, R_ADMIN)))

/obj/item/device/laptop_prop/gm/proc/edit_document(title, body)
	if(transfer_direction || !istext(title) || !istext(body))
		return FALSE
	if(length_char(title) > GM_LAPTOP_TEXT_LIMIT || length_char(body) > GM_LAPTOP_TEXT_LIMIT)
		return FALSE
	file_title = title
	file_body = body
	return TRUE

/obj/item/device/laptop_prop/gm/proc/start_transfer(direction)
	if(transfer_direction || !(direction in list("download", "upload")))
		return FALSE
	if(direction == "download" && (!has_files || inserted_disk))
		return FALSE
	if(direction == "upload" && (!inserted_disk?.has_data || inserted_disk.loc != src))
		return FALSE
	transfer_direction = direction
	transfer_started = world.time
	transfer_timer = addtimer(CALLBACK(src, PROC_REF(finish_transfer)), 10 MINUTES, TIMER_STOPPABLE)
	return TRUE

/obj/item/device/laptop_prop/gm/proc/finish_transfer()
	if(!transfer_direction || world.time < transfer_started + 10 MINUTES)
		return
	if(transfer_direction == "download")
		var/obj/item/disk/gm_data/disk = new(get_turf(src))
		disk.has_data = TRUE
		disk.file_title = file_title
		disk.file_body = file_body
		disk.name = "диск с данными: [file_title]"
	else if(inserted_disk?.loc == src && inserted_disk.has_data)
		file_title = inserted_disk.file_title
		file_body = inserted_disk.file_body
		has_files = TRUE
	transfer_direction = null
	transfer_timer = null
	SStgui.update_uis(src)

/obj/item/device/laptop_prop/gm/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/user = ui.user
	if(!can_configure(user) && (!user.Adjacent(src) || user.is_mob_incapacitated()))
		return
	if(action == "edit" && can_configure(user))
		return edit_document(params["title"], params["body"])
	if(!data_terminal)
		return
	if(action == "download" || action == "upload")
		return start_transfer(action)
	if(action == "eject" && !transfer_direction && inserted_disk)
		inserted_disk.forceMove(get_turf(src))
		inserted_disk = null
		return TRUE

/datum/game_master/proc/laptop_ui_action(action, list/params, mob/user)
	if(action != "place_gm_laptop")
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN) || !(params["kind"] in list("data", "info")))
		return TRUE
	reset_click_overrides()
	current_click_intercept_action = params["kind"] == "data" ? "gm_data_laptop" : "gm_info_laptop"
	return TRUE

/datum/game_master/proc/laptop_click(mob/user, params, atom/object)
	if(!(current_click_intercept_action in list("gm_data_laptop", "gm_info_laptop")) || istype(object, /atom/movable/screen))
		return FALSE
	if(user?.client != game_master_client || !check_rights_for(user.client, R_ADMIN))
		return TRUE
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, RIGHT_CLICK) || LAZYACCESS(modifiers, MIDDLE_CLICK))
		current_click_intercept_action = null
		return TRUE
	var/turf/place = get_turf(object)
	if(!place)
		return TRUE
	if(current_click_intercept_action == "gm_data_laptop")
		new /obj/item/device/laptop_prop/gm/data(place)
	else
		new /obj/item/device/laptop_prop/gm(place)
	log_admin("[key_name(user)] placed a mission laptop at [AREACOORD(place)].")
	current_click_intercept_action = null
	return TRUE

#undef GM_LAPTOP_TEXT_LIMIT
