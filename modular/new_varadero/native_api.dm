/client/proc/set_eye(new_eye)
	SEND_SIGNAL(src, COMSIG_CLIENT_EYE_CHANGED, new_eye)

	eye = new_eye


/client/proc/set_pixel_x(new_pixel_x)
	SEND_SIGNAL(src, COMSIG_CLIENT_PIXEL_X_CHANGED, new_pixel_x)

	pixel_x = new_pixel_x


/client/proc/set_pixel_y(new_pixel_y)
	SEND_SIGNAL(src, COMSIG_CLIENT_PIXEL_Y_CHANGED, new_pixel_y)

	pixel_y = new_pixel_y


/client/proc/get_pixel_x() as num
	return pixel_x


/client/proc/get_pixel_y() as num
	return pixel_y




/obj/item/weapon/gun/proc/fire_into_air(mob/user)
	if(!user || !isturf(user.loc))
		return

	var/turf/gun_turf = user.loc
	var/area/gun_area = gun_turf.loc

	if(user.a_intent != INTENT_GRAB)
		return TRUE

	if(!skillcheck(user, SKILL_LEADERSHIP, SKILL_LEAD_MASTER))
		return TRUE

	user.visible_message(SPAN_DANGER(uppertext("[user] AIMS THEIR [name] INTO THE AIR...")),
	SPAN_DANGER(uppertext("YOU AIM YOUR [name] INTO THE AIR...")))

	if(user.action_busy)
		return

	if(!do_after(user, 2 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE))
		return


	if(flags_gun_features & GUN_TRIGGER_SAFETY)
		user.visible_message(SPAN_HIGHDANGER(uppertext("...but [user] just leaves the [name] raised in the air...")),
	SPAN_HIGHDANGER(uppertext("...but you leave the [name] raised in the air as a warning, not like you can fire it when it's on safety anyway...")))
		return

	if(flags_gun_features & GUN_INTERNAL_MAG)
		if(!current_mag.chamber_closed)
			user.visible_message(SPAN_HIGHDANGER(uppertext("...but the [name] refuses to fire due to the cylinder being open, embarassing...")),
	SPAN_HIGHDANGER(uppertext("...but your [name] refuses to fire due to the cylinder being open, embarassing...")))
			return

	var/obj/projectile/projectile_to_fire = load_into_chamber(user)
	if(!projectile_to_fire)
		click_empty(user)
		user.visible_message(SPAN_HIGHDANGER(uppertext("...but the [name] dry fires with a resolute click! Embarassing...")),
			SPAN_HIGHDANGER(uppertext("...but your [name] dry fires with quite the authoratitively embarassing click...")))
		balloon_alert_to_viewers("<b>*click*</b>")
		return

	QDEL_NULL(projectile_to_fire)
	reload_into_chamber(user)

	if(gun_area.ceiling <= CEILING_GLASS)
		gun_turf.ceiling_debris()

	user.visible_message(SPAN_HIGHDANGER(uppertext("[user] FIRES THEIR [name] INTO THE AIR!")),
	SPAN_HIGHDANGER(uppertext("YOU FIRE YOUR [name] INTO THE AIR!")))

	playsound(user, fire_sound, 120, FALSE)

	var/datum/component/gun_hush/hush_comp = GetComponent(/datum/component/gun_hush)
	FOR_DVIEW(var/mob/mob, world.view, user, HIDE_INVISIBLE_OBSERVER)
		if(hush_comp?.hush_enabled && isliving(mob))
			var/mob/living/audience = mob
			if(!HAS_TRAIT(audience, TRAIT_LEADERSHIP) && !skillcheck(audience, SKILL_LEADERSHIP, SKILL_LEAD_TRAINED))
				if(user.faction == audience.faction && !(audience.mob_flags & MUTINY_MUTINEER))
					audience.set_hushed(10 DECISECONDS)
					to_chat(audience, SPAN_WARNING("You hush yourself as [user] fires their [name] authoritatively!"))
				else
					to_chat(audience, SPAN_WARNING("You hear [user] firing their [name] authoritatively... but you don't particularly care for it."))

		if(mob.client && ishuman(mob))
			shake_camera(mob, 3, 4)
	FOR_DVIEW_END

	last_fired = world.time
	SEND_SIGNAL(user, COMSIG_MOB_FIRED_GUN, src)

	update_icon()


/datum/language/artemis
	name = LANGUAGE_ARTEMIS
	desc = "The ARTEMIS Link is an AI subprocessor based on APOLLO Link. Its signal is stronger than APOLLO Link to accomidate the ground it must travel through for an underground AI core."
	color = "skrell"
	speech_verb = "states"
	ask_verb = "queries"
	exclaim_verb = "declares"
	key = "z"
	flags = RESTRICTED|HIVEMIND


/datum/language/artemis/broadcast(mob/living/speaker, message, speaker_mask)
	if(!speaker.hear_artemis())
		return

	if (!message)
		return


	var/scale = "message"
	if(isARES(speaker))
		scale = "large"

	var/message_start = "<i><span class='game say'>[name], <span class='name'>[speaker.name]</span>"
	var/message_body = "<span class='message'>broadcasts, \"[message]\"</span></span></i>"
	var/full_message = "<span class='[scale]'><span class='[color]'>[message_start] [message_body]</span></span>"


	GLOB.STUI.game.Add("\[[time_stamp()]]<font color='#FFFF00'>APOLLO: [key_name(speaker)] : [message]</font><br>")
	GLOB.STUI.processing |= STUI_LOG_GAME_CHAT
	log_say("[speaker.name != "Unknown" ? speaker.name : "([speaker.real_name])"] \[APOLLO\]: [message] (CKEY: [speaker.key]) (JOB: [speaker.job]) (AREA: [get_area_name(speaker)])")
	log_ares_apollo(speaker.real_name, message)
	for (var/mob/dead in GLOB.dead_mob_list)
		if(!istype(dead,/mob/new_player) && !istype(dead,/mob/living/brain))
			var/dead_message = "<span class='[scale]'><span class='[color]'>[message_start](<a href='byond://?src=\ref[dead];track=\ref[speaker]'>F</a>) [message_body]</span></span>"
			dead.show_message(dead_message, SHOW_MESSAGE_VISIBLE)

	for (var/mob/living/listener in GLOB.alive_mob_list)

		if (!listener.hear_artemis())
			continue

		listener.show_message(full_message, SHOW_MESSAGE_VISIBLE)

	var/list/listening = hearers(1, src)
	listening -= src

	for (var/mob/living/listener in listening)
		if(isSilicon(listener) || listener.hear_artemis())
			continue
		listener.show_message("<i><span class='game say'><span class='name'>synthesised voice</span> <span class='message'>beeps, \"beep beep beep\"</span></span></i>",2)


/mob/proc/hear_artemis()
	return FALSE


/mob/living/silicon/hear_artemis()
	return TRUE


/mob/living/carbon/human/hear_artemis()
	var/obj/item/device/radio/headset/dongle = get_type_in_ears(/obj/item/device/radio/headset)
	if (dongle && dongle.translate_artemis)
		return TRUE
	for(var/datum/language/artemis/link in languages)
		return TRUE
	return FALSE
