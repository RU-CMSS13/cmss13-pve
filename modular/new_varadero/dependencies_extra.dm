/datum/cm_objective
	var/name = "An objective to complete"
	var/state = OBJECTIVE_INACTIVE // Whether the objective is inactive, active or complete.
	var/value = OBJECTIVE_NO_VALUE // The tech-point value of this objective.
	var/list/required_objectives //List of objectives that are required to complete this objectives.
	var/list/enables_objectives //List of objectives that require this objective to complete.
	var/objective_flags = NO_FLAGS // functionality related flags.
	var/number_of_clues_to_generate = 1 // miminum number of clues we generate for the objective(aka how many things will point to this objective).
	var/controller = TREE_NONE // Controlling tree - this is the tree-faction we consider in control of the objective for purpose of awarding points.


/datum/cm_objective/New()
	SSvaradero_objectives.add_objective(src)


/datum/cm_objective/Destroy()
	SSvaradero_objectives.stop_processing_objective(src)
	SSvaradero_objectives.remove_objective(src)
	for(var/datum/cm_objective/R as anything in required_objectives)
		LAZYREMOVE(R.enables_objectives, src)
	for(var/datum/cm_objective/E as anything in enables_objectives)
		LAZYREMOVE(E.required_objectives, src)
	required_objectives = null
	enables_objectives = null
	state = OBJECTIVE_DELETED
	return ..()

// initial setup after the map has loaded

/datum/cm_objective/proc/Initialize()

// called by game mode just before the round starts

/datum/cm_objective/proc/pre_round_start()

// called by game mode on a short delay after round starts

/datum/cm_objective/proc/post_round_start()

// Get the objective data to display on the TGUI interface.

/datum/cm_objective/proc/get_tgui_data()

/// Add points to the techtree of whoever owns the objective.

/datum/cm_objective/proc/award_points(override_points = -1)
	var/datum/techtree/controlling_tree = GET_TREE(controller)
	if (!controlling_tree)
		return

	if (override_points != -1)
		controlling_tree.add_points(override_points)
	else
		controlling_tree.add_points(value)


/datum/cm_objective/proc/get_clue()

//For returning labels of related items (folders, discs, etc.)

/datum/cm_objective/proc/get_related_label()

// Set this objective to complete.

/datum/cm_objective/proc/complete()

// Check if the objective's aim are met.

/datum/cm_objective/proc/check_completion()

// Make this objective call process() and check_completion() every SS tick.

/datum/cm_objective/proc/activate()
	SSvaradero_objectives.start_processing_objective(src)

// Stops the Objective from processing

/datum/cm_objective/proc/deactivate()
	SSvaradero_objectives.stop_processing_objective(src)

/datum/cm_objective/retrieve_data
	name = "Retrieve Important Data"
	objective_flags = OBJECTIVE_DEAD_END
	var/data_total = 100
	var/data_retrieved = 0
	var/data_transfer_rate = 10
	var/area/initial_area
	controller = TREE_MARINE
	var/decryption_password
	number_of_clues_to_generate = 2


/datum/cm_objective/retrieve_data/New()
	. = ..()
	decryption_password = "[pick(GLOB.alphabet_uppercase)][rand(100,999)][pick(GLOB.alphabet_uppercase)][rand(10,99)]"


/datum/cm_objective/retrieve_data/pre_round_start()
	SSvaradero_objectives.statistics["data_retrieval_total_instances"]++


/datum/cm_objective/retrieve_data/Destroy()
	initial_area = null
	return ..()


/datum/cm_objective/retrieve_data/process()
	data_retrieved += data_transfer_rate


/datum/cm_objective/retrieve_data/check_completion()
	if(data_retrieved == data_total)
		complete()


/datum/cm_objective/retrieve_data/complete()
	SSvaradero_objectives.statistics["data_retrieval_total_points_earned"] += value
	SSvaradero_objectives.statistics["data_retrieval_completed"]++

// --------------------------------------------
// *** Upload data from a terminal ***
// --------------------------------------------

/datum/cm_objective/retrieve_data/terminal
	var/obj/structure/machinery/computer/objective/terminal
	var/uploading = FALSE
	value = OBJECTIVE_EXTREME_VALUE


/datum/cm_objective/retrieve_data/terminal/New(obj/structure/machinery/computer/objective/D)
	. = ..()
	terminal = D
	initial_area = get_area(terminal)


/datum/cm_objective/retrieve_data/terminal/Destroy()
	terminal?.objective = null
	terminal = null
	return ..()


/datum/cm_objective/retrieve_data/terminal/get_related_label()
	return terminal.label


/datum/cm_objective/retrieve_data/terminal/process()
	if(!terminal.powered())
		terminal.visible_message(SPAN_WARNING("\The [terminal] powers down mid-operation as the area looses power."))
		playsound(terminal, 'modular/new_varadero/sound/machines/terminal_shutdown.ogg', 25, 1)
		SSvaradero_objectives.stop_processing_objective(src)
		uploading = FALSE
		return
	if(!SSvaradero_objectives.comms.state == OBJECTIVE_COMPLETE)
		terminal.visible_message(SPAN_WARNING("\The [terminal] stops mid-operation due to a network connection error."))
		playsound(terminal, 'modular/new_varadero/sound/machines/terminal_shutdown.ogg', 25, 1)
		SSvaradero_objectives.stop_processing_objective(src)
		uploading = FALSE
		return

	..()


/datum/cm_objective/retrieve_data/terminal/complete()
	state = OBJECTIVE_COMPLETE
	uploading = FALSE
	terminal.visible_message(SPAN_NOTICE("[terminal] pings softly as it finishes the upload."))
	playsound(terminal, 'modular/new_varadero/sound/machines/screen_output1.ogg', 25, 1)
	award_points()

	..()


/datum/cm_objective/retrieve_data/terminal/get_tgui_data()
	var/list/clue = list()

	clue["text"] = "Upload data from terminal"
	clue["itemID"] = terminal.label
	clue["key_text"] = ", password is "
	clue["key"] = decryption_password
	clue["location"] = initial_area.name

	return clue


/datum/cm_objective/retrieve_data/terminal/get_clue()
	return SPAN_DANGER("Upload data from data terminal <b>[terminal.label]</b> in <u>[get_area(terminal)]</u>, the password is <b>[decryption_password]</b>")

// --------------------------------------------
// *** Retrieve a disk and upload it ***
// --------------------------------------------

/datum/element/bullet_trait_knockback_disabled
	// General bullet trait vars
	element_flags = ELEMENT_DETACH|ELEMENT_BESPOKE
	id_arg_index = 2

/datum/element/corp_label
	var/manufacturer
	var/full_name


/datum/element/corp_label/Attach(datum/target)
	. = ..()
	if(!length(manufacturer))
		return ELEMENT_INCOMPATIBLE
	RegisterSignal(target, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))


/datum/element/corp_label/Detach(datum/target)
	UnregisterSignal(target, list(COMSIG_PARENT_EXAMINE))
	return ..()


/datum/element/corp_label/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/logo = "[icon2html('modular/new_varadero/icons/ui_icons/logos.dmi', user, manufacturer, extra_classes = "corplogo", non_standard_size = TRUE)]"
	examine_list += SPAN_INFO("On [source] you can see [full_name] logo, it reads: [logo]")

