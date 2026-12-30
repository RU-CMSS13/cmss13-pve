GLOBAL_LIST_EMPTY(ref_mob_to_last_cause_data_time)

/datum/preferences
	var/CMTV_toggle_optout = FALSE

/datum/game_mode
	var/list/colony_joes = list()

/obj/item/device/radio/headset
	var/translate_artemis = FALSE

/// Dispatch using this fork's asynchronous HTTP implementation and consume its result.
/datum/http_request/proc/execute_fire_and_forget()
	set waitfor = FALSE
	begin_async()
	var/deadline = world.time + 60 SECONDS
	while(world.time < deadline)
		if(is_complete())
			into_response()
			return
		sleep(1 SECONDS)
