/datum/component/overlay_lighting
	var/scene_beam_angle
	var/scene_beam_reach
	var/scene_beam_offset_x
	var/scene_beam_offset_y
	var/scene_mote_angle
	var/turf/scene_mote_origin
	var/obj/effect/temp_visual/flashlight_air/scene_motes

/datum/component/overlay_lighting/proc/track_flashlight_air(angle, reach, offset_x = 0, offset_y = 0)
	if(!ismob(current_holder) && !istype(parent, /obj/item))
		return
	if(!QDELETED(scene_motes) && (scene_mote_origin != get_turf(current_holder) || abs(((angle - scene_mote_angle + 180) %% 360) - 180) > 10 || reach < scene_beam_reach))
		QDEL_NULL(scene_motes)
	scene_beam_angle = angle
	scene_beam_reach = reach
	scene_beam_offset_x = offset_x
	scene_beam_offset_y = offset_y
	SSscene_atmosphere.active_beams[src] = TRUE

/datum/component/overlay_lighting/proc/stop_flashlight_air()
	SSscene_atmosphere.active_beams -= src
	QDEL_NULL(scene_motes)
	scene_mote_origin = null

/datum/component/overlay_lighting/proc/show_flashlight_air()
	var/atom/movable/source = parent
	if(QDELETED(src) || !source?.light_on || !current_holder || !(cone in current_holder.underlays))
		return FALSE
	var/turf/origin = get_turf(current_holder)
	if(!origin || !is_ground_level(origin.z) || scene_beam_reach < 1)
		return TRUE

	var/reach = min(scene_beam_reach, 4)
	var/distance = rand(10, round(reach * 10)) / 10
	var/sample_x = scene_beam_offset_x + sin(scene_beam_angle) * distance * world.icon_size
	var/sample_y = scene_beam_offset_y + cos(scene_beam_angle) * distance * world.icon_size
	var/tile_x = round(0.5 + sample_x / world.icon_size)
	var/tile_y = round(0.5 + sample_y / world.icon_size)
	var/turf/open/surface = locate(origin.x + tile_x, origin.y + tile_y, origin.z)
	if(!istype(surface) || IS_OPAQUE_TURF(surface))
		return TRUE
	var/area/location = get_area(surface)
	var/mist = surface.outdoor_rain_rate() > 0
	var/smoke = surface.colony_smoke?.smoke_density >= 18
	QDEL_NULL(scene_motes)
	if(mist || smoke || location?.ceiling > CEILING_NONE)
		scene_motes = new(surface, mist, round(sample_x - tile_x * world.icon_size), round(sample_y - tile_y * world.icon_size), smoke)
		scene_mote_origin = origin
		scene_mote_angle = scene_beam_angle
	return TRUE

/particles/flashlight_air
	icon = 'modular/scene_visuals/icons/particles.dmi'
	width = 64
	height = 64
	count = 7
	spawning = 1
	lifespan = 11
	fade = 9
	gravity = list(0, 0.025)
	position = generator(GEN_VECTOR, list(-6, -6), list(6, 6))
	velocity = generator(GEN_VECTOR, list(-0.2, -0.15), list(0.25, 0.28))
	scale = generator(GEN_NUM, 0.13, 0.28)

/obj/effect/temp_visual/flashlight_air
	name = "particles in the beam"
	plane = ABOVE_GAME_PLANE
	layer = ABOVE_LYING_MOB_LAYER
	randomdir = FALSE
	duration = 0.8 SECONDS

/obj/effect/temp_visual/flashlight_air/Initialize(mapload, mist, offset_x, offset_y, smoke)
	. = ..()
	pixel_x = offset_x
	pixel_y = offset_y
	alpha = smoke ? 155 : (mist ? 135 : 105)
	particles = new /particles/flashlight_air
	particles.icon_state = mist ? "rotor_mist" : "stone"
