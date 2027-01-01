/atom/proc/projectile_surface_material()
	return

/turf/closed/wall/projectile_surface_material()
	return "metal"

/turf/closed/wall/wood/projectile_surface_material()
	return "wood"

/turf/closed/wall/rock/projectile_surface_material()
	return "stone"

/turf/closed/wall/mineral/sandstone/projectile_surface_material()
	return "stone"

/turf/closed/wall/ancient_temple/sandstone/projectile_surface_material()
	return "stone"

/turf/closed/mineral/projectile_surface_material()
	return "stone"

/turf/open/asphalt/projectile_surface_material()
	return "stone"

/turf/open/floor/hybrisa/tile/cementflat/projectile_surface_material()
	return "stone"

/turf/open/hybrisa/street/projectile_surface_material()
	return "stone"

/turf/open/floor/plating/projectile_surface_material()
	return "metal"

/turf/open/floor/projectile_surface_material()
	if(is_wood_floor())
		return "wood"
	if(is_plasteel_floor())
		return "metal"

/turf/open/floor/hybrisa/wood/projectile_surface_material()
	return "wood"

/obj/structure/barricade/wooden/projectile_surface_material()
	return "wood"

/obj/structure/barricade/metal/projectile_surface_material()
	return "metal"

/obj/structure/fence/projectile_surface_material()
	return "metal"

/obj/structure/machinery/door/projectile_surface_material()
	return glass ? "glass" : "metal"

/obj/structure/machinery/door/airlock/projectile_surface_material()
	return glass ? "glass" : "airlock"

/obj/structure/window/projectile_surface_material()
	return "glass"

/obj/structure/machinery/door/window/projectile_surface_material()
	return "glass"

/proc/show_surface_impact(atom/target, obj/projectile/projectile, offset_x = 0, offset_y = 0)
	if(!projectile?.ammo || !((projectile.ammo.flags_ammo_behavior | projectile.projectile_override_flags) & AMMO_BALLISTIC))
		return FALSE
	var/material = target.projectile_surface_material()
	var/turf/impact = get_turf(target)
	if(!material || !impact)
		return FALSE
	var/size_x = clamp(projectile.pixel_x + offset_x, -12, 12)
	var/size_y = clamp(projectile.pixel_y + offset_y, -12, 12)
	var/angle = projectile.angle + (material == "glass" ? 0 : 180)
	new /obj/effect/temp_visual/scene_particles(impact, material, angle, size_x, size_y)
	return TRUE

/particles/scene_visuals
	icon = 'modular/scene_visuals/icons/particles.dmi'
	width = 128
	height = 128
	count = 8
	spawning = 4
	lifespan = 5
	fade = 4
	scale = generator(GEN_NUM, 0.75, 1)
	friction = 0.13
	spin = generator(GEN_NUM, -18, 18)

/particles/scene_visuals/stone
	lifespan = 10
	fade = 8
	scale = generator(GEN_NUM, 0.6, 0.95)
	grow = 0.08
	spin = 0

/particles/scene_visuals/wood
	lifespan = 7
	fade = 4
	spin = generator(GEN_NUM, -30, 30)

/particles/scene_visuals/glass
	icon = 'modular/scene_visuals/icons/glass_shard.dmi'
	count = 10
	lifespan = 9
	fade = 6
	spawning = 4
	scale = generator(GEN_NUM, 0.4, 1)
	spin = generator(GEN_NUM, -40, 40)
	gravity = list(0, -0.22)

/particles/scene_visuals/airlock
	count = 12
	spawning = 6
	lifespan = 7
	fade = 6
	scale = generator(GEN_NUM, 0.65, 1.3)

/obj/effect/temp_visual/scene_particles
	name = "surface particles"
	randomdir = FALSE
	duration = 0.6 SECONDS
	plane = ABOVE_GAME_PLANE

/obj/effect/temp_visual/scene_particles/Initialize(mapload, particle_kind, angle, origin_x = 0, origin_y = 0)
	pixel_x = origin_x
	pixel_y = origin_y
	var/sprite_state = particle_kind == "airlock" ? "metal" : particle_kind
	icon = particle_kind == "glass" ? 'modular/scene_visuals/icons/glass_shard.dmi' : 'modular/scene_visuals/icons/particles.dmi'
	icon_state = sprite_state
	addtimer(CALLBACK(src, PROC_REF(clear_impact_flash)), 0.25 SECONDS)
	. = ..()
	switch(particle_kind)
		if("stone")
			particles = new /particles/scene_visuals/stone
		if("wood")
			particles = new /particles/scene_visuals/wood
		if("glass")
			particles = new /particles/scene_visuals/glass
		if("airlock")
			particles = new /particles/scene_visuals/airlock
		else
			particles = new /particles/scene_visuals
	particles.icon_state = sprite_state
	var/speed = particle_kind == "stone" ? 1.3 : 3.2
	var/spread = 1.15
	if(particle_kind == "glass" || particle_kind == "airlock")
		speed = 5
		spread = 2.4
	var/dx = sin(angle) * speed
	var/dy = cos(angle) * speed
	particles.velocity = generator(GEN_VECTOR, list(dx - spread, dy - spread), list(dx + spread, dy + spread))
	addtimer(CALLBACK(src, PROC_REF(stop_scene_particles)), 0.25 SECONDS)

/obj/effect/temp_visual/scene_particles/proc/clear_impact_flash()
	icon = null

/obj/effect/temp_visual/scene_particles/proc/stop_scene_particles()
	particles.spawning = 0