/datum/element/corp_label/hyperdyne
	manufacturer = "hyperdyne"
	full_name = "<span class='corp_label_red'>Hyperdyne Systems</span>"


/datum/element/corp_label/norcomm
	manufacturer = "norcomm"
	full_name = "<span class='corp_label_red'>Norcomm</span>"


/datum/element/corp_label/seegson
	manufacturer = "seegson"
	full_name = "<span class='corp_label_green'>Seegson Corporation</span>"


/datum/element/corp_label/spearhead
	manufacturer = "spearhead"
	full_name = "<span class='corp_label_white'>Spearhead Armory</span>"


/datum/element/corp_label/wy
	manufacturer = "weyland_yutani"
	full_name = "<span class='corp_label_gold'>Weyland-Yutani Corporation</span>"


/datum/job/civilian/working_joe/colony
	title = JOB_COLONY_JOE
	total_positions = 3
	spawn_positions = 0
	scaled = FALSE
	supervisors = "ARES and ARTEMIS"
	gear_preset = /datum/equipment_preset/synth/working_joe/colony


/datum/job/civilian/working_joe/colony/handle_job_options(option)
	if(option != HAZMAT_VARIANT)
		standard = TRUE
		gear_preset = /datum/equipment_preset/synth/working_joe/colony
	else
		standard = FALSE
		gear_preset = /datum/equipment_preset/synth/working_joe/engi/colony


/datum/job/civilian/working_joe/colony/generate_entry_message(mob/living/carbon/human/new_human)
	. = {"You are a <a href='[generate_wiki_link()]'>Colony Working Joe.</a> You are held to a higher standard and are required to obey not only the Server Rules but Roleplay Expectations and Synthetic Rules. Your primary task is to maintain the cleanliness of the colony, putting things in their proper place. Alternatively, your primary task may be to assist with manual labor in limited capacity, or clerical duties. Your capacities are limited, but you have all the equipment you need, and the central AI has a plan! Stay in character at all times. Use the ARTEMIS link to communicate with your uplink!"}


/datum/job/civilian/working_joe/colony/generate_entry_conditions(mob/living/joe, whitelist_status)
	. = ..()

	if(SSticker.mode)
		SSticker.mode.initialize_colony_joe(joe)


/datum/job/civilian/working_joe/colony/announce_entry_message(mob/living/carbon/human/new_human, datum/money_account/money, whitelist_status)
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(ares_artemis_talk), "[new_human.real_name] has been activated."), 1.5 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(send_entry_message), new_human, money, whitelist_status), 1.4 SECONDS)
	return


/datum/job/civilian/working_joe/colony/proc/send_entry_message(mob/living/carbon/human/new_human, datum/money_account/money, whitelist_status)
	if(new_human && new_human.loc && new_human.client)
		var/title_given
		title_given = lowertext(disp_title)

		var/entrydisplay = boxed_message("\
			[SPAN_ROLE_BODY("|______________________|")] \n\
			[SPAN_ROLE_HEADER("You are \a [title_given]")] \n\
			[SPAN_ROLE_BODY("[generate_entry_message(new_human)]<br>[money ? "Your account number is: <b>[money.account_number]</b>. Your account pin is: <b>[money.remote_access_pin]</b>." : "You do not have a bank account."]")] \n\
			[SPAN_ROLE_BODY("|______________________|")] \
		")
		to_chat_spaced(new_human, html = entrydisplay)


/datum/looping_sound/generator
	start_sound = 'modular/new_varadero/sound/machines/generator/generator_start.ogg'
	start_length = 0.4 SECONDS
	mid_sounds = 'modular/new_varadero/sound/machines/generator/generator_mid1.ogg'
	mid_length = 0.4 SECONDS
	end_sound = 'modular/new_varadero/sound/machines/generator/generator_end.ogg'
	volume = 40

/mob/hologram/falcon/badblood
	icon_state = "falcon_drone_badblood_active"


/mob/hologram/falcon/badblood/med_hud_set_status()
	if(!hud_list)
		return

	var/image/holder = hud_list[HUNTER_HUD]
	holder?.icon_state = "falcon_drone_badblood_active"


/mob/living/simple_animal/small/alien_slug
	name = "odd slug"
	desc = "A weird looking slug like creature with tiny limbs."
	icon = 'modular/new_varadero/icons/mob/animal.dmi'
	icon_state = "slug_movement"
	icon_living = "slug_movement"
	icon_dead = "slug_dead"
	speak = list("Blurb.","Blub.","BLURP!")
	speak_emote = list("blurps")
	emote_hear = list("blurps.")
	emote_see = list("wiggles.")
	attacktext = "bites"
	response_help  = "pets"
	response_disarm = "shoos"
	response_harm   = "stomps on"
	speak_chance = 1
	turns_per_move = 5
	see_in_dark = 6
	maxHealth = 5
	health = 5
	universal_speak = 0
	universal_understand = 1


/mob/living/simple_animal/small/alien_slug/Life(delta_time)
	. = ..()
	if(!ckey && stat == CONSCIOUS && prob(0.5))
		set_stat(UNCONSCIOUS)
		icon_state = "slug_resting"
		wander = 0
		speak_chance = 0
	else if(ckey || (stat == UNCONSCIOUS && prob(1)))
		set_stat(CONSCIOUS)
		icon_state = "slug_movement"
		wander = 1


/mob/living/simple_animal/small/alien_slug/Initialize()
	. = ..()
	add_verb(src, list(
		/mob/living/proc/ventcrawl,
		/mob/living/proc/hide,
	))


/mob/living/simple_animal/small/alien_slug/start_pulling(atom/movable/AM)//Prevents it from pulling things
	to_chat(src, SPAN_WARNING("You are too small to pull anything."))
	return

/mob/living/simple_animal/small/bat
	name = "bat"
	desc = "It's a spooky bat!"
	icon = 'modular/new_varadero/icons/mob/animal.dmi'
	icon_state = "bat"
	icon_living = "bat"
	icon_dead = "bat_dead"
	mob_size = MOB_SIZE_SMALL
	speak = list("screech")
	speak_emote = list("screeches")
	emote_hear = list("screeches")


/mob/living/simple_animal/small/bat/Life(delta_time)
	. = ..()
	if(!ckey && stat == CONSCIOUS && prob(5))
		if(locate(/turf/closed,get_step(src, NORTH)))
			set_stat(UNCONSCIOUS)
			icon_state = "bat_hanging"
			wander = 0
			speak_chance = 0
	else if(ckey || (stat == UNCONSCIOUS && prob(5)))
		set_stat(CONSCIOUS)
		icon_state = "bat"
		wander = 1

