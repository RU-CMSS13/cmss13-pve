#if defined(UNIT_TESTS) && defined(SCENE_VISUAL_TESTS)
/obj/docking_port/mobile/marine_dropship/multiz/scene_fixture
	id = "scene_visual_test_mohawk"

/area/scene_visual_fixture
	unique = FALSE

/area/scene_visual_fixture/exterior
	ceiling = CEILING_NONE
	daytime_affected = TRUE
	weather_enabled = TRUE

/area/scene_visual_fixture/shelter
	ceiling = CEILING_METAL
	daytime_affected = FALSE

/datum/unit_test/scene_visuals
	focus = TRUE

/datum/unit_test/scene_visuals/Run()
	var/obj/docking_port/stationary/air_dock = SSshuttle.getDock("[GROUND_MAP]_airspace")
	var/turf/air = get_turf(air_dock)
	var/turf/surface = SSmapping.get_turf_below(air)
	if(!air || !surface || SSmapping.get_turf_above(surface) != air)
		return Fail("The ground map needs a reciprocal link to its airspace", __FILE__, __LINE__)
	for(var/level in 1 to length(SSmapping.z_list))
		if(is_ground_level(surface.z))
			break
		surface = SSmapping.get_turf_below(surface)
		if(!surface)
			return Fail("The map airspace did not lead down to ground", __FILE__, __LINE__)

	var/turf/origin
	for(var/turf/open/candidate in block(locate(8, 8, surface.z), locate(world.maxx - 8, world.maxy - 8, surface.z)))
		var/open_strip = TRUE
		for(var/offset in -5 to 4)
			var/turf/open/tile = locate(candidate.x + offset, candidate.y, candidate.z)
			if(!istype(tile) || istype(tile, /turf/open/space) || tile.density || IS_OPAQUE_TURF(tile))
				open_strip = FALSE
				break
		if(open_strip)
			origin = candidate
			break
	if(!origin)
		return Fail("The scene fixture needs an unobstructed strip of ground", __FILE__, __LINE__)
	var/area/exterior = new /area/scene_visual_fixture/exterior
	var/area/shelter = new /area/scene_visual_fixture/shelter
	var/list/floors = list()
	for(var/offset in -1 to 4)
		var/turf/ground = locate(origin.x + offset, origin.y, origin.z)
		ground = ground.ChangeTurf(/turf/open/asphalt/cement)
		ground.change_area(get_area(ground), offset < 0 ? exterior : shelter)
		floors += ground

	var/datum/dima_light_profile/day = SSdima_daylight.profiles["day"]
	SSdima_daylight.update_doorway_lights(day)
	var/turf/threshold = floors[2]
	var/turf/near_floor = floors[3]
	var/turf/far_floor = floors[5]
	var/turf/beyond = floors[6]
	var/obj/structure/machinery/door/door = allocate(/obj/structure/machinery/door, threshold)
	door.open(TRUE)
	door.finish_open()
	if(!near_floor.daylight_spill || !far_floor.daylight_spill || !near_floor.luminosity || near_floor.daylight_spill.alpha <= far_floor.daylight_spill.alpha || beyond.daylight_spill)
		var/turf/outside = floors[1]
		Fail("Door spill failed, near=[near_floor.daylight_spill?.alpha], far=[far_floor.daylight_spill?.alpha], beyond=[beyond.daylight_spill?.alpha], open=[!door.density], outside area=[outside.loc.type], fixture=[exterior.daytime_affected], opaque=[IS_OPAQUE_TURF(outside)]", __FILE__, __LINE__)
	door.close(TRUE)
	door.finish_close()
	if(near_floor.daylight_spill || far_floor.daylight_spill)
		Fail("Closing the exterior door should remove its spill", __FILE__, __LINE__)

	var/obj/projectile/round = allocate(/obj/projectile, near_floor)
	round.ammo = allocate(/datum/ammo/bullet/rifle)
	round.angle = dir2angle(EAST)
	var/obj/structure/barricade/wooden/wood = allocate(/obj/structure/barricade/wooden, near_floor)
	var/obj/structure/barricade/metal/metal = allocate(/obj/structure/barricade/metal, far_floor)
	near_floor.bullet_act(round)
	wood.bullet_ping(round)
	metal.bullet_ping(round)
	var/list/impact_states = list()
	for(var/turf/impact_turf as anything in list(near_floor, far_floor))
		for(var/obj/effect/temp_visual/scene_particles/impact in impact_turf)
			impact_states |= impact.particles.icon_state
	if(!("stone" in impact_states) || !("wood" in impact_states) || !("metal" in impact_states))
		Fail("Bullet impacts did not select concrete dust, wood chips and metal sparks, got [english_list(impact_states)]", __FILE__, __LINE__)

	var/turf/open/dirt = locate(origin.x - 4, origin.y, origin.z)
	dirt = dirt.ChangeTurf(/turf/open/gm/dirt)
	for(var/turf/open/landing_tile in range(1, dirt))
		landing_tile.change_area(get_area(landing_tile), exterior)
	var/obj/docking_port/stationary/marine_dropship/landing = allocate(/obj/docking_port/stationary/marine_dropship, dirt)
	landing.width = 1
	landing.height = 1
	landing.dwidth = 0
	landing.dheight = 0
	var/obj/docking_port/mobile/marine_dropship/multiz/scene_fixture/mohawk = allocate(/obj/docking_port/mobile/marine_dropship/multiz/scene_fixture, dirt)
	var/old_weather = SSweather.is_weather_event
	var/datum/weather_event/old_event = SSweather.weather_event_instance
	var/list/old_areas = SSweather.weather_areas
	SSweather.weather_areas = list(exterior)
	SSweather.is_weather_event = FALSE
	var/dry_kind = dirt.rotor_wash_kind()
	SSweather.weather_event_instance = allocate(/datum/weather_event/light_rain)
	SSweather.is_weather_event = TRUE
	var/wet_kind = dirt.rotor_wash_kind()
	var/exposed = dirt.outdoor_rain_rate()
	var/covered = near_floor.outdoor_rain_rate()
	landing.on_prearrival(mohawk)
	SSweather.is_weather_event = old_weather
	SSweather.weather_event_instance = old_event
	SSweather.weather_areas = old_areas
	var/wash_count = 0
	for(var/obj/effect/temp_visual/scene_particles/wash in range(1, dirt))
		if(wash.particles.icon_state == "rotor_mist")
			wash_count++
	if(dry_kind != "rotor_dust" || wet_kind != "rotor_mist" || !wash_count)
		Fail("Mohawk arrival should use dust on dry dirt and mist in rain, got dry=[dry_kind], wet=[wet_kind], mist=[wash_count]", __FILE__, __LINE__)
	if(!exposed || covered || dirt.wet_ground_state(TRUE) != "earth" || next_ground_wetness(1, 0, 9 SECONDS) != 0.5)
		Fail("Outdoor wetness should respect shelter and progressively dry, got exposed=[exposed], covered=[covered]", __FILE__, __LINE__)
	if(!("puddle_rain" in icon_states('modular/scene_visuals/icons/wet_ground.dmi')))
		Fail("The rainy puddle animation was not packaged", __FILE__, __LINE__)

	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human, dirt)
	person.apply_blast_concussion(TRUE)
	var/datum/status_effect/blast_concussion/concussion = person.blast_concussion
	if(!concussion || concussion.recovery_intensity() != 1)
		return Fail("Severe concussion should start at full intensity", __FILE__, __LINE__)
	concussion.update_duration(15 SECONDS)
	if(abs(concussion.recovery_intensity() - 0.5) > 0.01 || !isdeaf(person))
		return Fail("Final recovery should ease the presentation while deafness remains active", __FILE__, __LINE__)
	concussion.update_duration(0)
	if(person.blast_concussion || person.has_blast_deafness())
		return Fail("The concussion effect should clear at expiry", __FILE__, __LINE__)
#endif
