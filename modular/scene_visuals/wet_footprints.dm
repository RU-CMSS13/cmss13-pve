/mob/living/carbon/human
	var/wet_boot_steps = 0
	var/wet_boots_until = 0

/mob/living/carbon/human/Move(NewLoc, direction)
	var/turf/previous = loc
	. = ..()
	var/turf/open/ground = loc
	if(. && istype(ground))
		leave_visual_blood_step(previous, ground)
	if(!. || !istype(previous) || !istype(ground) || ground == previous || ground.z != previous.z || !shoes || stat != CONSCIOUS || body_position != STANDING_UP || !is_ground_level(ground.z))
		return
	if(ground.outdoor_rain_rate() > 0 || (SSwet_ground.wetness > 0.2 && ground.is_outdoor_rain_surface()))
		wet_boot_steps = 6
		wet_boots_until = world.time + 12 SECONDS
		return
	if(!wet_boot_steps || world.time >= wet_boots_until || istype(ground, /turf/open/space) || istype(ground, /turf/open/gm/river))
		return
	wet_boot_steps--
	if(!ground.wet_boot_print)
		new /obj/effect/temp_visual/wet_boot_print(ground, get_dir(previous, ground), wet_boot_steps)

/turf/open
	var/obj/effect/temp_visual/wet_boot_print/wet_boot_print

/obj/effect/temp_visual/wet_boot_print
	name = "wet boot print"
	icon = 'icons/effects/fluidtracks.dmi'
	icon_state = "human1"
	plane = FLOOR_PLANE
	layer = ABOVE_WEED_LAYER - 0.002
	color = "#607483"
	randomdir = FALSE
	duration = 9 SECONDS

/obj/effect/temp_visual/wet_boot_print/Initialize(mapload, direction, steps_left)
	. = ..()
	var/turf/open/ground = loc
	ground.wet_boot_print = src
	dir = direction
	icon_state = steps_left % 2 ? "human1" : "human2"
	alpha = 83 + steps_left * 12
	animate(src, alpha = 0, time = duration)

/obj/effect/temp_visual/wet_boot_print/Destroy()
	var/turf/open/ground = loc
	if(istype(ground) && ground.wet_boot_print == src)
		ground.wet_boot_print = null
	return ..()
