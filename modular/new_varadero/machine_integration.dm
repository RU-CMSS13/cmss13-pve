/obj/structure/machinery/recharger/Initialize(mapload, ...)
	. = ..()
	allowed_devices = allowed_devices.Copy()
	allowed_devices |= /obj/item/device/defibrillator/varadero_core

/obj/structure/machinery/recharger/proc/varadero_charge_reset_key()
	if(!istype(charging, /obj/item/device/defibrillator/varadero_core))
		return FALSE
	var/obj/item/device/defibrillator/varadero_core/device = charging
	if(!device.dcell)
		return TRUE
	if(!device.dcell.fully_charged())
		device.dcell.give(active_power_usage * CELLRATE)
		percent_charge_complete = device.dcell.percent()
		update_use_power(USE_POWER_ACTIVE)
	else
		percent_charge_complete = 100
		update_use_power(USE_POWER_IDLE)
	update_icon()
	return TRUE
