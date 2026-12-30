// Area data remains confined to the remap namespace.
/area/varadero_remap
	var/linked_lz = FALSE
	var/unoviable_timer = 25 MINUTES
	var/allow_construction = TRUE

/area/varadero_remap/Initialize(mapload, ...)
	is_landing_zone = !!linked_lz
	. = ..()
	if(unoviable_timer)
		SSticker.OnRoundstart(CALLBACK(src, PROC_REF(varadero_start_ovi_timer)))

/area/varadero_remap/proc/varadero_start_ovi_timer()
	addtimer(VARSET_CALLBACK(src, unoviable_timer, FALSE), unoviable_timer)

/area/proc/varadero_ovipositor_blocked()
	return FALSE

/area/varadero_remap/varadero_ovipositor_blocked()
	return !!unoviable_timer

/turf/open/proc/varadero_apply_area_construction()
	var/area/varadero_remap/zone = get_area(src)
	if(istype(zone) && !zone.allow_construction)
		allow_construction = FALSE

/area/shuttle/drop1/varadero_remap
	var/linked_lz = DROPSHIP_LZ1

/area/shuttle/drop2/varadero_remap
	var/linked_lz = DROPSHIP_LZ2
