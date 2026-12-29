#define DIMA_SHADOW_RADIUS 7
#define DIMA_SHADOW_LIMIT 96

/datum/dima_light_profile
	var/color
	var/brightness
	var/shadow_alpha
	var/shadow_length
	var/shadow_angle
	var/shadow_offset

/datum/dima_light_profile/New(color, brightness, shadow_alpha, shadow_length, shadow_angle, shadow_offset)
	src.color = color
	src.brightness = brightness
	src.shadow_alpha = shadow_alpha
	src.shadow_length = shadow_length
	src.shadow_angle = shadow_angle
	src.shadow_offset = shadow_offset

SUBSYSTEM_DEF(dima_daylight)
	name = "Outdoor daylight"
	flags = SS_NO_INIT
	wait = 0.7 SECONDS
	priority = SS_PRIORITY_SOUNDSCAPE
	can_fire = FALSE
	var/selected_profile
	var/pending_profile
	var/datum/dima_light_profile/active_profile
	var/list/currentrun = list()
	var/static/list/profiles = list(
		"day" = new /datum/dima_light_profile("#FFF4DC", 200, 125, 0.34, 15, 3),
		"dawn" = new /datum/dima_light_profile("#F3BA8C", 116, 105, 0.78, 64, 11),
		"sunset" = new /datum/dima_light_profile("#EC965E", 91, 112, 0.9, -64, -12),
		"night" = new /datum/dima_light_profile("#778FC5", 26, 56, 0.29, -23, -3),
	)

/datum/controller/subsystem/dima_daylight/proc/request_profile(profile)
	if(!istext(profile) || !profiles[profile] || profile == (pending_profile || selected_profile))
		return FALSE
	pending_profile = profile
	can_fire = TRUE
	return TRUE

/datum/controller/subsystem/dima_daylight/fire(resumed = FALSE)
	if(!resumed)
		if(pending_profile)
			var/profile = pending_profile
			pending_profile = null
			apply_profile(profile)
		currentrun = GLOB.clients.Copy()

	while(length(currentrun))
		var/client/viewer = currentrun[length(currentrun)]
		currentrun.len--
		if(viewer)
			refresh_visible_shadows(viewer)
		if(MC_TICK_CHECK)
			return

/datum/controller/subsystem/dima_daylight/proc/apply_profile(profile)
	var/datum/dima_light_profile/settings = profiles[profile]
	if(!settings)
		return FALSE
	var/list/ground_levels = SSmapping.levels_by_trait(ZTRAIT_GROUND)
	var/mutable_appearance/facade_light = mutable_appearance('icons/effects/alphacolors.dmi', "white")
	facade_light.plane = LIGHTING_PLANE
	facade_light.layer = LIGHTING_PRIMARY_LAYER
	facade_light.blend_mode = BLEND_ADD
	facade_light.alpha = round(settings.brightness * 0.8)
	facade_light.color = settings.color
	for(var/area/location as anything in GLOB.all_areas)
		if(!(location.z in ground_levels))
			continue
		if(daylight_exposed(location))
			location.set_base_lighting(settings.color, settings.brightness)
		else
			for(var/turf/closed/wall/wall in location)
				wall.apply_daylight_facade(facade_light)
				CHECK_TICK
		CHECK_TICK
	selected_profile = profile
	active_profile = settings
	active_facade_light = facade_light
	update_doorway_lights(settings)
	return TRUE

/datum/controller/subsystem/dima_daylight
	var/mutable_appearance/active_facade_light

/proc/daylight_exposed(area/location)
	return location?.daytime_affected && location.ceiling <= CEILING_GLASS

/turf
	var/mutable_appearance/daylight_facade

/turf/closed/wall/proc/is_daylight_facade()
	if(!opacity || daylight_exposed(get_area(src)))
		return FALSE
	for(var/direction in GLOB.cardinals)
		var/turf/open/outside = get_step(src, direction)
		if(istype(outside) && !istype(outside, /turf/open/space) && daylight_exposed(get_area(outside)))
			return TRUE
	return FALSE

/turf/closed/wall/proc/apply_daylight_facade(mutable_appearance/daylight)
	var/mutable_appearance/next_facade = is_daylight_facade() ? daylight : null
	if(next_facade == daylight_facade)
		return
	if(daylight_facade)
		overlays -= daylight_facade
	daylight_facade = next_facade
	if(daylight_facade)
		overlays += daylight_facade
		luminosity = max(luminosity, 1)
	else
		static_lighting_object?.update()

/datum/controller/subsystem/dima_daylight/proc/refresh_facade_at(turf/changed)
	if(!active_facade_light || !is_ground_level(changed.z))
		return
	if(istype(changed, /turf/closed/wall))
		var/turf/closed/wall/wall = changed
		wall.apply_daylight_facade(active_facade_light)
	for(var/direction in GLOB.cardinals)
		var/turf/closed/wall/neighbor = get_step(changed, direction)
		if(istype(neighbor))
			neighbor.apply_daylight_facade(active_facade_light)
	for(var/obj/structure/machinery/door/door in range(3, changed))
		if(door in GLOB.doorway_light_sources)
			door.refresh_doorway_daylight()

/client
	var/dima_shadow_profile
	var/list/dima_shadow_images

/image/dima_daylight_shadow
	var/list/silhouette_layers
	var/matrix/pose
	var/source_pixel_x
	var/source_pixel_y