/mob/living/simple_animal/small/chick
	name = "\improper chick"
	desc = "Adorable! They make such a racket though."
	icon_state = "chick"
	icon_living = "chick"
	icon_dead = "chick_dead"
	icon_gib = "chick_gib"
	speak = list("Chirp.","Chirp?","Chirrup.","Cheep!","Peep!")
	speak_emote = list("cheeps")
	emote_hear = list("cheeps.")
	emote_see = list("pecks at the ground.","flaps its tiny wings.", "scratches around with its foot, looking for scraps.")
	speak_chance = 2
	turns_per_move = 2
	meat_type = /obj/item/reagent_container/food/snacks/meat
	meat_amount = 1
	response_help  = "pets the"
	response_disarm = "gently pushes aside the"
	response_harm   = "kicks the"
	attacktext = "kicks"
	health = 1
	var/amount_grown = 0
	mob_size = MOB_SIZE_SMALL


/mob/living/simple_animal/small/chick/New()
	..()
	pixel_x = rand(-6, 6)
	pixel_y = rand(0, 10)


/mob/living/simple_animal/small/chick/Life(delta_time)
	. = ..()
	if(!.)
		return
	if(stat == CONSCIOUS)
		amount_grown += rand(1,2)
		if(amount_grown >= 100)
			new /mob/living/simple_animal/small/chicken(loc)
			qdel(src)



/mob/living/simple_animal/small/lizard
	name = "Lizard"
	desc = "A cute tiny lizard."
	icon = 'modular/new_varadero/icons/mob/critter.dmi'
	icon_state = "lizard"
	icon_living = "lizard"
	icon_dead = "lizard-dead"
	mob_size = MOB_SIZE_SMALL
	speak_emote = list("hisses")
	health = 5
	maxHealth = 5
	attacktext = "bites"
	attacktext = "bites"
	melee_damage_lower = 1
	melee_damage_upper = 2
	response_help  = "pets"
	response_disarm = "shoos"
	response_harm   = "stomps on"
	black_market_value = 50
	dead_black_market_value = 0

/mob/living/simple_animal/small/parrot
	name = "\improper Parrot"
	desc = "The parrot squawks, \"It's a Parrot! BAWWK!\""
	icon = 'modular/new_varadero/icons/mob/animal.dmi'
	icon_state = "parrot_fly"
	icon_living = "parrot_fly"
	icon_dead = "parrot_dead"
	mob_size = MOB_SIZE_SMALL

	speak = list("Hi.","Hello!","Cracker?","Want a snack?", "Want fresh water?","Good bird.","Handsome boy.","Pretty bird.")
	speak_emote = list("squawks","says","yells", "calls")
	emote_hear = list("squawks.","bawks.","calls.","screams.")
	emote_see = list("flutters its wings.", "clacks its beak.", "preens its feathers.", "pins its eyes.")

	speak_chance = 1//1% (1 in 100) chance every tick; So about once per 150 seconds, assuming an average tick is 1.5s
	turns_per_move = 5
	meat_type = /obj/item/reagent_container/food/snacks/cracker

	response_help  = "pets the"
	response_disarm = "gently moves aside the"
	response_harm   = "swats the"
	stop_automated_movement = 1
	universal_speak = 1

	var/parrot_state = PARROT_WANDER //Hunt for a perch when created
	var/parrot_sleep_max = 25 //The time the parrot sits while perched before looking around. Mosly a way to avoid the parrot's AI in life() being run every single tick.
	var/parrot_sleep_dur = 25 //Same as above, this is the var that physically counts down
	var/parrot_dam_zone = list("chest", "head", "l_arm", "l_leg", "r_arm", "r_leg") //For humans, select a bodypart to attack

	var/parrot_speed = 5 //"Delay in GLOB.machines ticks between movement." according to byond. Yeah, that's BS but it does directly affect movement. Higher number = slower.
	var/parrot_been_shot = 0 //Parrots get a speed bonus after being shot. This will deincrement every Life() and at 0 the parrot will return to regular speed.

	var/list/speech_buffer = list()
	var/list/available_channels = list()

	//Headset for Poly to yell at engineers :)
	var/obj/item/device/radio/headset/ears = null

	//The thing the parrot is currently interested in. This gets used for items the parrot wants to pick up, mobs it wants to steal from,
	//mobs it wants to attack or mobs that have attacked it
	var/atom/movable/parrot_interest = null

	//Parrots will generally sit on their pertch unless something catches their eye.
	//These vars store their preffered perch and if they don't have one, what they can use as a perch
	var/obj/parrot_perch = null
	var/obj/desired_perches = list(/obj/structure/computerframe, /obj/structure/displaycase, \
									/obj/structure/filingcabinet, /obj/structure/machinery/teleport, \
									/obj/structure/machinery/computer, /obj/structure/machinery/suit_storage_unit, \
									/obj/structure/machinery/telecomms, \
									/obj/structure/machinery/smartfridge, \
									/obj/structure/machinery/recharge_station)

	//Parrots are kleptomaniacs. This variable ... stores the item a parrot is holding.
	var/obj/item/held_item = null


/mob/living/simple_animal/small/parrot/Initialize()
	. = ..()
	if(!ears)
		var/headset = pick( /obj/item/device/radio/headset)
		ears = new headset(src)

	parrot_sleep_dur = parrot_sleep_max //In case someone decides to change the max without changing the duration var

	add_verb(src, list(
		/mob/living/simple_animal/small/parrot/proc/steal_from_ground,
		/mob/living/simple_animal/small/parrot/proc/steal_from_mob,
		/mob/living/simple_animal/small/parrot/verb/drop_held_item_player,
		/mob/living/simple_animal/small/parrot/proc/perch_player,
	))


/mob/living/simple_animal/small/parrot/death()
	if(held_item)
		held_item.forceMove(src.loc)
		held_item = null
	walk(src,0)
	. = ..()


/mob/living/simple_animal/small/parrot/Topic(href, href_list)

	//Can the usr physically do this?
	if(usr.is_mob_incapacitated() || !in_range(loc, usr))
		return

	//Is the usr's mob type able to do this?
	if(ishuman(usr))

		//Removing from inventory
		if(href_list["remove_inv"])
			var/remove_from = href_list["remove_inv"]
			switch(remove_from)
				if("ears")
					if(ears)
						if(length(available_channels))
							src.say("[pick(available_channels)] RAWWWWWK LEAVE THE HEADSET RAWKKKKK!")
						else
							src.say("RAWWWWWK LEAVE THE HEADSET RAWKKKKK!")
						ears.forceMove(src.loc)
						ears = null
						for(var/possible_phrase in speak)
							if(copytext(possible_phrase,1,3) in GLOB.department_radio_keys)
								possible_phrase = copytext(possible_phrase,3,length(possible_phrase))
					else
						to_chat(usr, SPAN_DANGER("There is nothing to remove from its [remove_from]."))
						return

		//Adding things to inventory
		else if(href_list["add_inv"])
			var/add_to = href_list["add_inv"]
			if(!usr.get_active_hand())
				to_chat(usr, SPAN_DANGER("You have nothing in your hand to put on its [add_to]."))
				return
			switch(add_to)
				if("ears")
					if(ears)
						to_chat(usr, SPAN_DANGER("It's already wearing something."))
						return
					else
						var/obj/item/item_to_add = usr.get_active_hand()
						if(!item_to_add)
							return

						if( !istype(item_to_add,  /obj/item/device/radio/headset) )
							to_chat(usr, SPAN_DANGER("This object won't fit."))
							return

						var/obj/item/device/radio/headset/headset_to_add = item_to_add

						usr.drop_inv_item_to_loc(headset_to_add, src)
						ears = headset_to_add
						to_chat(usr, "You fit the headset onto [src].")

						available_channels.Cut()
						for(var/ch in headset_to_add.channels)
							switch(ch)
								if("Engineering")
									available_channels.Add(":e")
								if("Command")
									available_channels.Add(":c")
								if("Security")
									available_channels.Add(":s")
								if("Science")
									available_channels.Add(":n")
								if("Medical")
									available_channels.Add(":m")
								if("Mining")
									available_channels.Add(":d")
								if("Cargo")
									available_channels.Add(":q")

						if(headset_to_add.translate_apollo)
							available_channels.Add(":b")
		else
			..()





