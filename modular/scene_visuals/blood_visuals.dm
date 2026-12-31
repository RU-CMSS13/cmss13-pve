#define VISUAL_BLOOD_ICON 'modular/scene_visuals/icons/blood_stains.dmi'
#define VISUAL_BLOOD_POOL "blood pool"
#define VISUAL_BLOOD_WALL "blood on wall"

SUBSYSTEM_DEF(blood_visuals)
	name = "Blood stains"
	flags = SS_NO_INIT
	priority = SS_PRIORITY_SOUNDSCAPE
	wait = 2 SECONDS
	var/list/wet_pools = list()
	var/list/outdoor_pools = list()
	var/list/work

/datum/controller/subsystem/blood_visuals/fire(resumed)
	if(!resumed)
		work = wet_pools.Copy()
		if(is_scene_raining())
			work |= outdoor_pools
	while(length(work))
		var/obj/effect/decal/cleanable/blood/splatter/progressive/pool = work[length(work)]
		work.len--
		if(!QDELETED(pool))
			pool.process_blood_stain()
		if(MC_TICK_CHECK)
			return

/mob/living/carbon/human/proc/uses_visual_blood(blood_color = BLOOD_COLOR_HUMAN)
	return blood_color == BLOOD_COLOR_HUMAN && !(species?.flags & (NO_BLOOD | IS_SYNTHETIC)) && (!SSticker.mode || !MODE_HAS_TOGGLEABLE_FLAG(MODE_BLOOD_OPTIMIZATION))

/turf/proc/add_visual_blood(volume, drag_direction = 0)
	if(!can_bloody || density || istype(src, /turf/open/space) || istype(src, /turf/open/gm/river))
		return FALSE
	var/obj/effect/decal/cleanable/blood/splatter/progressive/pool = cleanables?[VISUAL_BLOOD_POOL]
	if(QDELETED(pool))
		pool = new(src)
	if(QDELETED(pool))
		return FALSE
	pool.receive_blood(volume, drag_direction)
	return TRUE

/obj/effect/decal/cleanable/blood/splatter/progressive
	icon = VISUAL_BLOOD_ICON
	icon_state = "floor1"
	basecolor = BLOOD_COLOR_HUMAN
	random_icon_states = null
	randomized = FALSE
	drying_time = 0
	amount = 0
	cleanable_type = VISUAL_BLOOD_POOL
	var/volume = 0
	var/washed = 0
	var/last_deposit
	var/last_update
	var/smear_direction
	var/material = "floor"
	var/painted_gloss = -1
	var/pool_suffix = ""

/obj/effect/decal/cleanable/blood/splatter/progressive/Initialize(mapload)
	. = ..()
	if(!cleanable_turf)
		return INITIALIZE_HINT_QDEL
	var/variant = rand(0, 6)
	if(variant)
		pool_suffix = "_[variant]"
		icon = 'modular/scene_visuals/icons/blood_pools.dmi'
	var/turf/open/surface = cleanable_turf
	if(istype(surface) && surface.get_dirt_type() != NO_DIRT)
		material = "soil"
	else if(cleanable_turf.projectile_surface_material() == "metal")
		material = "metal"
	last_update = world.time
	pixel_x = rand(-2, 2)
	pixel_y = rand(-2, 2)
	if(cleanable_turf.is_outdoor_rain_surface())
		SSblood_visuals.outdoor_pools += src

/obj/effect/decal/cleanable/blood/splatter/progressive/Destroy()
	SSblood_visuals.wet_pools -= src
	SSblood_visuals.outdoor_pools -= src
	return ..()

/obj/effect/decal/cleanable/blood/splatter/progressive/proc/receive_blood(added_volume, drag_direction)
	if(overlayed_image)
		clear_overlay()
		forceMove(cleanable_turf)
	volume = min(24, volume + added_volume)
	washed = max(0, washed - added_volume * 0.06)
	last_deposit = world.time
	last_update = world.time
	if(drag_direction)
		smear_direction = drag_direction
	amount = volume >= 3 ? clamp(ceil(volume * 0.65), 2, 8) : 0
	SSblood_visuals.wet_pools |= src
	painted_gloss = -1
	process_blood_stain()