/datum/controller/subsystem/dima_daylight/proc/refresh_visible_shadows(client/viewer)
	var/list/previous = viewer.dima_shadow_images || list()
	var/list/visible = list()
	var/turf/camera_turf = get_turf(viewer.eye || viewer.mob)
	if(active_profile && camera_turf && is_ground_level(camera_turf.z))
		var/list/scene = view(DIMA_SHADOW_RADIUS, camera_turf)
		for(var/mob/living/person in scene)
			if(visible_shadow_caster(person, viewer.mob))
				cache_shadow(person, viewer, previous, visible)
			if(length(visible) >= DIMA_SHADOW_LIMIT)
				break
		if(length(visible) < DIMA_SHADOW_LIMIT)
			for(var/obj/structure/structure in scene)
				if((structure.density || (structure.anchored && structure.climbable)) && visible_shadow_caster(structure, viewer.mob))
					cache_shadow(structure, viewer, previous, visible)
				if(length(visible) >= DIMA_SHADOW_LIMIT)
					break

	for(var/atom/caster as anything in previous)
		viewer.images -= previous[caster]
	viewer.dima_shadow_images = visible
	viewer.dima_shadow_profile = selected_profile

/datum/controller/subsystem/dima_daylight/proc/visible_shadow_caster(atom/movable/caster, mob/viewer)
	if(!caster.alpha || caster.invisibility > viewer?.see_invisible || !isturf(caster.loc))
		return FALSE
	var/area/location = get_area(caster)
	return location?.daytime_affected && location.ceiling <= CEILING_GLASS

/datum/controller/subsystem/dima_daylight/proc/cache_shadow(atom/movable/caster, client/viewer, list/previous, list/visible)
	var/image/dima_daylight_shadow/projected = previous[caster]
	var/list/silhouette = shadow_silhouette(caster)
	if(projected && viewer.dima_shadow_profile == selected_profile && projected.dir == caster.dir && projected.icon == caster.icon && projected.icon_state == caster.icon_state && projected.alpha == round(active_profile.shadow_alpha * caster.alpha / 255) && projected.pose ~= caster.transform && projected.source_pixel_x == caster.pixel_x && projected.source_pixel_y == caster.pixel_y && same_shadow_layers(projected.silhouette_layers, silhouette))
		previous -= caster
	else
		projected = create_shadow(caster, active_profile, silhouette)
		if(projected)
			viewer.images += projected
	if(projected)
		visible[caster] = projected

/datum/controller/subsystem/dima_daylight/proc/shadow_silhouette(atom/movable/caster)
	if(!ishuman(caster))
		return
	var/mob/living/carbon/human/person = caster
	return person.get_daylight_shadow_art()

/datum/controller/subsystem/dima_daylight/proc/same_shadow_layers(list/previous, list/current)
	if(length(previous) != length(current))
		return FALSE
	for(var/index in 1 to length(current))
		if(previous[index] != current[index])
			return FALSE
	return TRUE

/datum/controller/subsystem/dima_daylight/proc/shadow_layer_for_facing(image/layer, facing)
	var/mutable_appearance/shadow_layer = new(layer)
	// In the human sprite, overlay directions left at SOUTH inherit the body facing.
	shadow_layer.dir = (!layer.dir || layer.dir == SOUTH) ? facing : layer.dir
	shadow_layer.appearance_flags &= ~(RESET_COLOR | RESET_ALPHA | RESET_TRANSFORM | KEEP_APART)
	shadow_layer.plane = FLOAT_PLANE
	if(length(layer.overlays))
		shadow_layer.overlays.Cut()
		for(var/image/child as anything in layer.overlays)
			shadow_layer.overlays += shadow_layer_for_facing(child, shadow_layer.dir)
	return shadow_layer

/datum/controller/subsystem/dima_daylight/proc/create_shadow(atom/movable/caster, datum/dima_light_profile/settings, list/silhouette = null)
	if(isnull(silhouette) && ishuman(caster))
		silhouette = shadow_silhouette(caster)
	if(!caster.icon && !length(silhouette))
		return
	var/image/dima_daylight_shadow/projected = new(caster.icon, caster, caster.icon_state, ABOVE_TURF_LAYER, caster.dir)
	projected.silhouette_layers = silhouette
	for(var/image/part in silhouette)
		projected.overlays += shadow_layer_for_facing(part, caster.dir)
	projected.pose = caster.transform
	projected.source_pixel_x = caster.pixel_x
	projected.source_pixel_y = caster.pixel_y
	projected.plane = FLOOR_PLANE
	projected.appearance_flags = KEEP_TOGETHER|RESET_COLOR|RESET_ALPHA|RESET_TRANSFORM
	projected.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	projected.color = COLOR_BLACK
	projected.alpha = round(settings.shadow_alpha * caster.alpha / 255)

	var/matrix/projection = matrix(caster.transform)
	if(istype(caster, /obj/structure/fence))
		projection.Scale(1, min(0.22, settings.shadow_length))
		projection.Translate(0, -7)
	else if(ishuman(caster))
		projection.Translate(0, 12)
		projection.Scale(0.94, settings.shadow_length)
		projection.Multiply(matrix(1, sin(settings.shadow_angle) * 0.6, 0, 0, 1, 0))
		projection.Translate(settings.shadow_offset + caster.pixel_x, caster.pixel_y - 12)
	else
		projection.Scale(0.94, settings.shadow_length)
		projection.Multiply(matrix(1, sin(settings.shadow_angle) * 0.6, 0, 0, 1, 0))
		projection.Translate(settings.shadow_offset + caster.pixel_x, -6)
	projected.transform = projection
	return projected

#undef DIMA_SHADOW_RADIUS
#undef DIMA_SHADOW_LIMIT