//Humans, monkeys, aliens

/mob/living/simple_animal/small/parrot/attack_hand(mob/living/carbon/M as mob)
	..()
	if(client)
		return
	if(!stat && M.a_intent == INTENT_HARM)

		icon_state = "parrot_fly" //It is going to be flying regardless of whether it flees or attacks

		if(parrot_state == PARROT_PERCH)
			parrot_sleep_dur = parrot_sleep_max //Reset it's sleep timer if it was perched

		parrot_interest = M
		parrot_state = PARROT_SWOOP //The parrot just got hit, it WILL move, now to pick a direction..

		if(M.health < 50) //Weakened mob? Fight back!
			parrot_state |= PARROT_ATTACK
		else
			parrot_state |= PARROT_FLEE //Otherwise, fly like a bat out of hell!
			drop_parrot_held_item(0)
	return

//Simple animals

/mob/living/simple_animal/small/parrot/attack_animal(mob/living/M as mob)
	if(client)
		return


	if(parrot_state == PARROT_PERCH)
		parrot_sleep_dur = parrot_sleep_max //Reset it's sleep timer if it was perched

	if(M.melee_damage_upper > 0)
		parrot_interest = M
		parrot_state = PARROT_SWOOP|PARROT_ATTACK //Attack other animals regardless
		icon_state = "parrot_fly"

//Mobs with objects

/mob/living/simple_animal/small/parrot/attackby(obj/item/O as obj, mob/user as mob)
	..()
	if(!stat && !client && !istype(O, /obj/item/stack/medical))
		if(O.force)
			if(parrot_state == PARROT_PERCH)
				parrot_sleep_dur = parrot_sleep_max //Reset it's sleep timer if it was perched

			parrot_interest = user
			parrot_state = PARROT_SWOOP|PARROT_FLEE
			icon_state = "parrot_fly"
			drop_parrot_held_item(0)
	return

//Bullets

/mob/living/simple_animal/small/parrot/bullet_act(obj/projectile/Proj)
	..()
	if(!stat && !client)
		if(parrot_state == PARROT_PERCH)
			parrot_sleep_dur = parrot_sleep_max //Reset it's sleep timer if it was perched

		parrot_interest = null
		parrot_state = PARROT_WANDER //OWFUCK, Been shot! RUN LIKE HELL!
		parrot_been_shot += 5
		icon_state = "parrot_fly"
		drop_parrot_held_item(0)
	return 1






/mob/living/simple_animal/small/parrot/Life(delta_time)
	..()

	//Sprite and AI update for when a parrot gets pulled
	if(pulledby && stat == CONSCIOUS)
		icon_state = "parrot_fly"
		if(!client)
			parrot_state = PARROT_WANDER
		return

	if(client || stat)
		return //Lets not force players or dead/incap parrots to move

	if(!isturf(loc) || !(mobility_flags & MOBILITY_MOVE) || buckled)
		return //If it can't move, don't let it move. (The buckled check probably isn't necessary thanks to canmove)


//-----SPEECH




	if(length(speech_buffer) && prob(10))
		if(length(speak))
			speak.Remove(pick(speak))

		speak.Add(pick(speech_buffer))
		speech_buffer.Cut()


//-----SLEEPING
	if(parrot_state == PARROT_PERCH)
		if(parrot_perch && parrot_perch.loc != src.loc) //Make sure someone hasnt moved our perch on us
			if(parrot_perch in view(src))
				parrot_state = PARROT_SWOOP|PARROT_RETURN
				icon_state = "parrot_fly"
				return
			else
				parrot_state = PARROT_WANDER
				icon_state = "parrot_fly"
				return

		if(--parrot_sleep_dur) //Zzz
			return

		else
			//This way we only call the stuff below once every [sleep_max] ticks.
			parrot_sleep_dur = parrot_sleep_max

			//Cycle through message modes for the headset
			if(length(speak))
				var/list/newspeak = list()

				if(length(available_channels) && src.ears)
					for(var/possible_phrase in speak)

						//50/50 chance to not use the radio at all
						var/useradio = 0
						if(prob(50))
							useradio = 1

						if(copytext(possible_phrase,1,3) in GLOB.department_radio_keys)
							possible_phrase = "[useradio?pick(available_channels):""] [copytext(possible_phrase,3,length(possible_phrase)+1)]" //crop out the channel prefix
						else
							possible_phrase = "[useradio?pick(available_channels):""] [possible_phrase]"

						newspeak.Add(possible_phrase)

				else //If we have no headset or channels to use, don't try to use any!
					for(var/possible_phrase in speak)
						if(copytext(possible_phrase,1,3) in GLOB.department_radio_keys)
							possible_phrase = "[copytext(possible_phrase,3,length(possible_phrase)+1)]" //crop out the channel prefix
						newspeak.Add(possible_phrase)
				speak = newspeak

			//Search for item to steal
			parrot_interest = search_for_item()
			if(parrot_interest)
				INVOKE_ASYNC(src, PROC_REF(emote), "looks in [parrot_interest]'s direction, pins its eyes, and takes flight.")
				parrot_state = PARROT_SWOOP|PARROT_STEAL
				icon_state = "parrot_fly"
			return

//-----WANDERING - This is basically a 'I don't know what to do yet' state
	else if(parrot_state == PARROT_WANDER)
		//Stop movement, we'll set it later
		walk(src, 0)
		parrot_interest = null

		//Wander around aimlessly. This will help keep the loops from searches down
		//and possibly move the mob into a new are in view of something they can use
		if(prob(90))
			step(src, pick(GLOB.cardinals))
			return

		if(!held_item && !parrot_perch) //If we've got nothing to do... look for something to do.
			var/atom/movable/AM = search_for_perch_and_item() //This handles checking through lists so we know it's either a perch or stealable item
			if(AM)
				if(istype(AM, /obj/item) || isliving(AM)) //If stealable item
					parrot_interest = AM
					INVOKE_ASYNC(src, PROC_REF(emote), "turns and flies towards [parrot_interest].")
					parrot_state = PARROT_SWOOP|PARROT_STEAL
					return
				else //Else it's a perch
					parrot_perch = AM
					parrot_state = PARROT_SWOOP|PARROT_RETURN
					return
			return

		if(parrot_interest && (parrot_interest in view(src)))
			parrot_state = PARROT_SWOOP|PARROT_STEAL
			return

		if(parrot_perch && (parrot_perch in view(src)))
			parrot_state = PARROT_SWOOP|PARROT_RETURN
			return

		else //Have an item but no perch? Find one!
			parrot_perch = search_for_perch()
			if(parrot_perch)
				parrot_state = PARROT_SWOOP|PARROT_RETURN
				return
