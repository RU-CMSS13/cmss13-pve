/datum/emote/living/carbon/human/closeeyes
	key = "closeeyes"
	key_third_person = "closeseyes"
	message = "closes their eyes."

/datum/emote/living/carbon/human/closeeyes/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.eyelid_timer)
		deltimer(H.eyelid_timer)
		H.eyelid_timer = null
	H.apply_eyelid_state(EYELID_CLOSED_VOLUNTARILY)
	H.overlay_fullscreen("blind", /atom/movable/screen/fullscreen/blind)
	// reminder timer can still use eyelid_timer; life ignores blinking while status is voluntary
	H.eyelid_timer = addtimer(CALLBACK(src, PROC_REF(closed_eyes_reminder), H, world.time), 30 SECONDS, TIMER_STOPPABLE)


/datum/emote/living/carbon/human/closeeyes/proc/closed_eyes_reminder(mob/living/carbon/human/human_user, start_time)
	if(human_user.eyelids_status == EYELID_CLOSED_VOLUNTARILY)
		var/elapsed_time = world.time - start_time
		to_chat(human_user, SPAN_INFO("Вы закрыли глаза [round(elapsed_time / 10)] сек. назад. Используйте *openeyes, чтобы открыть их."))
		human_user.eyelid_timer = addtimer(CALLBACK(src, PROC_REF(closed_eyes_reminder), human_user, start_time), (elapsed_time < 600 ? 30 : (elapsed_time < 3000 ? 60 : 120)) SECONDS, TIMER_STOPPABLE)

/datum/emote/living/carbon/human/openeyes
	key = "openeyes"
	key_third_person = "openseyes"
	message = "opens their eyes."

/datum/emote/living/carbon/human/openeyes/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.is_napping)
		H.wake_from_nap(rapid_blink = FALSE)
		return
	if(H.eyelid_timer)
		deltimer(H.eyelid_timer)
		H.eyelid_timer = null
	H.apply_eyelid_state(EYELID_OPEN)
	H.clear_fullscreen("blind")
	H.next_blink_at = world.time + 1 SECONDS

/datum/emote/living/carbon/human/nap	//like closeeyes but with more flavour
	key = "nap"
	key_third_person = "naps"
	message = "settles in for a nap."

/datum/emote/living/carbon/human/nap/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.stat != CONSCIOUS)
		return
	H.start_napping()

/datum/emote/living/carbon/human/sleep_emote	//same as nap
	key = "sleep"
	key_third_person = "sleeps"
	message = "drifts off to sleep."

/datum/emote/living/carbon/human/sleep_emote/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.stat != CONSCIOUS)
		return
	H.start_napping()

/datum/emote/living/carbon/human/wake	//openeyes does this too, but intuitively this should exist
	key = "wake"
	key_third_person = "wakes"
	message = "wakes up."

/datum/emote/living/carbon/human/wake/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.is_napping)
		H.wake_from_nap(rapid_blink = FALSE)


/datum/emote/living/carbon/human/blink/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/human_starer = user
	human_starer.move_eyelids(EYELID_CLOSED, 0.2)


/datum/emote/living/carbon/human/blink_rapid/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/human_starer = user
	human_starer.move_eyelids(EYELID_SWITCH, 0.1, 8)


/datum/emote/living/carbon/human/glare/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/human_starer = user
	human_starer.move_eyelids(EYELID_OPEN, 5)


/datum/emote/living/carbon/human/sneeze/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/human_sneezer = user
	human_sneezer.move_eyelids(EYELID_CLOSED, 0.5)



/datum/emote/living/carbon/human/snore/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.is_napping || H.eyelids_status == EYELID_CLOSED_VOLUNTARILY)
		return
	H.move_eyelids(EYELID_CLOSED, 5)


/datum/emote/living/carbon/human/stare/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/human_starer = user
	human_starer.move_eyelids(EYELID_OPEN, 5)
