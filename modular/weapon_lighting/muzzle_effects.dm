/particles/gun_muzzle_smoke
	icon = 'icons/effects/effects.dmi'
	icon_state = "smoke"
	width = 96
	height = 96
	count = 6
	spawning = 3
	lifespan = 9
	fade = 6
	scale = generator(GEN_NUM, 0.17, 0.27)
	grow = 0.025
	friction = 0.18
	spin = generator(GEN_NUM, -9, 9)

/obj/effect/temp_visual/gun_muzzle_emission
	name = "muzzle flash and smoke"
	duration = 0.8 SECONDS
	randomdir = FALSE
	light_system = MOVABLE_LIGHT
	light_power = 0.55

/obj/effect/temp_visual/gun_muzzle_emission/Initialize(mapload, muzzle_x, muzzle_y, angle, flash_range, flash_color, emit_smoke)
	pixel_x = muzzle_x
	pixel_y = muzzle_y
	light_range = flash_range
	light_on = flash_range > 0
	light_color = flash_color
	. = ..()
	if(emit_smoke)
		particles = new /particles/gun_muzzle_smoke
		var/axis_x = sin(angle) * 2.8
		var/axis_y = cos(angle) * 2.8
		particles.velocity = generator(GEN_VECTOR, list(axis_x - 1, axis_y - 1), list(axis_x + 1, axis_y + 1))
	addtimer(CALLBACK(src, PROC_REF(stop_emission)), 0.1 SECONDS)

/obj/effect/temp_visual/gun_muzzle_emission/proc/stop_emission()
	set_light_on(FALSE)
	if(particles)
		particles.spawning = 0

/// Sprite offsets for the muzzle of a held gun. These also anchor the rail beam.
/proc/held_gun_muzzle_offset(firing_angle)
	var/angle = ((firing_angle % 360) + 360) % 360
	switch(angle)
		if(0)
			return list(0, 13)
		if(1 to 44)
			return list(round(6 * angle / 45), 13)
		if(45)
			return list(13, 13)
		if(46 to 89)
			return list(13, round(6 * (90 - angle) / 45))
		if(90)
			return list(13, 0)
		if(91 to 134)
			return list(13, round(-4 * (angle - 90) / 45))
		if(135)
			return list(13, -10)
		if(136 to 179)
			return list(round(4 * (180 - angle) / 45), -12)
		if(180)
			return list(0, -12)
		if(181 to 224)
			return list(round(-6 * (angle - 180) / 45), -12)
		if(225)
			return list(-12, -12)
		if(226 to 269)
			return list(-12, round(-12 * (270 - angle) / 45))
		if(270)
			return list(-12, 0)
		if(271 to 314)
			return list(-12, round(8 * (angle - 270) / 45))
		if(315)
			return list(-12, 13)
		if(316 to 359)
			return list(round(-12 * (360 - angle) / 45), 13)
	return list(0, 0)