//-----STEALING
	else if(parrot_state == (PARROT_SWOOP|PARROT_STEAL))
		walk(src,0)
		if(!parrot_interest || held_item)
			parrot_state = PARROT_SWOOP|PARROT_RETURN
			return

		if(!(parrot_interest in view(src)))
			parrot_state = PARROT_SWOOP|PARROT_RETURN
			return

		if(in_range(src, parrot_interest))

			if(isliving(parrot_interest))
				steal_from_mob()

			else //This should ensure that we only grab the item we want, and make sure it's not already collected on our perch
				if(!parrot_perch || parrot_interest.loc != parrot_perch.loc)
					held_item = parrot_interest
					parrot_interest.forceMove(src)
					visible_message("[src] grabs [held_item]!", SPAN_NOTICE("You grab [held_item]!"), "You hear the sounds of wings flapping furiously.")

			parrot_interest = null
			parrot_state = PARROT_SWOOP|PARROT_RETURN
			return

		walk_to(src, parrot_interest, 1, parrot_speed)
		return

//-----RETURNING TO PERCH
	else if(parrot_state == (PARROT_SWOOP|PARROT_RETURN))
		walk(src, 0)
		if(!parrot_perch || !isturf(parrot_perch.loc)) //Make sure the perch exists and somehow isn't inside of something else.
			parrot_perch = null
			parrot_state = PARROT_WANDER
			return

		if(in_range(src, parrot_perch))
			src.forceMove(parrot_perch.loc)
			INVOKE_ASYNC(src, PROC_REF(drop_parrot_held_item))
			parrot_state = PARROT_PERCH
			icon_state = "parrot_sit"
			return

		walk_to(src, parrot_perch, 1, parrot_speed)
		return

//-----FLEEING
	else if(parrot_state == (PARROT_SWOOP|PARROT_FLEE))
		walk(src,0)
		if(!parrot_interest || !isliving(parrot_interest)) //Sanity
			parrot_state = PARROT_WANDER

		walk_away(src, parrot_interest, 1, parrot_speed-parrot_been_shot)
		parrot_been_shot--
		return

//-----ATTACKING
	else if(parrot_state == (PARROT_SWOOP|PARROT_ATTACK))

		//If we're attacking a nothing, an object, a turf or a ghost for some stupid reason, switch to wander
		if(!parrot_interest || !isliving(parrot_interest))
			parrot_interest = null
			parrot_state = PARROT_WANDER
			return

		var/mob/living/L = parrot_interest

		//If the mob is close enough to interact with
		if(in_range(src, parrot_interest))

			//If the mob we've been chasing/attacking dies or falls into crit, check for loot!
			if(L.stat)
				parrot_interest = null
				if(!held_item)
					held_item = steal_from_ground()
					if(!held_item)
						held_item = steal_from_mob() //Apparently it's possible for dead mobs to hang onto items in certain circumstances.
				if(parrot_perch in view(src)) //If we have a home nearby, go to it, otherwise find a new home
					parrot_state = PARROT_SWOOP|PARROT_RETURN
				else
					parrot_state = PARROT_WANDER
				return

			//Time for the hurt to begin!
			var/damage = rand(5,10)

			if(ishuman(parrot_interest))
				var/mob/living/carbon/human/H = parrot_interest
				var/obj/limb/affecting = H.get_limb(rand_zone(pick(parrot_dam_zone)))

				H.apply_damage(damage, BRUTE, affecting, sharp=TRUE, enviro=TRUE)
				INVOKE_ASYNC(src, PROC_REF(emote), pick("pecks [H]'s [affecting].", "cuts [H]'s [affecting] with its talons."))

			else
				L.apply_damage(damage, BRUTE, enviro=TRUE)
				INVOKE_ASYNC(src, PROC_REF(emote), pick("pecks at [L].", "claws [L]."))
			return

		//Otherwise, fly towards the mob!
		else
			walk_to(src, parrot_interest, 1, parrot_speed)
		return
//-----STATE MISHAP
	else //This should not happen. If it does lets reset everything and try again
		walk(src,0)
		parrot_interest = null
		parrot_perch = null
		INVOKE_ASYNC(src, PROC_REF(drop_parrot_held_item))
		parrot_state = PARROT_WANDER
		return






/mob/living/simple_animal/small/parrot/movement_delay()

	if(client && stat == CONSCIOUS && parrot_state != "parrot_fly")
		icon_state = "parrot_fly"

	. = ..()

	move_delay = .


/mob/living/simple_animal/small/parrot/proc/search_for_item()
	for(var/atom/movable/AM in view(src))
		//Skip items we already stole or are wearing or are too big
		if(parrot_perch && AM.loc == parrot_perch.loc || AM.loc == src)
			continue

		if(istype(AM, /obj/item))
			var/obj/item/I = AM
			if(I.w_class < SIZE_SMALL)
				return I

		if(iscarbon(AM))
			var/mob/living/carbon/C = AM
			if((C.l_hand && C.l_hand.w_class <= SIZE_SMALL) || (C.r_hand && C.r_hand.w_class <= SIZE_SMALL))
				return C
	return null


/mob/living/simple_animal/small/parrot/proc/search_for_perch()
	for(var/obj/O in view(src))
		for(var/path in desired_perches)
			if(istype(O, path))
				return O
	return null

//This proc was made to save on doing two 'in view' loops seperatly

/mob/living/simple_animal/small/parrot/proc/search_for_perch_and_item()
	for(var/atom/movable/AM in view(src))
		for(var/perch_path in desired_perches)
			if(istype(AM, perch_path))
				return AM

		//Skip items we already stole or are wearing or are too big
		if(parrot_perch && AM.loc == parrot_perch.loc || AM.loc == src)
			continue

		if(istype(AM, /obj/item))
			var/obj/item/I = AM
			if(I.w_class <= SIZE_SMALL)
				return I

		if(iscarbon(AM))
			var/mob/living/carbon/C = AM
			if(C.l_hand && C.l_hand.w_class <= SIZE_SMALL || C.r_hand && C.r_hand.w_class <= SIZE_SMALL)
				return C
	return null






/mob/living/simple_animal/small/parrot/proc/steal_from_ground()
	set name = "Steal from ground"
	set category = "Parrot"
	set desc = "Grabs a nearby item."

	if(stat)
		return -1

	if(held_item)
		to_chat(src, SPAN_DANGER("You are already holding [held_item]"))
		return 1

	for(var/obj/item/I in view(1,src))
		//Make sure we're not already holding it and it's small enough
		if(I.loc != src && I.w_class <= SIZE_SMALL)

			//If we have a perch and the item is sitting on it, continue
			if(!client && parrot_perch && I.loc == parrot_perch.loc)
				continue

			held_item = I
			I.forceMove(src)
			visible_message("[src] grabs [held_item]!", SPAN_NOTICE("You grab [held_item]!"), "You hear the sounds of wings flapping furiously.")
			return held_item

	to_chat(src, SPAN_DANGER("There is nothing of interest to take."))
	return 0


