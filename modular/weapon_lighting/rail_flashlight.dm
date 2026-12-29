/client
	var/rail_light_screen_loc
	var/turf/rail_light_target
	var/rail_light_aim_pending = FALSE

/obj/item/weapon/gun
	var/rail_light_tracks_cursor = TRUE

/atom/movable/screen/gun/rail_light
	desc = "Click to switch the flashlight on or off. Shift-click to toggle between cursor aim and weapon facing."

/atom/movable/screen/gun/rail_light/clicked(mob/user, list/mods)
	if(user && mods?[SHIFT_CLICK] && mods?[LEFT_CLICK])
		var/obj/item/weapon/gun/gun = user.get_held_item()
		if(istype(gun) && !user.is_mob_incapacitated() && length(gun.light_sources()))
			gun.rail_light_tracks_cursor = !gun.rail_light_tracks_cursor
			var/datum/component/overlay_lighting/light = gun.GetComponent(/datum/component/overlay_lighting)
			if(light?.current_holder == user && gun.light_on)
				light.rail_aim_holder = null
				light.cast_rail_flashlight(TRUE)
				if(gun.rail_light_tracks_cursor)
					user.client?.apply_rail_light_aim()
			to_chat(user, SPAN_NOTICE(gun.rail_light_tracks_cursor ? "The weapon flashlight now follows the cursor." : "The weapon flashlight now points where the weapon faces."))
		return TRUE
	return ..()

/client/MouseMove(object, location, control, params)
	. = ..()
	queue_rail_light_aim(control, params, location)

/client/MouseEntered(object, location, control, params)
	. = ..()
	queue_rail_light_aim(control, params, location)

/client/proc/queue_rail_light_aim(control, params, turf/hovered)
	if((control != "mapwindow.map" && control != "map") || !mob || (eye && eye != mob))
		return
	var/obj/item/weapon/gun/left = mob.l_hand
	var/obj/item/weapon/gun/right = mob.r_hand
	if(!(istype(left) && left.rail_light_tracks_cursor && (left.flags_gun_features & GUN_FLASHLIGHT_ON)) && !(istype(right) && right.rail_light_tracks_cursor && (right.flags_gun_features & GUN_FLASHLIGHT_ON)))
		return

	var/list/modifiers = params2list(params)
	var/screen_position = modifiers[SCREEN_LOC]
	if(!screen_position && !isturf(hovered))
		return
	rail_light_screen_loc = screen_position
	rail_light_target = hovered
	if(!rail_light_aim_pending)
		rail_light_aim_pending = TRUE
		addtimer(CALLBACK(src, PROC_REF(apply_rail_light_aim)), 0.1 SECONDS)

/client/proc/apply_rail_light_aim()
	rail_light_aim_pending = FALSE
	if(!mob || (eye && eye != mob))
		return
	var/list/offset = rail_light_cursor_offset(rail_light_screen_loc, view, pixel_x, pixel_y)
	if(!offset)
		var/turf/origin = get_turf(mob)
		if(!origin || !rail_light_target || origin.z != rail_light_target.z)
			return
		offset = list((rail_light_target.x - origin.x) * world.icon_size, (rail_light_target.y - origin.y) * world.icon_size)
	var/dx = offset[1]
	var/dy = offset[2]
	if(abs(dx) < 2 && abs(dy) < 2)
		return
	for(var/obj/item/weapon/gun/gun in mob.get_hands())
		if(!(gun.flags_gun_features & GUN_FLASHLIGHT_ON) || !gun.light_on || !gun.rail_light_tracks_cursor)
			continue
		var/datum/component/overlay_lighting/light = gun.GetComponent(/datum/component/overlay_lighting)
		if(light?.current_holder != mob)
			continue
		var/list/emitter = light.rail_light_muzzle(gun)
		var/angle = round(delta_to_angle(dx - emitter[1], dy - emitter[2]) + 2.5, 5) % 360
		if(light.rail_aim_holder == mob && light.rail_aim_angle == angle)
			continue
		light.rail_aim_holder = mob
		light.rail_aim_angle = angle
		light.cast_rail_flashlight(TRUE)

