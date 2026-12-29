/// Hotdrinks vendor
/obj/structure/machinery/vending/coffee/tent
	unacidable = FALSE
	needs_power = FALSE
/obj/structure/machinery/vending/coffee/tent/Initialize()
	AddComponent(/datum/component/tent_supported_object)
	return ..()

/// Ingredients vendor
/obj/structure/machinery/vending/ingredients/tent
	unacidable = FALSE
	needs_power = FALSE
/obj/structure/machinery/vending/ingredients/tent/Initialize()
	AddComponent(/datum/component/tent_supported_object)
	return ..()

/// Food Processor
/obj/structure/machinery/processor/tent
	unacidable = FALSE
	density = TRUE
	layer = ABOVE_TABLE_LAYER
	needs_power = FALSE
/obj/structure/machinery/processor/tent/Initialize()
	AddComponent(/datum/component/tent_supported_object)
	return ..()

/datum/map_template/tent/mess
	name = "Mess Tent"
	map_id = "tent_mess"
/obj/item/folded_tent/mess
	name = "folded USCM Mess Tent"
	icon_state = "reqs"
	desc = "A portable kitchen. Unfold it with the entrance to the south."
	template_preset = "tent_mess"

/obj/structure/machinery/cooking/Initialize(mapload)
	. = ..()
	if(locate(/obj/structure/tent) in loc)
		AddComponent(/datum/component/tent_powered_machine)
		AddComponent(/datum/component/tent_supported_object)

/obj/item/tool/kitchen/utensil/spoon/plastic
	parent_type = /obj/item/tool/kitchen/utensil/pspoon
/obj/structure/transmitter/tent
	parent_type = /obj/structure/phone_base/tent