/mob/living/simple_animal/small/parrot/proc/steal_from_mob()
	set name = "Steal from mob"
	set category = "Parrot"
	set desc = "Steals an item right out of a person's hand!"

	if(stat)
		return -1

	if(held_item)
		to_chat(src, SPAN_DANGER("You are already holding [held_item]."))
		return 1

	var/obj/item/stolen_item = null

	for(var/mob/living/carbon/C in view(1,src))
		if(C.l_hand && C.l_hand.w_class <= SIZE_SMALL)
			stolen_item = C.l_hand

		if(C.r_hand && C.r_hand.w_class <= SIZE_SMALL)
			stolen_item = C.r_hand

		if(stolen_item)
			if(C.drop_inv_item_to_loc(stolen_item, src))
				held_item = stolen_item
				visible_message("[src] grabs [held_item] out of [C]'s hand!", SPAN_NOTICE("You snag [held_item] out of [C]'s hand!"), "You hear the sounds of wings flapping furiously.")
				return held_item

	to_chat(src, SPAN_DANGER("There is nothing of interest to take."))
	return 0


/mob/living/simple_animal/small/parrot/proc/drop_parrot_held_item(drop_gently = 1)
	set name = "Drop held item"
	set category = "Parrot"
	set desc = "Drop the item you're holding."

	if(stat)
		return -1

	if(!held_item)
		to_chat(usr, SPAN_DANGER("You have nothing to drop!"))
		return 0

	if(!drop_gently)
		if(istype(held_item, /obj/item/explosive/grenade))
			var/obj/item/explosive/grenade/G = held_item
			G.forceMove(src.loc)
			G.prime()
			to_chat(src, "You let go of [held_item]!")
			held_item = null
			return 1

	to_chat(src, "You drop [held_item].")

	held_item.forceMove(src.loc)
	held_item = null
	return 1


/mob/living/simple_animal/small/parrot/proc/perch_player()
	set name = "Sit"
	set category = "Parrot"
	set desc = "Sit on a nice comfy perch."

	if(stat || !client)
		return

	if(icon_state == "parrot_fly")
		for(var/atom/movable/AM in view(src,1))
			for(var/perch_path in desired_perches)
				if(istype(AM, perch_path))
					src.forceMove(AM.loc)
					icon_state = "parrot_sit"
					return
	to_chat(src, SPAN_DANGER("There is no perch nearby to sit on."))
	return





/mob/living/simple_animal/small/parrot/say(message)

	if(stat)
		return

	var/verb = "says"
	if(length(speak_emote))
		verb = pick(speak_emote)


	var/message_mode=""
	if(copytext(message,1,2) == ";")
		message_mode = "headset"
		message = copytext(message,2)

	if(length(message) >= 2)
		var/channel_prefix = lowertext(copytext(message, 1, 3))
		message_mode = GLOB.department_radio_keys[channel_prefix]

	if(copytext(message,1,2) == ":")
		var/positioncut = 3
		message = trim(copytext(message,positioncut))

	message = capitalize(trim_left(message))

	if(message_mode)
		if(message_mode in GLOB.radiochannels)
			if(ears && istype(ears,/obj/item/device/radio))
				ears.talk_into(src,message, message_mode, verb, null)


	..(message)



/mob/living/simple_animal/small/parrot/hear_say(message, verb = "says", datum/language/language = null, alt_name = "", italics = 0, mob/speaker = null)
	if(prob(50))
		parrot_hear(message)
	..(message,verb,language,alt_name,italics,speaker)




/mob/living/simple_animal/small/parrot/hear_radio(message, verb="says", datum/language/language=null, part_a, part_b, mob/speaker = null, hard_to_hear = 0, command, vname, no_paygrade)
	if(prob(50))
		parrot_hear("[pick(available_channels)] [message]")
	..(message,verb,language,part_a,part_b,speaker,hard_to_hear)



/mob/living/simple_animal/small/parrot/proc/parrot_hear(message="")
	if(!message || stat)
		return
	speech_buffer.Add(message)

/obj/item/ammo_magazine/internal/revolver/cmb
	default_ammo = /datum/ammo/bullet/revolver/small/cmb
	caliber = ".357"
	gun_type = /obj/item/weapon/gun/revolver/cmb


/obj/item/ammo_magazine/internal/revolver/cmb/hollowpoint
	default_ammo = /datum/ammo/bullet/revolver/small/hollowpoint
	caliber = ".357"
	gun_type = /obj/item/weapon/gun/revolver/cmb

//-------------------------------------------------------
//BIG GAME HUNTER'S REVOLVER

/obj/item/ammo_magazine/sentry/premade/lowammo/dumb
	default_ammo = /datum/ammo/bullet/turret/dumb


/obj/item/clothing/glasses/sunglasses/big/fake
	name = "\improper BiMax personal shades"
	desc = "These are a bargain-bin pair of BiMex-style sunglasses—emphasis on the style."
	desc_lore = "Marketed as 'BiMax,' with an 'A' to sidestep copyright, these knockoffs are popular with penny-pinching spacers and wannabe badasses. While the real deal boasts patented mirror refraction for atomic flash, solar radiation, and targeting laser protection, these cut-rate imitations barely keep UV rays at bay. As for that famous story of a laser pistol reflecting off the originals? Good luck finding anyone who believes these could pull it off. But hey, they’re cheap, and their 'Save the Budget and Look Cool Doing It' slogan really sells it."
	icon_state = "bigsunglasses"
	item_state = "bigsunglasses"
	eye_protection = FALSE
	clothing_traits = FALSE


/obj/item/clothing/glasses/sunglasses/big/new_bimex
	name = "\improper BiMex Polarized Shades"
	desc = "Sleek, angular shades designed for the modern operator."
	desc_lore = "BiMex's latest 'TactOptix' line comes with advanced polarization and lightweight ballistic lenses capable of shrugging off small shrapnel impacts. A favorite among frontline operators and deep-space scouts, these shades are marketed as 'combat-tested and action-approved.' Rumors abound of lucky users surviving close-range laser shots thanks to the multi-reflective lens coating, though BiMex's official stance is to 'Stop standing in front of lasers.'"
	icon_state = "bimex_polarized_yellow"
	item_state = "bimex_polarized_yellow"
	eye_protection = EYE_PROTECTION_FLASH
	clothing_traits = list(TRAIT_BIMEX)
	flags_equip_slot = SLOT_EYES|SLOT_FACE
	flags_obj = OBJ_IS_HELMET_GARB


/obj/item/clothing/glasses/sunglasses/big/new_bimex/black
	name = "\improper BiMex Tactical Shades"
	icon_state = "bimex_black"
	item_state = "bimex_black"


/obj/item/clothing/shoes/marine/urban/knife
	spawn_item_type = /obj/item/attachable/bayonet


/obj/item/clothing/under/marine/veteran/UPP/SOF_uniform
	name = "\improper CCC5-L compression undersuit"
	desc = "A temperature-regulating pressure suit forming the base layer of the CCC5-L system. It provides compression support, limited vacuum resistance, moisture-wicking properties, and NBC protection to sustain operators in hazardous conditions."
	icon_state = "sof_uniform"
	worn_state = "sof_uniform"


