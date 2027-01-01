GLOBAL_LIST_EMPTY(doorway_light_sources)

/obj/structure/machinery/door
	var/list/daylight_spill_tiles

/turf
	var/list/daylight_spill_sources
	var/mutable_appearance/daylight_spill

/turf/proc/has_surface_daylight()
	return daylight_facade || daylight_spill

/obj/structure/machinery/door/proc/set_doorway_daylight(opened)
	if(opened)
		GLOB.doorway_light_sources |= src
	else
		GLOB.doorway_light_sources -= src
	refresh_doorway_daylight()

/obj/structure/machinery/door/proc/refresh_doorway_daylight()
	var/list/previous = daylight_spill_tiles
	daylight_spill_tiles = null
	var/turf/threshold = get_turf(src)
	var/list/beams = SSdima_daylight?.doorway_light
	if((src in GLOB.doorway_light_sources) && !density && !opacity && threshold && is_ground_level(threshold.z) && length(beams))
		append_doorway_beams(threshold, beams)
		for(var/turf/filler as anything in filler_turfs)
			append_doorway_beams(filler, beams)
	for(var/turf/old as anything in previous)
		if(!daylight_spill_tiles?[old])
			old.set_doorway_light(src, null)
	for(var/turf/current as anything in daylight_spill_tiles)
		current.set_doorway_light(src, daylight_spill_tiles[current])

/obj/structure/machinery/door/proc/append_doorway_beams(turf/threshold, list/beams)
	for(var/direction in GLOB.cardinals)
		var/turf/outside = get_step(threshold, turn(direction, 180))
		var/turf/inside = get_step(threshold, direction)
		if(!istype(outside, /turf/open) || istype(outside, /turf/open/space) || IS_OPAQUE_TURF(outside) || !daylight_exposed(get_area(outside)))
			continue
		if(!istype(inside, /turf/open) || IS_OPAQUE_TURF(inside) || daylight_exposed(get_area(inside)))
			continue
		LAZYSET(daylight_spill_tiles, threshold, beams[1])
		var/turf/target = inside
		for(var/depth in 1 to 3)
			if(!istype(target, /turf/open) || IS_OPAQUE_TURF(target) || daylight_exposed(get_area(target)))
				break
			LAZYSET(daylight_spill_tiles, target, beams[depth + 1])
			target = get_step(target, direction)

/turf/proc/set_doorway_light(obj/structure/machinery/door/source, mutable_appearance/beam)
	if(beam)
		LAZYSET(daylight_spill_sources, source, beam)
	else
		LAZYREMOVE(daylight_spill_sources, source)
	var/mutable_appearance/strongest
	for(var/obj/structure/machinery/door/door as anything in daylight_spill_sources)
		var/mutable_appearance/candidate = daylight_spill_sources[door]
		if(!strongest || candidate.alpha > strongest.alpha)
			strongest = candidate
	if(daylight_spill == strongest)
		return
	if(daylight_spill)
		overlays -= daylight_spill
	daylight_spill = strongest
	if(daylight_spill)
		overlays += daylight_spill
		luminosity = max(luminosity, 1)
	else
		static_lighting_object?.update()

/datum/controller/subsystem/dima_daylight
	var/list/doorway_light

/datum/controller/subsystem/dima_daylight/proc/update_doorway_lights(datum/dima_light_profile/settings)
	doorway_light = list()
	for(var/strength in list(0.60, 0.44, 0.27, 0.13))
		var/mutable_appearance/beam = mutable_appearance('icons/effects/alphacolors.dmi', "white", plane = LIGHTING_PLANE)
		beam.layer = LIGHTING_PRIMARY_LAYER
		beam.blend_mode = BLEND_ADD
		beam.color = settings.color
		beam.alpha = round(settings.brightness * strength)
		doorway_light += beam
	for(var/obj/structure/machinery/door/door as anything in GLOB.doorway_light_sources)
		door.refresh_doorway_daylight()
		CHECK_TICK
