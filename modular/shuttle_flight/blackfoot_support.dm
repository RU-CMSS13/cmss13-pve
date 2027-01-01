/obj/structure/bed/chair/comfy/vehicle/driver/proc/can_drive_vehicle(mob/driver)
	return skillcheck(driver, SKILL_VEHICLE, required_skill)

/obj/item/explosive/grenade/high_explosive/impact/proc/detonate_impact(direction)
	if(explosion_power)
		cell_explosion(get_turf(src), explosion_power, explosion_falloff, falloff_mode, direction, cause_data)
	if(shrapnel_count)
		create_shrapnel(loc, shrapnel_count, , ,shrapnel_type, cause_data)
	qdel(src)

/datum/ammo/grenade_container/doorgun
	flags_ammo_behavior = AMMO_EXPLOSIVE | AMMO_STRIKES_SURFACE

/datum/ammo/grenade_container/doorgun/on_hit_mob(mob/target, obj/projectile/projectile)
	detonate_shell(get_turf(target), projectile)

/datum/ammo/grenade_container/doorgun/on_hit_turf(turf/target, obj/projectile/projectile)
	detonate_shell(target, projectile)

/datum/ammo/grenade_container/doorgun/drop_nade(obj/projectile/projectile)
	detonate_shell(get_turf(projectile), projectile)

/datum/ammo/grenade_container/doorgun/proc/detonate_shell(turf/impact, obj/projectile/projectile)
	if(!impact)
		return
	var/obj/item/explosive/grenade/high_explosive/impact/grenade = new nade_type(impact)
	grenade.cause_data = projectile.weapon_cause_data
	grenade.detonate_impact(projectile.dir)

/obj/item/hardpoint/proc/resolve_blackfoot_surface(atom/target)
	var/turf/destination = get_turf(target)
	while(istype(destination, /turf/open_space))
		var/turf/below = SSmapping.get_turf_below(destination)
		if(!below || below.z >= destination.z)
			return
		destination = below
	return destination

/obj/item/hardpoint/secondary/doorgun/get_origin_turf()
	var/turf/origin = ..()
	if(istype(origin, /turf/open_space))
		return resolve_blackfoot_surface(origin)
	return origin

/obj/structure/bed/chair/comfy/vehicle/driver/blackfoot/can_drive_vehicle(mob/driver)
	return skillcheck(driver, SKILL_PILOT, required_skill)

/datum/tacmap/blackfoot/ui_status(mob/user)
	return user.interactee == owner ? UI_INTERACTIVE : UI_CLOSE

/obj/vehicle/multitile/blackfoot/proc/get_takeoff_destination()
	var/turf/destination = get_turf(src)
	for(var/level in 1 to length(SSmapping.z_list))
		if(!fits_in_turf(destination))
			return
		if(destination.z != z)
			for(var/turf/tile in CORNER_BLOCK_OFFSET(destination, 3, 3, -1, 0))
				if(!istype(tile, /turf/open_space) || !SSmapping.get_turf_below(tile))
					return
			return destination
		destination = SSmapping.get_turf_above(destination)

/turf/open_space/blackfoot
	var/target_x
	var/target_y
	var/target_z
	var/should_fall = FALSE

/turf/open_space/blackfoot/update_vis_contents()
	vis_contents.Cut()
	for(var/obj/vis_contents_holder/holder in src)
		qdel(holder)
	var/turf/below = locate(target_x, target_y, target_z)
	if(below)
		new /obj/vis_contents_holder(src, below, 0, FALSE)

/turf/open_space/blackfoot/Enter(atom/movable/mover, atom/forget)
	. = ..()
	if(!.)
		return
	var/turf/destination = locate(target_x, target_y, target_z)
	if(!destination || destination.density)
		return FALSE
	for(var/atom/movable/blocker in destination)
		if(blocker.density && !ismob(blocker))
			return FALSE

/turf/open_space/blackfoot/Entered(atom/movable/arriving, atom/old_loc)
	. = ..()
	if(arriving.loc != src || arriving.flags_atom & NO_ZFALL)
		return
	var/turf/destination = locate(target_x, target_y, target_z)
	var/height = should_fall
	for(var/level in 1 to length(SSmapping.z_list))
		if(!istype(destination, /turf/open_space))
			break
		destination = SSmapping.get_turf_below(destination)
		height++
	if(!destination || destination.density || istype(destination, /turf/open_space))
		return
	arriving.forceMove(destination)
	if(height && isliving(arriving))
		var/mob/living/falling = arriving
		falling.apply_damage(15 * height, BRUTE)
		falling.KnockDown(height)

/area/almayer/hallways/hangar/blackfoot_launch
	name = "\improper Blackfoot Launch Bay"
	ceiling = CEILING_NONE

/datum/map_template/interior/blackfoot
	name = "blackfoot base"
	interior_id = "blackfoot"

/datum/map_template/interior/blackfoot_doorgun
	name = "blackfoot doorgun"
	interior_id = "blackfoot_doorgun"

/datum/map_template/interior/blackfoot_transport
	name = "blackfoot transport"
	interior_id = "blackfoot_transport"

/area/interior/vehicle/blackfoot
	name = "blackfoot interior"
	ambience_exterior = 'sound/vehicles/vtol/interior.ogg'

/datum/supply_packs/blackfoot_ammo
	name = "Blackfoot Chimera RPG rocket packs (x4)" // SS220 EDIT: Blackfoot RPG payload.
	contains = list(
		/obj/item/ammo_magazine/hardpoint/chimera_launchers_ammo,
		/obj/item/ammo_magazine/hardpoint/chimera_launchers_ammo,
		/obj/item/ammo_magazine/hardpoint/chimera_launchers_ammo,
		/obj/item/ammo_magazine/hardpoint/chimera_launchers_ammo,
	)
	cost = 40
	containertype = /obj/structure/closet/crate/weapon
	containername = "blackfoot ammo crate"
	group = "Vehicle Ammo"

/datum/supply_packs/blackfoot_doorgun_ammo
	name = "Blackfoot M866 HEAP drums (x2)" // SS220 EDIT: Blackfoot HEAP payload.
	contains = list(
		/obj/item/ammo_magazine/hardpoint/doorgun_ammo,
		/obj/item/ammo_magazine/hardpoint/doorgun_ammo,
	)
	cost = 60
	containertype = /obj/structure/closet/crate/weapon
	containername = "blackfoot ammo crate"
	group = "Vehicle Ammo"

/datum/ammo/grenade_container/doorgun
	name = "M38 HEAP shell" // SS220 EDIT: Blackfoot HEAP payload.
	nade_type = /obj/item/explosive/grenade/high_explosive/impact/heap

/obj/structure/extinguisher_cabinet/blackfoot
	name = "integrated fire cabinet"
	desc = "A compact on-board fire suppression system specially designed for implementation aboard the aircraft. In grunt terms, it's a fancy-pants fire extinguisher cabinet. Good if the Chimera launchers misfire, or if some chucklehead forgets to put the pilot light out on their flamer."
	icon = 'icons/obj/vehicles/interiors/blackfoot.dmi'
	icon_state = "fire-cab"