/obj/item/clothing/under/marine/veteran/UPP/engi
	name = "\improper UPP engineer fatigues"
	desc = "A set of Engineer UPP fatigues, mass-produced for the armed-forces of the Union of Progressive Peoples. A rare sight, especially in ICC zones. This particular set sports the dark drab pattern of the UPP 17th battalion, 'Smoldering Sons', operating in the sparse UPP frontier in the Anglo-Japanese arm."
	icon_state = "upp_uniform_engi"
	worn_state = "upp_uniform_engi"
	flags_jumpsuit = UNIFORM_SLEEVE_ROLLABLE


/obj/item/clothing/under/marine/veteran/UPP/medic
	name = "\improper UPP medic fatigues"
	desc = "A set of medic UPP fatigues, mass-produced for the armed-forces of the Union of Progressive Peoples. A rare sight, especially in ICC zones. This particular set sports the dark drab pattern of the UPP 17th battalion, 'Smoldering Sons', operating in the sparse UPP frontier in the Anglo-Japanese arm."
	icon_state = "upp_uniform_medic"
	worn_state = "upp_uniform_medic"
	flags_jumpsuit = UNIFORM_SLEEVE_ROLLABLE


/obj/item/device/broadcasting
	name = "Broadcasting Camera"
	desc = "Actively document everything you see, from the mundanity of shipside to the brutal battlefields below."
	icon = 'modular/new_varadero/icons/obj/items/tools.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/tools_lefthand.dmi',
		WEAR_R_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/equipment/tools_righthand.dmi',
	)
	icon_state = "broadcastingcamera"
	item_state = "broadcastingcamera"
	unacidable = TRUE
	explo_proof = TRUE
	w_class = SIZE_HUGE
	flags_item = NO_FLAGS
	flags_equip_slot = NO_FLAGS //cannot be equiped
	var/active = FALSE
	var/obj/structure/machinery/camera/correspondent/linked_cam


/obj/item/device/broadcasting/Initialize(mapload, ...)
	. = ..()
	linked_cam = new(loc, src)
	linked_cam.status = FALSE
	RegisterSignal(src, COMSIG_COMPONENT_ADDED, PROC_REF(handle_rename))


/obj/item/device/broadcasting/Destroy()
	clear_broadcast()
	return ..()


/obj/item/device/broadcasting/update_icon()
	if(active)
		item_state = "broadcastingcamera_w"
	else
		item_state = "broadcastingcamera"
	. = ..()



/obj/item/device/broadcasting/proc/turn_on(mob/user)
	active = TRUE
	flags_atom |= (USES_HEARING|USES_SEEING)
	handle_move()
	SEND_SIGNAL(src, COMSIG_BROADCAST_GO_LIVE)

	var/turf/user_turf = get_turf(user)
	if(is_ground_level(user_turf.z))
		SScmtv.change_observed_mob(user, set_showtime = INFINITY)

	RegisterSignal(src, COMSIG_MOVABLE_MOVED, PROC_REF(handle_move))
	to_chat(user, SPAN_NOTICE("[src] begins to buzz softly as you go live."))
	update_icon()


/obj/item/device/broadcasting/proc/turn_off(mob/user)
	active = FALSE
	flags_atom &= ~(USES_HEARING|USES_SEEING)
	linked_cam.status = FALSE

	if(SScmtv.current_perspective == user)
		SScmtv.reset_perspective("Broadcasting ended as turned off.")

	UnregisterSignal(src, COMSIG_MOVABLE_MOVED)
	to_chat(user, SPAN_NOTICE("[src] goes silent as the broadcast stops."))
	update_icon()


/obj/item/device/broadcasting/proc/handle_move()
	if(!linked_cam || QDELETED(linked_cam))
		linked_cam = new(loc, src)
	else
		linked_cam.status = TRUE
		linked_cam.forceMove(loc)


/obj/item/device/broadcasting/dropped(mob/user)
	. = ..()
	linked_cam.view_range = 4

	if(active && SScmtv.current_perspective == user)
		SScmtv.reset_perspective("Broadcasting ended as dropped.")


/obj/item/device/broadcasting/pickup(mob/user, silent)
	. = ..()
	linked_cam.view_range = 7

	var/turf/user_turf = get_turf(user)
	if(active && is_ground_level(user_turf.z))
		SScmtv.change_observed_mob(user, set_showtime = INFINITY)


/obj/item/device/broadcasting/attack_self(mob/user)
	. = ..()
	if(active)
		turn_off(user)
	else
		turn_on(user)


/obj/item/device/broadcasting/attack_alien(mob/living/carbon/xenomorph/xeno)
	. = ..()
	if(!active)
		return
	xeno.animation_attack_on(src)
	playsound(src, 'modular/new_varadero/sound/effects/metalhit.ogg', 25, 1)
	xeno.visible_message(SPAN_DANGER("[xeno] [xeno.slashes_verb] [src]!"),
	SPAN_DANGER("We [xeno.slash_verb] [src]!"), null, 5, CHAT_TYPE_XENO_COMBAT)
	turn_off(xeno)
	return XENO_ATTACK_ACTION


/obj/item/device/broadcasting/proc/handle_rename(obj/item/camera, datum/component/label)
	SIGNAL_HANDLER
	if(!istype(label, /datum/component/label))
		return
	linked_cam.c_tag = get_broadcast_name()


/obj/item/device/broadcasting/proc/clear_broadcast()
	if(!QDELETED(linked_cam))
		QDEL_NULL(linked_cam)


/obj/item/device/broadcasting/proc/get_broadcast_name()
	var/datum/component/label/src_label_component = GetComponent(/datum/component/label)
	if(src_label_component)
		return src_label_component.label_name
	return "Broadcast [serial_number]"


/obj/item/device/broadcasting/hear_talk(mob/living/sourcemob, message, verb = "says", datum/language/language, italics = FALSE)
	SEND_SIGNAL(src, COMSIG_BROADCAST_HEAR_TALK, sourcemob, message, verb, language, italics, get_dist(sourcemob, src) < 3)


/obj/item/device/broadcasting/see_emote(mob/living/sourcemob, emote, audible = FALSE)
	SEND_SIGNAL(src, COMSIG_BROADCAST_SEE_EMOTE, sourcemob, emote, audible, get_dist(sourcemob, src) < 3 && audible)


/obj/item/device/defibrillator/synthetic/hyperdyne
	name = "Hyperdyne synthetic reset key"
	desc = "An independent Hyperdyne design, based on a previous collaboration with Weyland-Yutani, this device can fix major glitches or programming errors of synthetic units, as well as being able to restart a synthetic that has suffered critical failure. It must be recharged after use."
	icon_state = "hyper_reset_key"


/obj/item/device/defibrillator/synthetic/noskill
	name = "SMART W-Y synthetic reset key"
	desc = "Result of collaboration between Hyperdyne and Weyland-Yutani, this device can fix major glitches or programming errors of synthetic units, as well as being able to restart a synthetic that has suffered critical failure. It must be recharged after use. This one has a microfunction AI and can be operated by anyone."
	icon_state = "reset_key_ns"
	noskill = TRUE


