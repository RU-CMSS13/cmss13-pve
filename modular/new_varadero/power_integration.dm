GLOBAL_LIST_EMPTY_TYPED(spycam_starts, /obj/effect/landmark/spycam_start)
GLOBAL_LIST_EMPTY_TYPED(transmitters, /obj/structure/transmitter)

/obj/structure/machinery/power/power_generator
	var/area/current_area

/obj/structure/machinery/power/power_generator/Initialize(mapload, ...)
	current_area = get_area(src)
	return ..()

/obj/structure/machinery/power/power_generator/Moved(atom/old_loc, direction, forced)
	. = ..()
	disconnect_from_network()
	current_area = get_area(src)
	connect_to_network()

/obj/structure/machinery/power/apc
	var/list/connected_power_sources = list()

/obj/structure/machinery/power/apc/proc/varadero_generated_power()
	var/power = 0
	for(var/obj/structure/machinery/power/power_generator/generator as anything in connected_power_sources)
		if(QDELETED(generator) || generator.current_area != area)
			connected_power_sources -= generator
			continue
		if(generator.is_on)
			power += (generator.power_gen_percent / 100) * generator.power_gen
	return max(0, power)
