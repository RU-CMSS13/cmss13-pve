#define COLONY_FIRE_SMOLDERING 1
#define COLONY_FIRE_BURNING 2
#define COLONY_FIRE_EMBERS 3
#define COLONY_FIRE_LIMIT 256

GLOBAL_VAR_INIT(active_colony_fires, 0)

/turf/open
	var/obj/effect/colony_fire/colony_fire
	var/colony_floor_charred = FALSE
	var/colony_fire_wet_until = 0

/obj
	var/colony_combustible = FALSE
	var/colony_charred = FALSE

/obj/item/storage/box
	colony_combustible = TRUE

/obj/item/paper
	colony_combustible = TRUE

/obj/item/clothing/under
	colony_combustible = TRUE

/obj/structure/closet/coffin/woodencrate
	colony_combustible = TRUE

/obj/structure/largecrate/random/mini/wooden
	colony_combustible = TRUE

/obj/structure/surface/table/woodentable
	colony_combustible = TRUE

/obj/structure/bed/chair/wood
	colony_combustible = TRUE

/obj/structure/bed/sofa
	colony_combustible = TRUE

/obj/structure/barricade/wooden
	colony_combustible = TRUE

/turf/open/proc/colony_fire_floor()
	return !density && !istype(src, /turf/open/space) && !istype(src, /turf/open/gm/river)

/turf/open/proc/can_carry_colony_fire(turf/open/target)
	if(!istype(target) || !target.colony_fire_floor() || IS_OPAQUE_TURF(src) || IS_OPAQUE_TURF(target) || !Adjacent(target))
		return FALSE
	for(var/obj/structure/machinery/door/door in src)
		if(door.density)
			return FALSE
	for(var/obj/structure/machinery/door/door in target)
		if(door.density)
			return FALSE
	return TRUE

/turf/open/proc/has_colony_fire_fuel()
	if(!colony_floor_charred && projectile_surface_material() == "wood")
		return TRUE
	for(var/obj/fuel in contents)
		if(fuel.colony_combustible && !fuel.colony_charred)
			return TRUE
	return FALSE

/turf/open/proc/ignite_colony_fire(datum/cause_data/cause)
	if(!colony_fire_floor() || colony_fire || colony_fire_wet_until > world.time || GLOB.active_colony_fires >= COLONY_FIRE_LIMIT)
		return FALSE
	if(outdoor_rain_rate() >= 0.30 || !has_colony_fire_fuel())
		return FALSE
	new /obj/effect/colony_fire(src, cause)
	return TRUE

/turf/open/proc/cool_colony_fire(power)
	if(power <= 0 || (!colony_fire && !colony_smoke))
		return
	colony_fire_wet_until = world.time + 12 SECONDS
	if(colony_fire)
		colony_fire.finish_fire(src, cooled = TRUE)
	if(colony_smoke)
		colony_smoke.smoke_density = max(0, colony_smoke.smoke_density - power * 2)

/obj/effect/colony_fire
	name = "smoldering fire"
	icon = 'icons/effects/fire.dmi'
	icon_state = "dynamic_1"
	layer = BELOW_OBJ_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	anchored = TRUE
	light_system = STATIC_LIGHT
	light_color = "#ed8d40"
	alpha = 55
	var/phase = COLONY_FIRE_SMOLDERING
	var/phase_until
	var/reignited = FALSE
	var/has_burned = FALSE
	var/datum/cause_data/fire_cause

/obj/effect/colony_fire/Initialize(mapload, datum/cause_data/cause)
	. = ..()
	var/turf/open/ground = loc
	if(!istype(ground) || ground.colony_fire)
		return INITIALIZE_HINT_QDEL
	fire_cause = cause || create_cause_data(initial(name))
	ground.colony_fire = src
	GLOB.active_colony_fires++
	phase_until = world.time + 4 SECONDS
	set_light(1, 0.7)
	START_PROCESSING(SSobj, src)

/obj/effect/colony_fire/Destroy()
	STOP_PROCESSING(SSobj, src)
	var/turf/open/ground = loc
	if(istype(ground) && ground.colony_fire == src)
		ground.colony_fire = null
	if(phase_until)
		GLOB.active_colony_fires--
	fire_cause = null
	return ..()

/obj/effect/colony_fire/process(delta_time)
	var/turf/open/ground = loc
	if(!istype(ground) || ground.colony_fire != src || !ground.colony_fire_floor())
		qdel(src)
		return PROCESS_KILL
	if(ground.outdoor_rain_rate() >= 0.30)
		finish_fire(ground, cooled = TRUE)
		return PROCESS_KILL
	if(phase != COLONY_FIRE_EMBERS && !ground.has_colony_fire_fuel())
		finish_fire(ground)
		return PROCESS_KILL

	switch(phase)
		if(COLONY_FIRE_SMOLDERING)
			ground.add_colony_smoke(18)
			if(world.time >= phase_until)
				start_burning()
		if(COLONY_FIRE_BURNING)
			ground.add_colony_smoke(30)
			if(!(locate(/obj/flamer_fire) in ground))
				for(var/mob/living/occupant in ground)
					if(occupant.stat == DEAD)
						continue
					var/damage = max(0, 4 - occupant.check_fire_intensity_resistance())
					if(damage)
						occupant.last_damage_data = fire_cause
						occupant.apply_damage(damage, BURN)
			if(!ground.outdoor_rain_rate())
				for(var/direction in shuffle(GLOB.cardinals))
					var/turf/open/nearby = get_step(ground, direction)
					if(ground.can_carry_colony_fire(nearby) && nearby.ignite_colony_fire(fire_cause))
						break
			else
				phase_until -= 1 SECONDS
			if(world.time >= phase_until)
				phase = COLONY_FIRE_EMBERS
				phase_until = world.time + 6 SECONDS
				name = "hot embers"
				alpha = 53
				icon_state = "dynamic_1"
				set_light(1, 0.5)
		if(COLONY_FIRE_EMBERS)
			ground.add_colony_smoke(9)
			if(world.time >= phase_until)
				finish_fire(ground)
				return PROCESS_KILL
			if(!reignited && (locate(/obj/flamer_fire) in ground) && ground.has_colony_fire_fuel())
				reignited = TRUE
				start_burning()

/obj/effect/colony_fire/proc/start_burning()
	phase = COLONY_FIRE_BURNING
	phase_until = world.time + (reignited ? 6 SECONDS : 14 SECONDS)
	has_burned = TRUE
	name = "burning fire"
	icon_state = "dynamic_2"
	alpha = 220
	set_light(3, 1.8)

/obj/effect/colony_fire/proc/finish_fire(turf/open/ground, cooled = FALSE)
	if(cooled)
		ground.colony_fire_wet_until = world.time + 12 SECONDS
	if(has_burned)
		if(!ground.colony_floor_charred && ground.projectile_surface_material() == "wood")
			ground.colony_floor_charred = TRUE
			if(ground.scorchable)
				ground.scorch(20)
		if(!(locate(/obj/effect/decal/cleanable/ash) in ground))
			new /obj/effect/decal/cleanable/ash(ground)
		for(var/obj/fuel in ground)
			if(fuel.colony_combustible && !fuel.colony_charred)
				fuel.colony_charred = TRUE
				fuel.add_filter("colony_soot", 1, list("type" = "color", "color" = "#8b7967"))
	qdel(src)

#undef COLONY_FIRE_SMOLDERING
#undef COLONY_FIRE_BURNING
#undef COLONY_FIRE_EMBERS
#undef COLONY_FIRE_LIMIT