/obj/item/pamphlet/upgradeable/science
	name = "scientific instructional pamphlet"
	desc = "A pamphlet used to quickly impart vital knowledge of science, and how to operate its various egg-headed machineries and other research-qualitative practices."
	icon_state = "pamphlet_science"
	skill_upgrade = SKILL_RESEARCH


/obj/item/weapon/bracer_attachment
	var/shield_sound
	name = "bracer attachment"
	desc = "How did you get these?"
	var/plural_name = "wrist blades"

	icon = 'modular/new_varadero/icons/obj/items/hunter/pred_gear.dmi'
	icon_state = "wrist"
	item_state = "wristblade"
	item_icons = list(
		WEAR_L_HAND = 'modular/new_varadero/icons/mob/humans/onmob/hunter/items_lefthand.dmi',
		WEAR_R_HAND = 'modular/new_varadero/icons/mob/humans/onmob/hunter/items_righthand.dmi'
	)

	w_class = SIZE_HUGE
	edge = TRUE
	sharp = IS_SHARP_ITEM_ACCURATE
	flags_item = NODROP|ITEM_PREDATOR|ADJACENT_CLICK_DELAY
	flags_equip_slot = NO_FLAGS
	hitsound = 'modular/new_varadero/sound/weapons/wristblades_hit.ogg'
	attack_speed = 6
	force = MELEE_FORCE_TIER_4
	pry_capable = IS_PRY_CAPABLE_FORCE
	attack_verb = list("sliced", "slashed", "jabbed", "torn", "gored")

	shield_sound = 'modular/new_varadero/sound/items/parry.ogg'

	var/speed_bonus_amount


/obj/item/weapon/bracer_attachment/equipped(mob/user, slot)
	. = ..()
	if(!speed_bonus_amount)
		return
	if(((slot == WEAR_L_HAND) && istype(user.r_hand, /obj/item/weapon/bracer_attachment)) || ((slot == WEAR_R_HAND) && istype(user.l_hand, /obj/item/weapon/bracer_attachment)))
		attack_speed = initial(attack_speed) + speed_bonus_amount


/obj/item/weapon/bracer_attachment/afterattack(atom/attacked_target, mob/user, proximity)
	if(!proximity || !user || user.action_busy)
		return FALSE

	if(istype(attacked_target, /obj/structure/machinery/door/airlock))
		var/obj/structure/machinery/door/airlock/door = attacked_target
		if(door.operating || !door.density || door.locked)
			return FALSE
		if(door.heavy)
			to_chat(usr, SPAN_DANGER("[door] is too heavy to be forced open."))
			return FALSE
		user.visible_message(SPAN_DANGER("[user] jams their [name] into [door] and strains to rip it open..."), SPAN_DANGER("You jam your [name] into [door] and strain to rip it open..."))
		playsound(user,'modular/new_varadero/sound/weapons/wristblades_hit.ogg', 15, TRUE)
		if(do_after(user, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE) && door.density)
			user.visible_message(SPAN_DANGER("[user] forces [door] open with the [name]!"), SPAN_DANGER("You force [door] open with the [name]."))
			door.open(TRUE)

	else if(istype(attacked_target, /obj/structure/mineral_door/resin))
		var/obj/structure/mineral_door/resin/door = attacked_target
		if(door.isSwitchingStates || user.a_intent == INTENT_HARM)
			return
		if(door.density)
			user.visible_message(SPAN_DANGER("[user] jams their [name] into [door] and strains to rip it open..."), SPAN_DANGER("You jam your [name] into [door] and strain to rip it open..."))
			playsound(user, 'modular/new_varadero/sound/weapons/wristblades_hit.ogg', 15, TRUE)
			if(do_after(user, 1.5 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE) && door.density)
				user.visible_message(SPAN_DANGER("[user] forces [door] open using the [name]!"), SPAN_DANGER("You force [door] open with your [name]."))
				door.open()
		else
			user.visible_message(SPAN_DANGER("[user] pushes [door] with their [name] to force it closed..."), SPAN_DANGER("You push [door] with your [name] to force it closed..."))
			playsound(user, 'modular/new_varadero/sound/weapons/wristblades_hit.ogg', 15, TRUE)
			if(do_after(user, 2 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE) && !door.density)
				user.visible_message(SPAN_DANGER("[user] forces [door] closed using the [name]!"), SPAN_DANGER("You force [door] closed with your [name]."))
				door.close()


/obj/item/weapon/bracer_attachment/attack_self(mob/living/carbon/human/user)
	..()
	if(istype(user))
		var/obj/item/clothing/gloves/yautja/hunter/gloves = user.gloves
		gloves.attachment_internal(user, TRUE) // unlikely that the yaut would have gloves without blades, so if they do, runtime logs here would be handy


/obj/item/weapon/bracer_attachment/wristblades
	name = "wrist blade"
	plural_name = "wrist blades"
	desc = "A huge, serrated blade extending from metal gauntlets."
	icon_state = "wrist"
	item_state = "wristblade"
	attack_speed = 0.5 SECONDS
	attack_verb = list("sliced", "slashed", "jabbed", "torn", "gored")
	force = MELEE_FORCE_TIER_4
	speed_bonus_amount = 0 SECONDS


/obj/item/weapon/gun/pistol/m1911/custom
	name = "\improper M1911C service pistol"
	desc = "A variant of the legendary M1911 pistol in use by USCM command elements. Based off the modernized M48A4, it has been modified to more closely resemble a classic M1911 in shape, while retaining modern technology features like a discreet ammo counter. Chambered in .45 ACP."
	icon_state = "m1911c"
	item_state = "m4a3"
	flags_gun_features = GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_ONE_HAND_WIELDED|GUN_AMMO_COUNTER|GUN_BATTLEFIELD_EXECUTION|GUN_CAN_WARNING_SHOT
	current_mag = /obj/item/ammo_magazine/pistol/m1911/highimpact
	unacidable = TRUE
	explo_proof = TRUE


/obj/item/weapon/gun/pistol/m1911/custom/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_11)
	accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_5
	accuracy_mult_unwielded = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_3
	scatter = SCATTER_AMOUNT_TIER_8
	burst_scatter_mult = SCATTER_AMOUNT_TIER_6
	scatter_unwielded = SCATTER_AMOUNT_TIER_6
	damage_mult = BASE_BULLET_DAMAGE_MULT + BULLET_DAMAGE_MULT_TIER_5


/obj/item/weapon/gun/pistol/m1911/custom/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 29, "muzzle_y" = 20, "rail_x" = 10, "rail_y" = 22, "under_x" = 21, "under_y" = 15, "stock_x" = 21, "stock_y" = 17)


/obj/item/weapon/gun/pistol/m1911/custom/unique_action(mob/user)
	if(fire_into_air(user))
		return ..()

//-------------------------------------------------------
//Beretta 92FS, the gun McClane carries around in Die Hard. Very similar to the service pistol, all around.


/obj/structure/window_frame/shiva/orange
	icon_state = "shiva_window_oj0_frame"
	basestate = "shiva_window_oj"
	window_type = /obj/structure/window/framed/shiva/orange
