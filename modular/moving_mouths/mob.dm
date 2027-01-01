// PR13148 moving mouths: speech, emotes and per-viewer visibility.
/mob/living/carbon/human
	var/mouth_reset_timer

/mob/living/carbon/human/yautja
	m_style = "pred"

/mob/living/carbon/human/proc/get_mouth()
	for(var/obj/limb/mouth/found_mouth in src)
		return found_mouth

/mob/living/carbon/human/proc/update_mouth(speaking = FALSE)
	var/obj/limb/mouth/current_mouth = get_mouth()
	if(!current_mouth)
		return
	if(current_mouth.style != m_style)
		current_mouth.set_style(m_style)
	current_mouth.update_appearance(src, speaking)
	if(!(current_mouth in vis_contents))
		vis_contents += current_mouth

/mob/living/carbon/human/proc/move_mouth_message(message)
	if(!(species?.flags & HAS_MOUTH))
		return
	var/words_spoken = 1
	for(var/i in 1 to length(message))
		if(copytext(message, i, i + 1) == " ")
			words_spoken++
	move_mouth(words_spoken, langchat_styles == "" ? 1 : 2)

/mob/living/carbon/human/proc/move_mouth(times, yelling = FALSE, timing_override = null)
	if(!(species?.flags & HAS_MOUTH))
		return
	if(mouth_reset_timer)
		deltimer(mouth_reset_timer)
	update_mouth(yelling)
	var/duration = timing_override ? timing_override SECONDS : (0.4 * times SECONDS)
	if(duration > 0)
		mouth_reset_timer = addtimer(CALLBACK(src, PROC_REF(update_mouth)), duration, TIMER_STOPPABLE)

/mob/living/carbon/human/proc/apply_mouth_visibility_to_viewers()
	var/obj/limb/mouth/current_mouth = get_mouth()
	if(!current_mouth)
		return
	for(var/client/viewer as anything in GLOB.clients)
		if(!viewer.prefs?.show_mouths)
			current_mouth.hide_for(viewer)

/client/proc/execute_moving_mouth_setting(setting)
	for(var/mob/living/carbon/human/mouthy_human in GLOB.human_mob_list)
		var/obj/limb/mouth/current_mouth = mouthy_human.get_mouth()
		if(!current_mouth)
			continue
		if(setting)
			current_mouth.show_to(src)
		else
			current_mouth.hide_for(src)

/client/proc/toggle_moving_mouths()
	if(!prefs)
		return
	prefs.show_mouths = !prefs.show_mouths
	prefs.save_preferences()
	execute_moving_mouth_setting(prefs.show_mouths)
	to_chat(src, SPAN_BOLDNOTICE("You [prefs.show_mouths ? "WILL" : "WILL NOT"] see moving mouths from now on."))
