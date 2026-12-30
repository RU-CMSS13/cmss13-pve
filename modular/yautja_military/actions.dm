/datum/action/predator_action/helmet
	require_helmet = TRUE

/datum/action/predator_action/helmet/zoom
	name = "Toggle Helmet Zoom"
	action_icon_state = "zoom"
	listen_signal = COMSIG_KB_YAUTJA_MASK_TOGGLE_ZOOM

/datum/action/predator_action/helmet/zoom/action_activate()
	if(!..())
		return FALSE
	helmet.toggle_zoom_for(yautja)

/datum/action/predator_action/helmet/visor
	name = "Toggle Helmet Visor"
	action_icon_state = "visor"
	require_bracers = TRUE
	listen_signal = COMSIG_KB_YAUTJA_MASK_TOGGLESIGHT

/datum/action/predator_action/helmet/visor/action_activate()
	if(!..())
		return FALSE
	helmet.toggle_visor_for(yautja)

/datum/action/predator_action/helmet/visor/update_button_icon(enabled)
	. = ..()

	var/new_icon_state = action_icon_state
	if(enabled)
		new_icon_state += "_on"

	button.overlays.Cut()
	var/image/new_overlays
	new_overlays = image(icon_file, button, new_icon_state)

	button.overlays += new_overlays

//Advanced pack actions (back-mounted plasma cannons)
/datum/action/predator_action/pack
	require_pack = TRUE

/datum/action/predator_action/pack/cannons
	name = "Toggle Plasma Cannons"
	action_icon_state = "plasma_caster"
	require_bracers = TRUE
	listen_signal = COMSIG_KB_YAUTJA_CASTER

/datum/action/predator_action/pack/cannons/action_activate()
	if(!..())
		return FALSE
	pack.cannon_internal(yautja)
