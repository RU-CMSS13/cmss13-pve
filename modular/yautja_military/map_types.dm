/obj/structure/shuttle/part/hunter
	name = "hull"
	icon = 'icons/turf/hunter_shuttle.dmi'
	icon_state = "hunter4"
	plane = FLOOR_PLANE

/obj/structure/machinery/optable/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/cryo_cell/yautja
	icon = 'icons/obj/structures/machinery/cryogenics2.dmi'
	icon_state = "pred_cell"

/obj/structure/machinery/cryopod/no_store/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'
	icon_state = "open"

/obj/structure/machinery/cryopod/no_store/yautja/update_icon()
	icon_state = occupant ? "closed" : "open"

/obj/structure/machinery/door_control/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/door/airlock/yautja/secure/turf_plane
	plane = FLOOR_PLANE

/obj/structure/machinery/door/poddoor/yautja/armory
	parent_type = /obj/structure/machinery/door/poddoor/shutters/almayer/yautja
	icon = 'icons/obj/structures/doors/hunter/hunter_shutter.dmi'
	icon_state = "hdoor1"
	base_icon_state = "hdoor"
	openspeed = 6

/obj/structure/machinery/autodoc_console/yautja
	name = "medical pod console"
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'
	upgrades = list(
		RESEARCH_UPGRADE_TIER_1,
		RESEARCH_UPGRADE_TIER_2,
		RESEARCH_UPGRADE_TIER_3,
		RESEARCH_UPGRADE_TIER_4,
	)

/obj/structure/machinery/medical_pod/autodoc/yautja
	name = "automated medical pod"
	desc = "An emergency surgical alien device designed to perform life-saving treatments and basic surgeries on patients automatically, without the need of a surgeon."
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/medical_pod/bodyscanner/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/body_scanconsole/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'
	icon_state = "sleeperconsole"

/obj/structure/machinery/sleep_console/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/medical_pod/sleeper/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'
	available_chemicals = list("thwei", "inaprovaline", "oxycodone", "anti_toxin", "dexalinp", "tricordrazine", "alkysine", "imidazoline")
	emergency_chems = list("thwei", "inaprovaline", "oxycodone", "anti_toxin", "dexalinp", "tricordrazine", "bicaridine", "kelotane", "meralyne", "dermaline", "alkysine", "imidazoline")
	reagent_removed_per_second = AMOUNT_PER_TIME(8, 1 SECONDS)

/obj/structure/curtain/leather/alt_2
	name = "leather curtain"
	icon_state = "leather_curtain_4"

/obj/structure/surface/hunter_shuttle_table
	name = "console base"
	desc = "A smooth metal alloy base table."
	icon = 'icons/obj/structures/tables.dmi'
	icon_state = "hs_table"
	density = TRUE
	layer = TABLE_LAYER
	anchored = TRUE
	throwpass = TRUE //You can throw objects over this, despite it's density.
	explo_proof = TRUE
	health = 100

/obj/structure/surface/hunter_shuttle_table/deconstruct(disassembled = TRUE)
	return FALSE

/turf/open/predship/mainfloor/direction_1/north
	dir = NORTH

/turf/open/predship/mainfloor/direction_1/west
	dir = WEST

/turf/open/predship/mainfloor/direction_3
	icon_state = "21,4"

/turf/open/predship/mainfloor/direction_3/north
	dir = NORTH

/turf/open/predship/mainfloor/direction_3/east
	dir = EAST

/turf/open/predship/mainfloor/direction_3/west
	dir = WEST

/turf/open/predship/tile/red2
	icon_state = "hunter_red_2"

/turf/open/predship/tile/red5
	icon_state = "hunter_red_5"

/turf/open/predship/hunter_catwalk
	icon_state = "hunter_catwalk"

/turf/open/predship/hunter_catwalk_alt
	icon_state = "hunter_catwalk_alt"

/turf/open/predship/tile/hunter_tile_2
	icon = 'icons/turf/floors/hunter_floors.dmi'
	icon_state = "hunter_tile_2"

