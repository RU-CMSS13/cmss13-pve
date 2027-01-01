SUBSYSTEM_DEF(scene_atmosphere)
	name = "Scene atmosphere"
	flags = SS_NO_INIT
	priority = SS_PRIORITY_SOUNDSCAPE
	wait = 0.6 SECONDS
	var/list/viewers_pending
	var/list/beams_pending
	var/list/datum/component/overlay_lighting/active_beams = list()
	var/rain_was_playing = FALSE

/datum/controller/subsystem/scene_atmosphere/fire(resumed)
	if(!resumed)
		var/raining = is_scene_raining()
		viewers_pending = (raining || rain_was_playing) ? GLOB.clients.Copy() : null
		rain_was_playing = raining
		beams_pending = active_beams.Copy()
	while(length(viewers_pending))
		var/client/viewer = viewers_pending[length(viewers_pending)]
		viewers_pending.len--
		viewer?.refresh_scene_rain()
		if(MC_TICK_CHECK)
			return
	while(length(beams_pending))
		var/datum/component/overlay_lighting/beam = beams_pending[length(beams_pending)]
		beams_pending.len--
		if(!beam?.show_flashlight_air())
			active_beams -= beam
		if(MC_TICK_CHECK)
			return

/proc/is_scene_raining()
	return SSweather.is_weather_event && SSweather.weather_event_instance?.visor_rain_rate > 0

/turf/proc/hears_open_rain()
	for(var/direction in GLOB.cardinals)
		var/turf/nearby = src
		for(var/step in 1 to 3)
			var/turf/next = get_step(nearby, direction)
			if(!next || next.density || IS_OPAQUE_TURF(next) || !nearby.Adjacent(next))
				break
			var/obj/structure/machinery/door/door = locate() in next
			if(door?.density)
				break
			nearby = next
			if(nearby.is_outdoor_rain_surface())
				return TRUE
	return FALSE

/client
	var/scene_rain_file
	var/scene_rain_volume
	var/scene_rain_muffle

/client/proc/refresh_scene_rain()
	var/turf/listener = get_turf(mob)
	if(!is_scene_raining() || !listener || !is_ground_level(listener.z) || !(prefs.toggles_sound & SOUND_AMBIENCE))
		if(scene_rain_file)
			sound_to(src, sound(null, wait = FALSE, channel = SOUND_CHANNEL_SCENE_RAIN))
			scene_rain_file = null
		return

	var/area/location = get_area(listener)
	var/rain_file = 'modular/scene_visuals/sound/rain_outside.ogg'
	var/volume = 12
	var/muffle = MUFFLE_HIGH
	if(listener.is_outdoor_rain_surface())
		volume = 36
		muffle = 0
	else if(listener.hears_open_rain())
		volume = 25
		muffle = MUFFLE_LOW
	else if(location?.ceiling == CEILING_METAL)
		rain_file = 'modular/scene_visuals/sound/rain_metal.ogg'
		volume = 29
		muffle = MUFFLE_LOW

	var/strength = clamp(SSweather.weather_event_instance.visor_rain_rate * 3 + 0.4, 0.65, 1)
	volume = round(volume * strength * volume_preferences[VOLUME_AMB])
	if(scene_rain_file == rain_file && scene_rain_volume == volume && scene_rain_muffle == muffle)
		return

	var/sound/rain = sound(rain_file, repeat = TRUE, wait = FALSE, channel = SOUND_CHANNEL_SCENE_RAIN)
	if(scene_rain_file == rain_file)
		rain.file = null
		rain.status = SOUND_UPDATE
	rain.volume = volume
	rain.echo = list(muffle)
	scene_rain_file = rain_file
	scene_rain_volume = volume
	scene_rain_muffle = muffle
	sound_to(src, rain)

/datum/weather_event/proc/show_colony_lightning()
	var/thunder = pick(SCAPE_PL_THUNDER)
	var/delay = rand(11, 28)
	for(var/client/viewer as anything in GLOB.clients)
		var/turf/listener = get_turf(viewer.mob)
		if(!listener || !is_ground_level(listener.z))
			continue
		var/atom/movable/screen/plane_master/lighting/exterior/lighting = viewer.mob.hud_used?.plane_masters?["[EXTERIOR_LIGHTING_PLANE]"]
		if(lighting)
			lighting.alpha = 0
			animate(lighting, alpha = min(GLOB.minimum_exterior_lighting_alpha, viewer.mob.lighting_alpha), time = 0.9 SECONDS)
		addtimer(CALLBACK(viewer, TYPE_PROC_REF(/client, play_colony_thunder), thunder, listener.z), delay)

/client/proc/play_colony_thunder(thunder_file, strike_z)
	var/turf/listener = get_turf(mob)
	if(!listener || listener.z != strike_z)
		return
	var/exposure = listener.is_outdoor_rain_surface() ? 2 : (listener.hears_open_rain() ? 1 : 0)
	var/sound/thunder = sound(thunder_file, wait = FALSE, channel = get_free_channel())
	thunder.volume = (exposure == 2 ? 68 : (exposure == 1 ? 46 : 24)) * volume_preferences[VOLUME_SFX]
	thunder.echo = list(exposure == 2 ? 0 : (exposure == 1 ? MUFFLE_LOW : MUFFLE_HIGH))
	if(mob.ear_deaf || (mob.sdisabilities & DISABILITY_DEAF))
		thunder.status |= SOUND_MUTE
	sound_to(src, thunder)
