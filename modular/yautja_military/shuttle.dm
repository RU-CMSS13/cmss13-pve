/obj/docking_port/mobile/emergency_response/ert5
	name = "Military Caste Shuttle"
	id = MOBILE_SHUTTLE_ID_ERT5
	preferred_direction = SOUTH
	port_direction = NORTH

/obj/docking_port/stationary/emergency_response/idle_port7
	name = "Response Station Landing Pad 7"
	dir = NORTH
	id = ADMIN_LANDING_PAD_5
	width  = 17
	height = 29
	roundstart_template = /datum/map_template/shuttle/mcaste_ert

/datum/map_template/shuttle/mcaste_ert
	name = "Military Caste Shuttle"
	shuttle_id = MOBILE_SHUTTLE_ID_ERT5

/obj/structure/machinery/computer/shuttle/ert/pred_mcaste
	name = "flight console"
	desc = "An advanced alien flight console."
	icon = 'icons/obj/structures/machinery/yautja_machines.dmi'
	icon_state = "console_shuttle"

// as preds don't have standard IDs (it's in their bracer) we check for a user's knowledge of pred tech instead
/obj/structure/machinery/computer/shuttle/ert/pred_mcaste/tgui_interact(mob/user, datum/tgui/ui)
	var/obj/docking_port/mobile/emergency_response/ert = SSshuttle.getShuttle(shuttleId)

	if(!ert)
		return

	if(ert.distress_beacon && ishuman(user))
		if(!HAS_TRAIT(user, TRAIT_YAUTJA_TECH))
			to_chat(user, SPAN_WARNING("The console's interface is awash with strange symbols. You have no idea how to operate this thing."))
			balloon_alert(user, "???")
			return

	ui = SStgui.try_update_ui(user, src, ui)
	if (!ui)
		ui = new(user, src, "NavigationShuttle", "[capitalize(ert.name)] Navigation Computer")
		ui.open()
