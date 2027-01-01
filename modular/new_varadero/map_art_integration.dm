/atom/proc/is_varadero_remap()
	return istype(get_area(src), /area/varadero_remap)

// Resolves original source sheets for remap instances without changing shared fork assets.
/atom/proc/varadero_finish_initialize()
	if(!is_varadero_remap())
		return
	if(type == /turf/closed/wall/huntership/destructible)
		var/turf/closed/wall/wall = src
		wall.icon = 'modular/new_varadero/icons/turf/walls/hunter.dmi'
		wall.walltype = "hunter" // PR #12503 uses hunter0..hunter7 for smoothed edges.
		wall.update_icon()
		return
	var/list/states = GLOB.varadero_map_original_art[type]
	var/source_icon = states?[icon_state]
	if(source_icon && icon != source_icon)
		icon = source_icon
		if(istype(src, /turf/closed/wall))
			var/turf/closed/wall/wall = src
			wall.update_icon()

/obj/item/shard/proc/varadero_initialize_shard()
	if(!is_varadero_remap())
		return FALSE
	icon = 'modular/new_varadero/icons/obj/items/shards.dmi'
	if(istype(src, /obj/item/shard/shrapnel))
		return TRUE
	shardsize = pick("large", "medium", "small")
	icon_state = shardsize
	var/spread = shardsize == "small" ? 12 : (shardsize == "medium" ? 8 : 5)
	pixel_x = rand(-spread, spread)
	pixel_y = rand(-spread, spread)
	return TRUE

/obj/item/tool/screwdriver/yautja/Initialize(mapload, ...)
	. = ..()
	icon = 'modular/new_varadero/icons/obj/items/hunter/pred_gear.dmi'
	icon_state = "screwdriver"

/obj/structure/machinery/cryopod/joe/seegson/update_icon()
	icon = 'modular/new_varadero/icons/obj/structures/machinery/working_joe_storage.dmi'
	if(occupant)
		icon_state = "working_joe_storage_bluebag1[istype(src, /obj/structure/machinery/cryopod/joe/seegson/alt) ? "_alt" : ""]"
	else
		icon_state = initial(icon_state)

/obj/item/storage/firstaid/toxin/update_icon()
	if(!is_varadero_remap())
		return ..()
	icon = 'modular/new_varadero/icons/obj/items/storage/medical.dmi'
	icon_state = "antitoxin"

// These original source machines have a static body but no separate unpowered frame.
/obj/structure/machinery/computer/proc/varadero_update_static_display()
	if(!is_varadero_remap())
		return
	if(type == /obj/structure/machinery/computer/atmos_alert)
		icon = 'modular/new_varadero/icons/obj/structures/machinery/computer.dmi'
		icon_state = "alert:0"
	else if(type == /obj/structure/machinery/computer/general_air_control)
		icon = 'modular/new_varadero/icons/obj/structures/machinery/computer.dmi'
		icon_state = "tank"

/obj/structure/machinery/vending/proc/varadero_update_static_display()
	if(!is_varadero_remap())
		return
	if(istype(src, /obj/structure/machinery/vending/dinnerware/yautja))
		icon_state = "dinnerware"
	else if(type == /obj/structure/machinery/vending/walkman)
		icon = 'modular/new_varadero/icons/obj/structures/machinery/vending.dmi'
		icon_state = "walkman"

/obj/structure/machinery/floodlight/landing/floor/proc/varadero_update_floor_light()
	if(!is_varadero_remap())
		return FALSE
	icon = 'modular/new_varadero/icons/obj/structures/machinery/floodlight.dmi'
	icon_state = "floor_flood_[light_on]"
	return TRUE

// Original source gate interaction, including authored open gates and timed animation.
/obj/structure/fence/slim/door
	icon = 'modular/new_varadero/icons/obj/structures/props/fences/fence_alt_door.dmi'
	opening_time = 1 SECONDS

/obj/structure/fence/slim/door/Initialize(mapload, ...)
	. = ..()
	density = !open
	update_icon()

/obj/structure/fence/slim/door/attack_hand(mob/user)
	. = ..()
	if(operating || cut)
		return
	operating = TRUE
	playsound(loc, 'modular/new_varadero/sound/effects/fenceopen.ogg', 25, TRUE)
	update_icon()
	addtimer(CALLBACK(src, PROC_REF(varadero_toggle_gate)), opening_time)

/obj/structure/fence/slim/door/proc/varadero_toggle_gate()
	operating = FALSE
	if(cut)
		return
	open = !open
	density = !open
	update_icon()

/obj/structure/fence/slim/door/update_icon()
	if(cut)
		icon_state = "brokendoor"
	else if(operating)
		icon_state = open ? "door_closing" : "door_opening"
	else
		icon_state = open ? "door_open" : "door_closed"
