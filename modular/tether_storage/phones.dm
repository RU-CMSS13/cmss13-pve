/proc/tether_phone_cord_description(cord_range)
	switch(cord_range)
		if(0 to PHONE_RANGE_SHORT)
			return SPAN_NOTICE("It has a short cord.")
		if(PHONE_RANGE_ROTARY_STANDARD to PHONE_RANGE_LONG - 1)
			return SPAN_NOTICE("It has a medium length cord.")
		if(PHONE_RANGE_LONG to PHONE_RANGE_HEAVY_DUTY - 1)
			return SPAN_NOTICE("It has a long cord.")
	return SPAN_NOTICE("It has a comically long cord, goddamn.")

/obj/structure/phone_base
	var/cord_range = PHONE_RANGE_SHORT

/obj/structure/phone_base/get_examine_text(mob/user)
	. = ..()
	. += tether_phone_cord_description(cord_range)

/obj/structure/phone_base/rotary
	cord_range = PHONE_RANGE_ROTARY_STANDARD

/obj/structure/phone_base/rotary/no_dnd
	cord_range = PHONE_RANGE_LONG

/obj/structure/phone_base/rotary/fax_responder
	cord_range = PHONE_RANGE_HEAVY_DUTY

/obj/structure/phone_base/touchtone
	cord_range = PHONE_RANGE_VERYSHORT

/obj/structure/phone_base/colony_net/rotary
	cord_range = PHONE_RANGE_ROTARY_STANDARD

/obj/structure/phone_base/upp_net/rotary
	cord_range = PHONE_RANGE_ROTARY_STANDARD

/obj/structure/phone_base/clf_net/rotary
	cord_range = PHONE_RANGE_ROTARY_STANDARD

/obj/structure/phone_base/wy_net/rotary
	cord_range = PHONE_RANGE_ROTARY_STANDARD

/proc/tether_phone_same_level(atom/a, atom/b)
	var/turf/a_turf = get_turf(a)
	var/turf/b_turf = get_turf(b)
	return a_turf && b_turf && a_turf.z == b_turf.z