/proc/rail_light_cursor_offset(screen_position, view, camera_x, camera_y)
	if(!istext(screen_position))
		return
	var/list/coordinates = splittext(screen_position, ",")
	if(length(coordinates) != 2)
		return
	var/list/horizontal = splittext(coordinates[1], ":")
	var/list/vertical = splittext(coordinates[2], ":")
	var/cols = length(horizontal)
	if((cols != 2 && cols != 3) || length(vertical) != 2)
		return
	var/tile_x = text2num(horizontal[cols - 1])
	var/tile_y = text2num(vertical[1])
	var/pixel_x = text2num(horizontal[cols])
	var/pixel_y = text2num(vertical[2])
	if(isnull(tile_x) || isnull(tile_y) || isnull(pixel_x) || isnull(pixel_y))
		return
	var/list/view_size = getviewsize(view)
	return list(
		(tile_x - 1 - view_size[1] / 2) * world.icon_size + pixel_x + camera_x,
		(tile_y - 1 - view_size[2] / 2) * world.icon_size + pixel_y + camera_y,
	)

/datum/component/overlay_lighting
	var/atom/movable/rail_aim_holder
	var/rail_aim_angle
	var/rail_cone_active = FALSE

/datum/component/overlay_lighting/proc/uses_rail_flashlight()
	var/obj/item/weapon/gun/gun = parent
	return istype(gun) && (gun.flags_gun_features & GUN_FLASHLIGHT_ON)

/datum/component/overlay_lighting/proc/rail_light_muzzle(obj/item/weapon/gun/gun)
	var/mob/carrier = current_holder
	if(!istype(carrier) || gun.loc != carrier)
		return list(0, 0)
	return held_gun_muzzle_offset(dir2angle(current_direction))

/datum/component/overlay_lighting/proc/cast_rail_flashlight(is_lit)
	var/obj/item/weapon/gun/gun = parent
	if(!uses_rail_flashlight())
		if(rail_cone_active)
			current_holder.underlays -= cone
			cone.icon = 'icons/effects/light_overlays/light_cone.dmi'
			cone.dir = SOUTH
			cone.transform = matrix().Translate(-32, -32)
			rail_cone_active = FALSE
			rail_aim_holder = null
		return FALSE

	var/turf/origin = get_turf(current_holder)
	if(!is_lit || !origin)
		return FALSE
	if(!gun.rail_light_tracks_cursor || current_holder != rail_aim_holder || gun.loc != rail_aim_holder)
		rail_aim_holder = null
	var/angle = rail_aim_holder ? rail_aim_angle : dir2angle(current_direction)
	var/aim_x = sin(angle)
	var/aim_y = cos(angle)
	var/list/emitter = rail_light_muzzle(gun)
	var/source_x = emitter[1]
	var/source_y = emitter[2]
	var/reach = clamp(round(range) + 2, 1, 10)
	for(var/distance in 1 to reach)
		var/tile_x = round(0.5 + source_x / world.icon_size + distance * aim_x)
		var/tile_y = round(0.5 + source_y / world.icon_size + distance * aim_y)
		var/turf/ahead = locate(origin.x + tile_x, origin.y + tile_y, origin.z)
		if(!ahead || IS_OPAQUE_TURF(ahead))
			reach = max(0.5, distance - 0.5)
			break

	current_holder.underlays -= visible_mask
	current_holder.underlays -= cone
	cone.icon = 'modular/weapon_lighting/icons/muzzle_beam.dmi'
	var/stretch = reach * world.icon_size / 63
	var/beam_width = 1.55
	// The north-pointing sprite starts at its center, so rotation keeps its tip at the muzzle.
	cone.transform = matrix(aim_y * beam_width, aim_x * stretch, source_x - 48, -aim_x * beam_width, aim_y * stretch, source_y - 48)
	current_holder.underlays += cone
	rail_cone_active = TRUE
	track_flashlight_air(angle, reach, source_x, source_y)
	return TRUE