/obj/effect/decal/cleanable/blood/splatter/progressive/proc/process_blood_stain()
	if(!volume || QDELETED(cleanable_turf) || cleanable_turf.cleanables?[VISUAL_BLOOD_POOL] != src)
		qdel(src)
		return
	var/elapsed = clamp((world.time - last_update) / (1 SECONDS), 0, 4)
	last_update = world.time
	washed += cleanable_turf.outdoor_rain_rate() * elapsed * (material == "soil" ? 0.054 : 0.078)
	if(washed >= 1)
		qdel(src)
		return

	var/dry_after = material == "soil" ? 28 SECONDS : 45 SECONDS
	var/freshness = max(0, 1 - (world.time - last_deposit) / dry_after)
	if(!freshness)
		SSblood_visuals.wet_pools -= src
		amount = 0
	var/size = clamp(ceil((volume * (1 - washed * 0.55)) / 5), 1, 4)
	var/new_state = "[material][size][pool_suffix]"
	var/new_alpha = round(255 * (1 - washed), 15)
	var/gloss = material == "soil" ? 0 : round(freshness * new_alpha * (material == "metal" ? 0.45 : 0.32), 12)
	var/new_color = BlendRGB(basecolor, "#431413", round(1 - freshness, 0.2))
	var/was_overlayed = !!overlayed_image
	if(icon_state != new_state || alpha != new_alpha || color != new_color || painted_gloss != gloss)
		clear_overlay()
		icon_state = new_state
		alpha = new_alpha
		color = new_color
		painted_gloss = gloss
		overlays.Cut()
		if(smear_direction)
			var/image/smear = image(VISUAL_BLOOD_ICON, icon_state = "smear")
			smear.transform = matrix().Turn(dir2angle(smear_direction))
			overlays += smear
		if(gloss)
			var/image/sheen = image(icon, icon_state = "gloss[size][pool_suffix]")
			sheen.appearance_flags = RESET_COLOR | RESET_ALPHA
			sheen.alpha = gloss
			overlays += sheen
	if(!freshness && !overlayed_image && (isturf(loc) || was_overlayed))
		create_overlay()

/mob/living/carbon/human/proc/show_visual_blood_hit(direction)
	var/turf/origin = loc
	if(!istype(origin) || !origin.can_bloody || !uses_visual_blood(get_blood_color()))
		return FALSE
	origin.add_visual_blood(1.3)
	var/turf/landing = origin
	if(direction)
		for(var/step in 1 to 2)
			var/turf/next = get_step(landing, direction)
			if(!next || !landing.Adjacent(next))
				break
			if(istype(next, /turf/closed/wall))
				if(!next.cleanables?[VISUAL_BLOOD_WALL])
					new /obj/effect/decal/cleanable/blood/wall_impact(next)
				break
			if(next.density || IS_OPAQUE_TURF(next))
				break
			landing = next
	if(landing != origin)
		landing.add_visual_blood(1)
	new /obj/effect/temp_visual/visual_blood_drops(origin, direction || dir)
	return TRUE

/obj/effect/decal/cleanable/blood/wall_impact
	name = "blood spatter"
	icon = VISUAL_BLOOD_ICON
	icon_state = "wall"
	random_icon_states = null
	randomized = FALSE
	drying_time = 0
	amount = 0
	basecolor = BLOOD_COLOR_HUMAN
	color = BLOOD_COLOR_HUMAN
	cleanable_type = VISUAL_BLOOD_WALL
	overlay_on_initialize = TRUE
	plane = GAME_PLANE
	layer = ABOVE_MOB_LAYER

/particles/visual_blood_drops
	icon = VISUAL_BLOOD_ICON
	icon_state = "drop"
	width = 128
	height = 128
	count = 7
	spawning = 4
	lifespan = 7
	fade = 4
	gravity = list(0, -0.22)
	scale = generator(GEN_NUM, 0.45, 0.9)

/obj/effect/temp_visual/visual_blood_drops
	name = "blood droplets"
	plane = ABOVE_GAME_PLANE
	randomdir = FALSE
	duration = 0.55 SECONDS
	color = BLOOD_COLOR_HUMAN

/obj/effect/temp_visual/visual_blood_drops/Initialize(mapload, direction)
	. = ..()
	var/angle = dir2angle(direction)
	var/dx = sin(angle) * 5
	var/dy = cos(angle) * 5
	particles = new /particles/visual_blood_drops
	particles.velocity = generator(GEN_VECTOR, list(dx - 1.6, dy - 1.6), list(dx + 1.6, dy + 1.6))
	addtimer(CALLBACK(src, PROC_REF(stop_drops)), 0.2 SECONDS)

/obj/effect/temp_visual/visual_blood_drops/proc/stop_drops()
	particles.spawning = 0

/mob/living/carbon/human
	var/next_visual_blood_step = 0

/mob/living/carbon/human/proc/leave_visual_blood_step(turf/previous, turf/ground)
	if(!previous || !ground || previous == ground || previous.z != ground.z || !blood_volume || world.time < next_visual_blood_step)
		return
	if(!is_bleeding() || !uses_visual_blood(get_blood_color()))
		return
	var/dragged = pulledby && pulledby.grab_level != GRAB_CARRY && body_position == LYING_DOWN
	if(dragged)
		previous.add_visual_blood(1.1, get_dir(previous, ground))
	else if(body_position == STANDING_UP)
		previous.add_visual_blood(0.65)
	next_visual_blood_step = world.time + (dragged ? 0.25 SECONDS : 0.65 SECONDS)

#undef VISUAL_BLOOD_ICON
#undef VISUAL_BLOOD_POOL
#undef VISUAL_BLOOD_WALL
