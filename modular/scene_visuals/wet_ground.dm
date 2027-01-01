#define WET_GROUND_RADIUS 7
#define WET_GROUND_DRY_TIME (18 SECONDS)

/turf/proc/is_outdoor_rain_surface()
	var/area/location = loc
	if(!location?.weather_enabled || location.ceiling > CEILING_NONE || !SSweather.weather_areas.Find(location))
		return FALSE
	var/turf/above = SSmapping.get_turf_above(src)
	return !above || istype(above, /turf/open/space) || istransparentturf(above)

/turf/proc/outdoor_rain_rate()
	var/rate = SSweather.weather_event_instance?.visor_rain_rate
	return SSweather.is_weather_event && rate && is_outdoor_rain_surface() ? rate : 0

/turf/open/proc/wet_ground_state(raining)
	if(istype(src, /turf/open/space) || density)
		return
	var/variant = (x * 23 + y * 17 + x * y * 7) % 19
	var/turf/open/gm/river/water = src
	if(istype(water) && !water.covered)
		return raining && variant < 8 ? "ripples[variant % 2]" : "water"
	var/material = projectile_surface_material()
	if(get_dirt_type() != NO_DIRT)
		if(variant < 2)
			return raining ? "puddle_rain" : "puddle"
		return "earth"
	if(material == "wood")
		return "earth"
	if(istype(src, /turf/open/floor) || material == "stone")
		if(variant < 3)
			return raining ? "puddle_rain" : "puddle"
		return material == "stone" ? "earth" : "metal"

/turf/open/proc/puddle_variant()
	// Use a different period from the placement pattern. Keep the outline when rain stops.
	return (x * 31 + y * 13 + z * 17 + (x * y % 23)) % 7

/image/wet_ground
	var/last_exposed_at
	var/last_exposed_wetness

/client
	var/list/wet_ground_images

SUBSYSTEM_DEF(wet_ground)
	name = "Wet ground"
	flags = SS_NO_INIT
	priority = SS_PRIORITY_SOUNDSCAPE
	wait = 1 SECONDS
	var/wetness = 0
	var/was_wet = FALSE
	var/list/current_run

/datum/controller/subsystem/wet_ground/fire(resumed)
	if(!resumed)
		var/rate = SSweather.is_weather_event ? SSweather.weather_event_instance?.visor_rain_rate : 0
		wetness = next_ground_wetness(wetness, rate, wait)
		if(wetness <= 0 && !was_wet)
			return
		was_wet = wetness > 0
		current_run = GLOB.clients.Copy()
	while(length(current_run))
		var/client/viewer = current_run[length(current_run)]
		current_run.len--
		viewer?.refresh_wet_ground(wetness)
		if(MC_TICK_CHECK)
			return

/proc/next_ground_wetness(wetness, rain_rate, elapsed)
	if(rain_rate > 0)
		return min(1, wetness + rain_rate * elapsed / (1 SECONDS))
	return max(0, wetness - elapsed / WET_GROUND_DRY_TIME)

/client/proc/refresh_wet_ground(wetness)
	var/list/previous = wet_ground_images
	var/list/current
	var/turf/center = get_turf(eye || mob)
	if(wetness > 0 && center && is_ground_level(center.z))
		var/raining = SSweather.is_weather_event && SSweather.weather_event_instance?.visor_rain_rate
		for(var/turf/open/ground in view(WET_GROUND_RADIUS, center))
			var/image/wet_ground/patch = previous?[ground]
			var/exposed = ground.is_outdoor_rain_surface()
			if(!exposed && !patch)
				continue
			var/last_exposed = patch?.last_exposed_at
			var/last_exposed_wetness = patch?.last_exposed_wetness
			var/amount = exposed ? wetness : max(0, last_exposed_wetness - (world.time - last_exposed) / WET_GROUND_DRY_TIME)
			var/state = ground.wet_ground_state(raining && exposed)
			var/puddle = state == "puddle" || state == "puddle_rain"
			var/variant = puddle ? ground.puddle_variant() : 0
			if(variant)
				state = "[state]_[variant]"
			var/opacity = round(clamp(amount * (puddle ? 400 : 255), 0, 255), 17)
			if(!state || opacity <= 0)
				continue
			if(!patch || patch.icon_state != state)
				if(patch)
					images -= patch
				var/ground_icon = variant ? 'modular/scene_visuals/icons/rain_pools.dmi' : 'modular/scene_visuals/icons/wet_ground.dmi'
				patch = new(ground_icon, ground, state, ABOVE_WEED_LAYER - 0.004)
				patch.last_exposed_at = last_exposed
				patch.last_exposed_wetness = last_exposed_wetness
				patch.plane = FLOOR_PLANE
				patch.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
				images += patch
			if(exposed)
				patch.last_exposed_at = world.time
				patch.last_exposed_wetness = wetness
			if(patch.alpha != opacity)
				patch.alpha = opacity
			LAZYSET(current, ground, patch)
			LAZYREMOVE(previous, ground)
	for(var/turf/old as anything in previous)
		images -= previous[old]
	wet_ground_images = current

#undef WET_GROUND_RADIUS
#undef WET_GROUND_DRY_TIME