/turf/open/predship/tile/hunter_tile_2/west
	dir = WEST

/turf/open/predship/tile/hunter_tile_3
	icon = 'icons/turf/floors/hunter_floors.dmi'
	icon_state = "hunter_tile_3"

/turf/open/predship/tile/hunter_tile_3/west
	dir = WEST

/turf/open/predship/tile/hunter_tile_5/south
	dir = SOUTH

/turf/open/predship/tile/hunter_tile_5/north
	dir = NORTH

/turf/open/predship/tile/hunter_tile_5/west
	dir = WEST

/turf/open/predship/tile/hunter_tile_5/east
	dir = EAST

/turf/open/predship/tile/hunter_tile_6/east
	dir = EAST

/turf/open/predship/hull/non_weedable_hull/southwest
	dir = SOUTHWEST

/turf/open/predship/hull/non_weedable_hull/north
	dir = NORTH

/turf/open/predship/hull/non_weedable_hull/east
	dir = EAST

/turf/open/predship/hull/non_weedable_hull/northeast
	dir = NORTHEAST

/turf/open/predship/hull/non_weedable_hull/southeast
	dir = SOUTHEAST

/turf/open/predship/hull/non_weedable_hull/northwest
	dir = NORTHWEST

/turf/closed/shuttle/hunter
	name = "hull"
	icon = 'icons/turf/hunter_shuttle.dmi'
	icon_state = "hunter4"

/turf/closed/shuttle/hunter/transparent
	opacity = FALSE

/turf/open/predship/shuttle_border_corner
	icon_state = "6,6"

/turf/open/predship/shuttle_border_corner/north
	dir = NORTH

/turf/open/predship/shuttle_border_corner/east
	dir = EAST

/turf/open/predship/shuttle_border_corner/west
	dir = WEST

/obj/structure/shuttle/part/hunter/engine_left_back
	icon_state = "leftengine_1"

/obj/structure/shuttle/part/hunter/engine_left_front
	icon_state = "leftengine_6"

/obj/structure/shuttle/part/hunter/engine_right_back
	icon_state = "rightengine_1"

/obj/structure/shuttle/part/hunter/engine_right_front
	icon_state = "rightengine_6"

/obj/structure/shuttle/part/hunter/left_front1
	icon_state = "hunter18"

/obj/structure/shuttle/part/hunter/left_front2
	icon_state = "hunter21"
	opacity = FALSE

/obj/structure/shuttle/part/hunter/left_front3
	icon_state = "hunter22"
	opacity = FALSE

/obj/structure/shuttle/part/hunter/left_front4
	icon_state = "hunter20"

/obj/structure/shuttle/part/hunter/right_front1
	icon_state = "hunter25"

/obj/structure/shuttle/part/hunter/right_front2
	icon_state = "hunter27"
	opacity = FALSE

/obj/structure/shuttle/part/hunter/right_front3
	icon_state = "hunter28"
	opacity = FALSE

/obj/structure/shuttle/part/hunter/right_front4
	icon_state = "hunter26"

/obj/item/storage/belt/utility/pred/full/fill_preset_inventory()
	new /obj/item/tool/screwdriver/yautja(src)
	new /obj/item/tool/wrench/yautja(src)
	new /obj/item/tool/weldingtool/yautja(src)
	new /obj/item/tool/crowbar/yautja(src)
	new /obj/item/tool/wirecutters/yautja(src)
	new /obj/item/stack/cable_coil(src)
	new /obj/item/device/multitool/yautja(src)

/obj/structure/machinery/power/smes/magical/yautja
	name = "Yautja Energy Core"
	desc = "A highly advanced power source of Yautja design, utilizing unknown technology to generate and distribute energy efficiently throughout the vessel."
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/chem_dispenser/soda/yautja
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'

/obj/item/reagent_container/glass/beaker/silver/military
	name = "large silver beaker"
	volume = 240
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5, 10, 15, 20, 30, 40, 60, 80, 120, 240)
