/area/sky/level4
	name = "Sky"


/mob/living/simple_animal/small/can_ventcrawl()
	return TRUE

/mob/living/simple_animal/small
	name = "small animal"


/mob/living/simple_animal/small/initialize_pass_flags(datum/pass_flags_container/pass_flags)
	..()
	if(pass_flags)
		pass_flags.flags_pass = PASS_MOB_THRU|PASS_FLAGS_CRAWLER
		pass_flags.flags_can_pass_all = PASS_ALL|PASS_OVER_THROW_ITEM


/mob/living/simple_animal/small/cat
	name = "cat"
	real_name = "cat"
	desc = "A domesticated, feline pet. Has a tendency to adopt crewmembers."
	icon_state = "cat2"
	icon_living = "cat2"
	icon_dead = "cat2_dead"
	speak = list("Meow!","Esp!","Purr!","HSSSSS!")
	speak_emote = list("purrs", "meows")
	emote_hear = list("meows.","mews.", "mrrps.")
	emote_see = list("shakes their head.", "shivers.", "licks their paw.")
	speak_chance = 1
	turns_per_move = 5
	meat_type = /obj/item/reagent_container/food/snacks/meat
	response_help  = "pets"
	response_disarm = "gently pushes aside"
	response_harm   = "kicks"
	var/turns_since_scan = 0
	/// The target src is moving towards during its hunt.
	var/mob/living/movement_target
	/// The mobs that src will track to hunt and kill.
	var/static/list/hunting_targets = list(
		/mob/living/simple_animal/small/mouse,
		/mob/living/simple_animal/small/alien_slug,
		/mob/living/simple_animal/small/bat,
		/mob/living/simple_animal/small/parrot,
		/mob/living/simple_animal/small/chick,
		/mob/living/simple_animal/small/lizard,
		/mob/living/carbon/xenomorph/facehugger,
		/mob/living/carbon/xenomorph/larva,
	)
	/// The cat will 'play' with dead hunted targets near it until this counter reaches a certain value.
	var/play_counter = 0
	min_oxy = 16 //Require at least 16kPA oxygen
	minbodytemp = 223 //Below -50 Degrees Celcius
	maxbodytemp = 323 //Above 50 Degrees Celcius
	holder_type = /obj/item/holder/cat
	mob_size = MOB_SIZE_SMALL
	sight = SEE_MOBS
	see_in_dark = 8
	see_invisible = 15
	black_market_value = 50
	dead_black_market_value = 0
	var/miaow_counter = 0
	var/attack_damage = 25


/mob/living/simple_animal/small/cat/Destroy()
	movement_target = null
	. = ..()


/mob/living/simple_animal/small/cat/Life(delta_time)
	//MICE!
	if(stat == DEAD)
		return ..()

	if(isturf(loc))
		if(++miaow_counter >= rand(20, 30)) //Increase the meow variable each tick. Play it at random intervals.
			playsound(loc, "cat_meow", 15, 1, 4)
			miaow_counter = 0 //Reset the counter
		if(stat == CONSCIOUS && !resting && !buckled)
			for(var/mob/prey in view(1,src))
				if(is_type_in_list(prey, hunting_targets) && play_counter < 5 && prey.stat != DEAD)
					var/mob/living/livingprey = prey

					if(livingprey.stat == DEAD) //quick deadcheck
						return ..()

					play_counter++
					visible_message(pick("[src] bites [livingprey]!","[src] toys with [livingprey].","[src] chomps on [livingprey]!"))
					movement_target = null
					stop_automated_movement = 0

					animation_attack_on(livingprey)
					flick_attack_overlay(livingprey, "slash")
					if(!livingprey.client) // instakilling players bad
						livingprey.splat(src)
					else
						livingprey.attack_animal(src)
						livingprey.apply_damage(attack_damage,BRUTE)
						livingprey.apply_effect(1,SLOW)
						livingprey.KnockDown(1,1)
					playsound(src.loc, "alien_claw_flesh", 25, 1)
					break

	..()

	for(var/mob/snack in oview(src, 3))
		if(is_type_in_list(snack, hunting_targets) && prob(15) && snack.stat != DEAD)
			visible_message(pick("[src] hisses at [snack]!", "[src] mrowls fiercely!", "[src] eyes [snack] hungrily."))
		break

	if(stat == CONSCIOUS && !resting && !buckled)
		handle_movement_target()


/mob/living/simple_animal/small/cat/death()
	. = ..()
	if(!.)
		return //was already dead
	if(last_damage_data)
		var/mob/user = last_damage_data.resolve_mob()
		if(user)
			user.count_niche_stat(STATISTICS_NICHE_CAT)


/mob/living/simple_animal/small/cat/proc/handle_movement_target()
	turns_since_scan++
	if(turns_since_scan > 5)
		walk_to(src,0)
		turns_since_scan = 0

		if((movement_target) && !(isturf(movement_target.loc) || ishuman(movement_target.loc) ))
			movement_target = null
			stop_automated_movement = 0
		if( !movement_target || !(movement_target.loc in oview(src, 4)) )
			movement_target = null
			stop_automated_movement = 0
			for(var/mob/living/snack in oview(src))
				if(isturf(snack.loc) && snack.stat != DEAD && is_type_in_list(snack, hunting_targets))
					setDir(get_dir(src, snack))
					balloon_alert_to_viewers("[src] pounces at [snack]")
					movement_target = snack
					play_counter = 0
					break
		if(movement_target)
			stop_automated_movement = 1
			walk_to(src,movement_target,0,3)


/mob/living/simple_animal/small/cat/MouseDrop(atom/over_object)
	if(!CAN_PICKUP(usr, src))
		return ..()
	var/mob/living/carbon/H = over_object
	if(!istype(H) || !Adjacent(H) || H != usr)
		return ..()

	if(H.a_intent == INTENT_HELP)
		get_scooped(H)
		return
	else
		return ..()


/mob/living/simple_animal/small/cat/get_scooped(mob/living/carbon/grabber)
	if (stat >= DEAD)
		return
	..()

//RUNTIME IS ALIVE! SQUEEEEEEEE~

/mob/living/simple_animal/small/mouse
	name = "mouse"
	real_name = "mouse"
	desc = "It's a small, disease-ridden rodent."
	icon_state = "mouse_gray"
	icon_living = "mouse_gray"
	icon_dead = "mouse_gray_dead"
	speak = list("Squeek!","SQUEEK!","Squeek?")
	speak_emote = list("squeeks.","squeeks.","squiks.")
	emote_hear = list("squeeks.","squeaks.","squiks.")
	emote_see = list("runs in a circle.", "shakes.", "scritches at something.")
	mob_size = MOB_SIZE_SMALL
	speak_chance = 1
	turns_per_move = 5
	see_in_dark = 6
	maxHealth = 5
	health = 5
	meat_type = /obj/item/reagent_container/food/snacks/meat
	response_help  = "pets the"
	response_disarm = "gently pushes aside the"
	response_harm   = "stamps on the"
	layer = ABOVE_LYING_MOB_LAYER
	min_oxy = 16 //Require at least 16kPA oxygen
	minbodytemp = 223 //Below -50 Degrees Celsius
	maxbodytemp = 323 //Above 50 Degrees Celsius
	universal_speak = FALSE
	universal_understand = TRUE
	holder_type = /obj/item/holder/mouse
	///the rodent color e.g. brown, gray and white, leave blank for random
	var/body_color
	///the icon_state prefix to use for the icon_state, icon_living, and icon_dead
	var/icon_base = "mouse"


/mob/living/simple_animal/small/mouse/Life(delta_time)
	..()
	if(stat == CONSCIOUS && prob(speak_chance))
		FOR_DVIEW(var/mob/mob, world.view, src, HIDE_INVISIBLE_OBSERVER)
			mob << 'modular/new_varadero/sound/effects/mousesqueek.ogg'
		FOR_DVIEW_END

	if(!ckey && stat == CONSCIOUS && prob(0.5))
		set_stat(UNCONSCIOUS)
		icon_state = "[icon_base]_[body_color]_sleep"
		wander = FALSE
		speak_chance = 0
		//snuffles
	else if(stat == UNCONSCIOUS)
		if(ckey || prob(1))
			set_stat(CONSCIOUS)
			icon_state = "[icon_base]_[body_color]"
			wander = TRUE
		else if(prob(5))
			INVOKE_ASYNC(src, PROC_REF(emote), "snuffles")


/mob/living/simple_animal/small/mouse/New()
	..()

	add_verb(src, list(
		/mob/living/proc/ventcrawl,
		/mob/living/proc/hide,
	))
	if(!name)
		name = "[name] ([rand(1, 1000)])"
	if(!body_color)
		body_color = pick( list("brown","gray","white") )
	icon_state = "[icon_base]_[body_color]"
	icon_living = "[icon_base]_[body_color]"
	icon_dead = "[icon_base]_[body_color]_dead"
	if(!desc)
		desc = "It's a small [body_color] rodent, often seen hiding in maintenance areas and making a nuisance of itself."


/mob/living/simple_animal/small/mouse/splat(mob/killer)
	health = 0
	set_stat(DEAD)
	icon_dead = "[icon_base]_[body_color]_splat"
	icon_state = "[icon_base]_[body_color]_splat"
	layer = ABOVE_LYING_MOB_LAYER
	set_body_position(LYING_DOWN)
	if(client)
		client.time_died_as_mouse = world.time


/mob/living/simple_animal/small/mouse/start_pulling(atom/movable/AM)//Prevents mouse from pulling things
	to_chat(src, SPAN_WARNING("You are too small to pull anything."))
	return


/mob/living/simple_animal/small/mouse/Crossed(AM as mob|obj)
	..()
	if( ishuman(AM) )
		if(!ckey && stat == UNCONSCIOUS)
			set_stat(CONSCIOUS)
			icon_state = "[icon_base]_[body_color]"
			wander = TRUE
		else if(!stat && prob(5))
			var/mob/M = AM
			to_chat(M, SPAN_NOTICE("[icon2html(src, M)] Squeek!"))
			M << 'modular/new_varadero/sound/effects/mousesqueek.ogg'


/mob/living/simple_animal/small/mouse/death()
	layer = ABOVE_LYING_MOB_LAYER
	if(client)
		client.time_died_as_mouse = world.time
	..()


/mob/living/simple_animal/small/mouse/MouseDrop(atom/over_object)
	if(!CAN_PICKUP(usr, src))
		return ..()
	var/mob/living/carbon/human = over_object
	if(!istype(human) || !Adjacent(human) || human != usr)
		return ..()

	if(human.a_intent == INTENT_HELP)
		get_scooped(human)
		return
	else
		return ..()


/mob/living/simple_animal/small/mouse/get_scooped(mob/living/carbon/grabber)
	if(stat >= DEAD)
		return
	..()






/mob/living/simple_animal/small/mouse/rat
	name = "rat"
	real_name = "rat"
	desc = "It's a big, disease-ridden rodent."
	icon_state = "rat_gray"
	icon_living = "rat_gray"
	icon_dead = "rat_gray_dead"
	maxHealth = 10
	health = 10
	holder_type = /obj/item/holder/rat
	icon_base = "rat"






/mob/living/simple_animal/small/mouse/rat/black
	body_color = "black"
	icon_state = "rat_black"
	holder_type = /obj/item/holder/rat/black


/mob/living/simple_animal/small/mouse/rat/brown
	body_color = "brown"
	icon_state = "rat_brown"
	holder_type = /obj/item/holder/rat/brown


/mob/living/simple_animal/small/mouse/rat/gray
	body_color = "gray"
	icon_state = "rat_gray"
	holder_type = /obj/item/holder/rat/gray


/mob/living/simple_animal/small/mouse/rat/white
	body_color = "white"
	icon_state = "rat_white"
	desc = "It's a small laboratory rat."
	holder_type = /obj/item/holder/rat/white


/obj/effect/landmark/late_join/working_joe/colony
	name = "colony working joe late join"
	icon_state = "late_join_misc"
	job = JOB_COLONY_JOE


/obj/effect/landmark/spycam_start
	name = "Spycam Landmark"
	icon_state = "spycam"


/obj/effect/landmark/spycam_start/Initialize()
	. = ..()
	name = "Spycam [get_area_name(src, TRUE)]"
	GLOB.spycam_starts += src


/obj/effect/landmark/spycam_start/Destroy()
	GLOB.spycam_starts -= src
	return ..()


/obj/effect/landmark/start/working_joe/colony
	name = JOB_COLONY_JOE
	icon_state = "wj_spawn"
	job = /datum/job/civilian/working_joe/colony


/obj/effect/spawner/random/gun/civ
	name = "civilian gun loot spawner"
	desc = "spawns a surv civ gun and some ammo"
	mags_min = 1
	mags_max = 3
	icon_state = "loot_civ"
	guns = list(
		/obj/item/weapon/gun/boltaction = /obj/item/ammo_magazine/rifle/boltaction,
		/obj/item/weapon/gun/boltaction = /obj/item/ammo_magazine/rifle/boltaction,
		/obj/item/weapon/gun/boltaction = /obj/item/ammo_magazine/rifle/boltaction,
		/obj/item/weapon/gun/boltaction = /obj/item/ammo_magazine/rifle/boltaction,
		/obj/item/weapon/gun/boltaction = /obj/item/ammo_magazine/rifle/boltaction,
		/obj/item/weapon/gun/shotgun/double = null,
		/obj/item/weapon/gun/shotgun/double/sawn = null,
		/obj/item/weapon/gun/shotgun/double/with_stock = null,
		/obj/item/weapon/gun/shotgun/double/with_stock = null,
		/obj/item/weapon/gun/shotgun/pump/dual_tube/cmb = null,
		/obj/item/weapon/gun/revolver/cmb = /obj/item/ammo_magazine/revolver/cmb,
		/obj/item/weapon/gun/lever_action/r4t = /obj/item/ammo_magazine/lever_action
		)


/obj/effect/spawner/random/gun/civ/lowchance
	spawn_nothing_percentage = 80
	icon_state = "loot_civ_20"


/obj/item/ammo_casing
	name = "spent casing"
	desc = "Empty and useless now."
	icon = 'modular/new_varadero/icons/obj/items/casings.dmi'
	icon_state = "casing"
	throwforce = 1
	w_class = SIZE_TINY
	layer = LOWER_ITEM_LAYER //Below other objects
	dir = NORTH //Always north when it spawns.
	flags_atom = FPRINT|CONDUCT|DIRLOCK
	matter = list("metal" = 8) //tiny amount of metal
	var/current_casings = 1 //This is manipulated in the procs that use these.
	var/max_casings = 16
	var/current_icon = 0
	var/number_of_states = 10 //How many variations of this item there are.
	garbage = TRUE


/obj/item/ammo_casing/Initialize()
	. = ..()
	pixel_x = rand(-2.0, 2) //Want to move them just a tad.
	pixel_y = rand(-2.0, 2)
	if(icon_state == initial(icon_state) || !(icon_state in icon_states(icon)))
		icon_state += "_[rand(1,number_of_states)]" //Set the icon to it.

//This does most of the heavy lifting. It updates the icon and name if needed, then changes .dir to simulate new casings.

/obj/item/ammo_casing/update_icon()
	if(max_casings >= current_casings)
		if(current_casings == 2)
			name += "s" //In case there is more than one.
		if(floor((current_casings-1)/8) > current_icon)
			current_icon++
			icon_state += "_[current_icon]"

		var/I = current_casings*8 // For the metal.
		matter = list("metal" = I)
		var/base_direction = current_casings - (current_icon * 8)
		setDir(base_direction + floor(base_direction)/3)
		switch(current_casings)
			if(3 to 5)
				w_class = SIZE_SMALL //Slightly heavier.
			if(9 to 10)
				w_class = SIZE_MEDIUM //Can't put it in your pockets and stuff.


//Making child objects so that locate() and istype() doesn't screw up.

/obj/item/ammo_casing/bullet


/obj/item/ammo_casing/shell
	name = "spent shell"
	icon_state = "shell"

/obj/item/ammo_magazine/revolver/cmb
	name = "\improper Spearhead hollowpoint speed loader (.357)"
	desc = "This 6-round speed loader was created for the Colonial Marshals' most commonly issued sidearm, loaded with hollow-point rounds either for colonies with wildlife problems or orbital stations, which favor the lesser penetration over other ammunition to reduce the risk of hull breaches. In exchange, they're near useless against armored targets, but what's the chance of that being a problem on a space station?"
	default_ammo = /datum/ammo/bullet/revolver/small/hollowpoint
	caliber = ".357"
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/ammo_by_faction/colony/revolvers.dmi'
	icon_state = "cmb_hp"
	max_rounds = 6
	gun_type = /obj/item/weapon/gun/revolver/cmb


/obj/item/attachable/shotgun_choke
	name = "shotgun choke"
	desc = "A modified choke for a pump shotgun. It tightens the spread, accuracy, speed and max range of fired shells. The cyclic rate of the weapon is also increased. In exchange, projectile damage and force is greatly reduced, with the weapon also having higher recoil. Not recommended for use with slugs."
	slot = "muzzle"
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/attachments/barrel.dmi'
	icon_state = "choke"
	attach_icon = "choke_a"
	pixel_shift_x = 16
	pixel_shift_y = 17
	hud_offset_mod = -2


/obj/item/attachable/shotgun_choke/set_bullet_traits()
	LAZYADD(traits_to_give, list(
		BULLET_TRAIT_ENTRY(/datum/element/bullet_trait_knockback_disabled)
	))


/obj/item/attachable/shotgun_choke/New()
	..()
	recoil_mod = RECOIL_AMOUNT_TIER_4
	accuracy_mod = HIT_ACCURACY_MULT_TIER_5
	damage_mod = -BULLET_DAMAGE_MULT_TIER_4
	velocity_mod = AMMO_SPEED_TIER_1
	delay_mod = -FIRE_DELAY_TIER_2
	varadero_bonus_scatter = -SCATTER_AMOUNT_TIER_6
	varadero_range_add = 1
	damage_falloff_mod = -0.3


/obj/item/attachable/shotgun_choke/Attach(obj/item/weapon/gun/shotgun/pump/attaching_gun)
	if(!istype(attaching_gun, /obj/item/weapon/gun/shotgun/pump))
		return ..()
	RegisterSignal(attaching_gun, COMSIG_GUN_BEFORE_FIRE, PROC_REF(varadero_before_fire))
	attaching_gun.pump_delay -= FIRE_DELAY_TIER_5
	attaching_gun.fire_sound = 'modular/new_varadero/sound/weapons/gun_shotgun_choke.ogg'
	return ..()


/obj/item/attachable/shotgun_choke/Detach(mob/user, obj/item/weapon/gun/shotgun/pump/detaching_gun)
	if(!istype(detaching_gun, /obj/item/weapon/gun/shotgun/pump))
		return ..()
	UnregisterSignal(detaching_gun, COMSIG_GUN_BEFORE_FIRE)
	detaching_gun.pump_delay += FIRE_DELAY_TIER_5
	detaching_gun.fire_sound = initial(detaching_gun.fire_sound)
	return ..()

// Mateba(Unica) barrels


/obj/item/book/manual/comms
	name = "Subspace Telecommunications And You"
	desc = "An instructions manual regarding the use of communication channels and advice on how to be properly heard over the radiowaves while speaking all kinds of languages."
	icon_state = "book_particle"
	item_state = "book_particle"
	author = "Colonial Marines Engineer Association"
	title = "Subspace Telecommunications And You"

	dat = {"

		<html><head>
		</head>

		<body>
		<iframe style="width:100%; height:85vh;" src="https://cm-ss13.com/wiki/Comms" frameborder="0" id="main_frame"></iframe>
		</body>

		</html>

		"}


/obj/item/book/manual/reactor
	name = "How to React: Steps to maintain an S-52 Fusion Reactor"
	desc = "A manual containing information on how to maintain S-52 Fusion Ship Reactors, very popular engines among space vessels."
	icon_state = "book_supermatter"
	item_state = "book_supermatter"
	author = "Colonial Marines Engineer Association"
	title = "How to React: Steps to maintain an S-52 Fusion Reactor"

	dat = {"

		<html><head>
		</head>

		<body>
		<iframe style="width:100%; height:85vh;" src="https://cm-ss13.com/wiki/S-52_Fusion_Reactor" frameborder="0" id="main_frame"></iframe>
		</body>

		</html>

		"}



/obj/item/bracer_attachments
	name = "wristblade bracer attachment"
	desc = "Report this if you see this."
	icon = 'modular/new_varadero/icons/obj/items/hunter/pred_gear.dmi'
	///Typepath of the weapon attached to the bracer
	var/obj/item/attached_weapon_type
	///Reference to the weapon attached to the bracer
	var/obj/item/attached_weapon
	///Attachment deployment sound
	var/deployment_sound
	///Attachment rectraction sound
	var/retract_sound


/obj/item/bracer_attachments/Initialize(mapload, ...)
	. = ..()
	if(attached_weapon_type)
		attached_weapon = new attached_weapon_type(src)


/obj/item/bracer_attachments/Destroy()
	QDEL_NULL(attached_weapon)
	. = ..()


/obj/item/bracer_attachments/wristblades
	name = "wristblade bracer attachment"
	desc = "A pair of huge, serrated blades."
	icon_state = "wrist"
	item_state = "wristblade"
	attached_weapon_type = /obj/item/weapon/bracer_attachment/wristblades
	deployment_sound = 'modular/new_varadero/sound/weapons/wristblades_on.ogg'
	retract_sound = 'modular/new_varadero/sound/weapons/wristblades_off.ogg'


/obj/item/clothing/accessory/armband/mp
	name = "MP armband"
	desc = "An armband worn by USCM Military Police officers on military installations. It is usually also worn by those from the provost office."
	icon_state = "armband_mp"

//patches

/obj/item/clothing/accessory/helmet/cover
	name = "potato cover"
	desc = "ahelp if you see this."
	garbage = TRUE // for all intents and purposes, yes
	flags_obj = OBJ_IS_HELMET_GARB
	w_class = SIZE_TINY
	slot = ACCESSORY_SLOT_HELM_C
	worn_accessory_limit = 2 // cover a helmet with a raincover and a netting i guess
	icon = 'modular/new_varadero/icons/obj/items/clothing/helmet_garb.dmi'
	accessory_icons = list(
		WEAR_HEAD = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/helmet_covers.dmi',
	)
	item_icons = list(
		WEAR_AS_GARB = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/helmet_covers.dmi',
	)


/obj/item/clothing/accessory/helmet/cover/raincover
	name = "raincover"
	desc = "The standard M10 combat helmet is already water-resistant at depths of up to 10 meters. This makes the top potentially water-proof. At least it's something."
	icon_state = "raincover"


/obj/item/clothing/accessory/patch/cec_patch
	name = "CEC patch"
	desc = "An old, worn and faded fire-resistant circular patch with a gold star on a split orange and red background. Once worn by members of the Cosmos Exploration Corps (CEC), a division of the UPP dedicated to exploration, resource assessment, and establishing colonies on new worlds. The patch serves as a reminder of the CEC's daring missions aboard aging starships, a symbol of perseverance in the face of adversity."
	icon_state = "cecpatch"
	item_state_slots = list(WEAR_AS_GARB = "cecpatch")


/obj/item/clothing/accessory/patch/uasquare
	name = "United Americas patch"
	desc = "A fire-resistant shoulder patch, worn by the men and women of the United Americas, An economic and political giant in both the Sol system and throughout the offworld colonies, the military might of the UA is unparalleled.."
	icon_state = "uasquare"


/obj/item/clothing/accessory/rosary
	name = "rosary"
	desc = "Jesus Saves Lives!"
	icon_state = "rosary"
	item_state = "rosary_neck"
	icon = 'modular/new_varadero/icons/obj/items/clothing/accessory/misc.dmi'
	accessory_icons = list(
		WEAR_BODY = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/misc.dmi',
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/accessory/misc.dmi',
	)
	item_state_slots = list(WEAR_AS_GARB = "rosary")
	item_icons = list(
		WEAR_AS_GARB = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/misc.dmi',
	)
	flags_obj = OBJ_IS_STYLISH|OBJ_IS_HELMET_GARB
	slot = ACCESSORY_SLOT_DECOR
	worn_accessory_limit = 2
	style_postfix = list("neck", "left_wrist", "right_wrist")


/obj/item/clothing/head/helmet/marine/pilot
	name = "\improper MK30 tactical helmet"
	desc = "The MK30 tactical helmet has an eyepiece filter used to filter tactical data. It is required to fly the dropships manually and in safety."
	icon_state = "helmetp"
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW
	armor_bomb = CLOTHING_ARMOR_MEDIUMLOW
	armor_internaldamage = CLOTHING_ARMOR_MEDIUMLOW
	min_cold_protection_temperature = ICE_PLANET_MIN_COLD_PROT
	flags_inventory = BLOCKSHARPOBJ
	flags_inv_hide = HIDEEARS|HIDETOPHAIR
	specialty = "MK30 tactical"
	built_in_visors = list(new /obj/item/device/helmet_visor, new /obj/item/device/helmet_visor/medical/advanced)
	inserted_visors = list(new /obj/item/device/helmet_visor/po_visor)
	max_inserted_visors = 1


/obj/item/clothing/head/helmet/marine/veteran/UPP/heavy/SOF_helmet
	name = "\improper CCC5-L composite helmet"
	desc = "A UPP-manufactured combat helmet with a distinctive spherical design. Made from a reinforced polymer composite, it offers ballistic protection while incorporating an integrated HUD, encrypted comms, and a rebreather system. Its limited visor visibility is a tradeoff for enhanced durability."
	icon_state = "sof_helmet"
	armor_melee = CLOTHING_ARMOR_MEDIUMHIGH
	armor_bullet = CLOTHING_ARMOR_HIGHPLUS
	armor_energy = CLOTHING_ARMOR_MEDIUM
	armor_bomb = CLOTHING_ARMOR_HIGH
	armor_bio = CLOTHING_ARMOR_MEDIUM
	armor_internaldamage = CLOTHING_ARMOR_HIGH
	flags_inv_hide = HIDEEARS|HIDEALLHAIR


/obj/item/clothing/shoes/marine/urban
	icon_state = "marine_grey_alt"
	desc = "Don't go walkin' slow, the devil's on the loose."


/obj/item/clothing/suit/storage/jacket/marine/rmc/service/iasf_combat_jacket
	name = "\improper IASF combat jacket"
	desc = "A rugged, all-weather combat jacket issued to the Imperial Armed Space Force. Designed for versatility, it serves as both a field garment and a lightweight layer of protection. Reinforced with ballistic fibers and treated for weather resistance, it offers limited defense against shrapnel and small arms fire while keeping paratroopers comfortable in harsh conditions. Its deep green color and durable fabric make it a staple for both active deployment and off-duty wear."
	has_buttons = TRUE
	icon_state = "iasf_jacket"
	initial_icon_state = "iasf_jacket"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/TWE.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/TWE.dmi'
	)

	flags_armor_protection = BODY_FLAG_CHEST|BODY_FLAG_ARMS
	flags_cold_protection = BODY_FLAG_CHEST|BODY_FLAG_ARMS

	allowed = list (
		/obj/item/storage/fancy/cigarettes,
		/obj/item/tool/lighter,
		/obj/item/weapon/baton,
		/obj/item/restraint/handcuffs,
		/obj/item/device/binoculars,
		/obj/item/attachable/bayonet,

		/obj/item/storage/belt/gun/m4a3,
		/obj/item/storage/belt/gun/m44,
		/obj/item/storage/belt/gun/mateba,
		/obj/item/storage/belt/gun/smartpistol,
		/obj/item/weapon/gun,

		/obj/item/device/flashlight,
		/obj/item/device/healthanalyzer,
		/obj/item/device/radio,
		/obj/item/tank/emergency_oxygen,
		/obj/item/tool/crowbar,
		/obj/item/tool/crew_monitor,
		/obj/item/tool/pen,
		/obj/item/storage/large_holster/machete,
		/obj/item/storage/large_holster/katana,
		/obj/item/device/motiondetector,
	)
	min_cold_protection_temperature = T0C
	siemens_coefficient = 0.7
	valid_accessory_slots = list(ACCESSORY_SLOT_ARMBAND, ACCESSORY_SLOT_DECOR, ACCESSORY_SLOT_MEDAL)

/obj/item/clothing/suit/storage/marine/faction/UPP
	name = "\improper UM5 personal armor"
	desc = "Standard body armor of the UPP military, the UM5 (Union Medium MK5) is a medium body armor, roughly on par with the M3 pattern body armor in service with the USCM, specialized towards ballistics protection. Unlike the M3, however, the plate has a heavier neckplate. This has earned many UA members to refer to UPP soldiers as 'tin men'."
	icon_state = "upp_armor"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UPP.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UPP.dmi'
	)
	armor_bullet = CLOTHING_ARMOR_HIGH
	armor_energy = CLOTHING_ARMOR_MEDIUM
	armor_bio = CLOTHING_ARMOR_MEDIUMLOW
	armor_rad = CLOTHING_ARMOR_MEDIUMLOW
	armor_internaldamage = CLOTHING_ARMOR_HIGH
	storage_slots = 1
	uniform_restricted = list(/obj/item/clothing/under/marine/veteran/UPP, /obj/item/clothing/under/marine/veteran/UPP/medic, /obj/item/clothing/under/marine/veteran/UPP/engi, /obj/item/clothing/under/marine/veteran/UPP/SOF_uniform)


/obj/item/clothing/suit/storage/marine/faction/UPP/Initialize()
	. = ..()
	AddElement(/datum/element/corp_label/norcomm)


/obj/item/clothing/suit/storage/marine/faction/UPP/SOF_armor
	name = "\improper CCC5-L tactical vest"
	desc = "A lightweight UPP-issued armor vest designed for space operations forces. It features polymer-ceramic composite plating for improved protection while allowing greater mobility. Equipped with modular pouches for ammunition and gear, it ensures rapid access to essential supplies."
	icon_state = "sof_vest"
	icon = 'modular/new_varadero/icons/obj/items/clothing/suits/suits_by_faction/UPP.dmi'
	item_icons = list(
		WEAR_JACKET = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suits/suits_by_faction/UPP.dmi'
	)
	armor_melee = CLOTHING_ARMOR_MEDIUMLOW // Goon stats & covers arms
	armor_bullet = CLOTHING_ARMOR_MEDIUM
	armor_energy = CLOTHING_ARMOR_MEDIUMLOW
	armor_bomb = CLOTHING_ARMOR_MEDIUMLOW
	armor_rad = CLOTHING_ARMOR_MEDIUM
	armor_internaldamage = CLOTHING_ARMOR_MEDIUM

	flags_armor_protection = (BODY_FLAG_CHEST|BODY_FLAG_ARMS)
	flags_cold_protection = (BODY_FLAG_CHEST|BODY_FLAG_ARMS)
	flags_heat_protection = (BODY_FLAG_CHEST|BODY_FLAG_ARMS)

	storage_slots = 4
	slowdown = SLOWDOWN_ARMOR_LIGHT


/obj/item/clothing/suit/storage/marine/faction/UPP/SOF_armor/medium
	name = "\improper CCC5-L plated tactical vest"
	desc = "A lightweight UPP-issued armor vest designed for space operations forces. It features polymer-ceramic composite plating for improved protection while allowing greater mobility. Equipped with modular pouches for ammunition and gear, it ensures rapid access to essential supplies."
	icon_state = "sof_vest_plate"

	armor_melee = CLOTHING_ARMOR_MEDIUMLOW // Very slightly better then Goon armor & covers arms
	armor_bullet = CLOTHING_ARMOR_MEDIUMHIGH
	armor_energy = CLOTHING_ARMOR_MEDIUMLOW
	armor_bomb = CLOTHING_ARMOR_MEDIUMLOW
	armor_rad = CLOTHING_ARMOR_MEDIUM
	armor_internaldamage = CLOTHING_ARMOR_MEDIUMHIGH
	slowdown = SLOWDOWN_ARMOR_LIGHT


/obj/item/falcon_drone/badblood
	icon_state = "falcon_drone_badblood"


/obj/item/falcon_drone/badblood/control_falcon_drone(mob/living/user, obj/item/clothing/gloves/yautja/bracers)
	var/mob/hologram/falcon/hologram = new /mob/hologram/falcon/badblood(get_turf(user), user, src, bracers)
	user.drop_inv_item_to_loc(src, hologram)


/obj/item/pamphlet/upgradeable
	bypass_pamphlet_limit = TRUE
	/// What skill should be upgraded?
	var/skill_upgrade
	/// The secondary skill to upgrade
	var/second_upgrade
	/// How much the skill level is increased, ideally only 1 and only at 1 for most
	var/skill_increment = 1
	/// The maximum level this can get the skill to
	var/skill_cap = 1


/obj/item/pamphlet/upgradeable/can_use(mob/living/carbon/human/user)
	if(!..())
		return FALSE
	if(!user.skills)
		return FALSE
	if(user.skills.get_skill_level(skill_upgrade) >= skill_cap)
		to_chat(user, SPAN_WARNING("You won't learn anything new from this."))
		return FALSE
	return TRUE


/obj/item/pamphlet/upgradeable/on_use(mob/living/carbon/human/user)
	if(user.skills.get_skill_level(skill_upgrade) == 0)
		to_chat(user, SPAN_NOTICE("You read over \the [name] a few times, learning a new skill."))
		user.skills.increment_skill(skill_upgrade, skill_increment, skill_cap)
		if(second_upgrade && user.skills.get_skill_level(second_upgrade) == 0)
			to_chat(user, SPAN_NOTICE("...You also learn a new skill alongside it!"))
			user.skills.increment_skill(second_upgrade, skill_increment, skill_cap)
	else
		to_chat(user, SPAN_NOTICE("You review \the [name], further reinforcing your knowledge of the skill."))
		user.skills.increment_skill(skill_upgrade, skill_increment, skill_cap)

	if((second_upgrade) && user.skills.get_skill_level(second_upgrade) < skill_cap)
		to_chat(user, SPAN_NOTICE("...You also reinforce your understanding of another skill!"))
		user.skills.increment_skill(second_upgrade, skill_increment, skill_cap)

//-------//
//the actual ugprade pamphlets
//------//

/obj/item/pamphlet/upgradeable/engineer
	name = "engineer instructional pamphlet"
	desc = "A pamphlet used to quickly impart vital knowledge of maintaining and repairing machinery, and among other forms of construction work as well. You suppose it could impart some knowledge regarding the use of heavier-duty equipment."
	icon_state = "pamphlet_construction"
	skill_upgrade = SKILL_CONSTRUCTION
	second_upgrade = SKILL_ENGINEER


/obj/item/pamphlet/upgradeable/intel
	name = "field intelligence instructional pamphlet"
	desc = "A pamphlet used to quickly impart vital knowledge of reading between the fine print and sifting through databases."
	icon_state = "pamphlet_reading"
	skill_upgrade = SKILL_INTEL
	skill_cap = 2


/obj/item/pamphlet/upgradeable/machinegunner
	name = "heavy machinegunner instructional pamphlet"
	desc = "A pamphlet used to quickly impart vital knowledge on heavier-duty equipments and firearms. You suppose you can utilize some of its teachings for some engineering practices."
	icon_state = "pamphlet_machinegunner"
	skill_upgrade = SKILL_ENGINEER
	skill_cap = 1


/obj/item/pamphlet/upgradeable/medical
	name = "medical instructional pamphlet"
	desc = "A pamphlet used to quickly impart vital knowledge of proper medical practices and applications."
	icon_state = "pamphlet_medical"
	skill_upgrade = SKILL_MEDICAL


/obj/item/pamphlet/upgradeable/overwatch
	name = "overwatch console manual"
	desc = "A manual used to quickly impart vital knowledge on operating overwatch consoles."
	skill_upgrade = SKILL_OVERWATCH


/obj/item/pelt
	name = "pelt"
	icon = 'modular/new_varadero/icons/obj/items/hunter/prey_items.dmi'
	unacidable = TRUE


/obj/item/pelt/Initialize(mapload, ...)
	. = ..()
	if(!icon_state)
		return INITIALIZE_HINT_QDEL


/obj/item/pelt/hunter
	name = "Hunter pelt"
	desc = "The pelt of a swift xenomorph, a fearsome ambushing predator."
	icon_state = "hunter_pelt"


/obj/item/prop/helmetgarb/helmet_gasmask
	name = "\improper M5 integrated gasmask"
	desc = "The USCM had its funding pulled for these when it became apparent that not every deployed enlisted was wearing a helmet 24/7; much to the bafflement of UA High Command."
	icon_state = "gasmask"
	item_icons = list(
		WEAR_AS_GARB = 'modular/new_varadero/icons/mob/humans/onmob/clothing/helmet_garb/visors.dmi',
	)


/obj/item/prop/helmetgarb/helmet_gasmask/on_enter_storage(obj/item/storage/internal/helmet_internal_inventory)
	..()
	if(!istype(helmet_internal_inventory))
		return
	var/obj/item/clothing/head/helmet_item = helmet_internal_inventory.master_object

	if(!istype(helmet_item))
		return

	helmet_item.flags_inventory |= BLOCKGASEFFECT
	helmet_item.flags_inv_hide |= HIDEFACE


/obj/item/prop/helmetgarb/helmet_gasmask/on_exit_storage(obj/item/storage/internal/helmet_internal_inventory)
	..()
	if(!istype(helmet_internal_inventory))
		return
	var/obj/item/clothing/head/helmet_item = helmet_internal_inventory.master_object

	if(!istype(helmet_item))
		return

	helmet_item.flags_inventory &= ~(BLOCKGASEFFECT)
	helmet_item.flags_inv_hide &= ~(HIDEFACE)


/obj/item/prop/magazine/boots/n07
	name = "Boots!: Issue No.7"
	desc = "The only official USCM magazine, the headline reads 'The Future Soldier!'. The short paragraph following describes the B18 Defensive Armor on how it is designed to make the modern marine invincible and that it has recently finished trials, raising the expectations of the brass for this new piece of gear."


/obj/item/prop/magazine/boots/n113
	name = "Boots!: Issue No.113"
	desc = "The only official USCM magazine, the headline reads 'Canberra, the Forward edge of the battle'. The article then goes on to detail the Fierce urban combat the marines had to face against Australian rebels, a few accounts from tankers on the effectiveness of the new M40 Ridgeway, and recent sightings of Marines Special Forces (Raiders) in the AO."


/obj/item/reagent_container/food/snacks/donkpocket
	name = "\improper Donk-pocket"
	desc = "The food of choice for the seasoned traitor."
	icon = 'modular/new_varadero/icons/obj/items/food/bakery.dmi'
	icon_state = "donkpocket"
	item_state_slots = list(WEAR_AS_GARB = "donkpocket")
	filling_color = "#DEDEAB"
	var/warm = 0


/obj/item/reagent_container/food/snacks/donkpocket/Initialize()
	. = ..()
	reagents.add_reagent("meatprotein", 2)
	reagents.add_reagent("bread", 2)


/obj/item/reagent_container/food/snacks/donkpocket/proc/cooltime() //Not working, derp?
	if(warm)
		spawn(4200)
			if(!QDELETED(src)) //not qdel'd
				warm = 0
				reagents.del_reagent("tricordrazine")
				name = "donk-pocket"


/obj/item/skull
	name = "skull"
	icon = 'modular/new_varadero/icons/obj/items/hunter/prey_items.dmi'
	unacidable = TRUE


/obj/item/skull/Initialize(mapload, ...)
	. = ..()
	if(!icon_state)
		return INITIALIZE_HINT_QDEL


/obj/item/skull/corroder
	name = "Corroder skull"
	desc = "Skull of an acidic xenomorph, a boiling menace."
	icon_state = "corroder_skull"


/obj/item/skull/warrior
	name = "Warrior skull"
	desc = "Skull of a strong xenomorph, a swift fighter."
	icon_state = "warrior_skull"


/obj/item/small_shards
	name = "small glass fragments"
	icon = 'modular/new_varadero/icons/obj/items/smoking/ashtray.dmi'
	w_class = SIZE_TINY
	icon_state = "ashtray_bork_gl"
	desc = "Sharp, jagged fragments of glass."


/obj/item/storage/box/guncase/mod88
	name = "\improper 88 Mod 4 Combat Pistol case"
	desc = "A gun case containing an 88 Mod 4 Combat Pistol."
	storage_slots = 8
	can_hold = list(/obj/item/attachable/flashlight, /obj/item/weapon/gun/pistol/mod88, /obj/item/ammo_magazine/pistol/mod88)


/obj/item/storage/box/guncase/mod88/fill_preset_inventory()
	new /obj/item/attachable/flashlight(src)
	new /obj/item/weapon/gun/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)
	new /obj/item/ammo_magazine/pistol/mod88(src)

//M44 Combat Revolver

/obj/item/storage/briefcase/inflatable/small
	w_class = SIZE_MEDIUM

/obj/item/tool/kitchen/utensil/knife/plastic
	name = "plastic knife"
	desc = "The bluntest of blades."
	icon_state = "pknife"
	item_icons = list(
		WEAR_L_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/weapons/melee/knives_lefthand.dmi',
		WEAR_R_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/weapons/melee/knives_righthand.dmi'
	)
	item_state = "pknife"
	sharp = IS_SHARP_ITEM_SIMPLE
	edge = FALSE





/obj/item/weapon/gun/flamer/m240
	name = "\improper M240A1 incinerator unit"
	desc = "M240A1 incinerator unit has proven to be one of the most effective weapons at clearing out soft-targets. This is a weapon to be feared and respected as it is quite deadly."


/obj/item/weapon/gun/flamer/m240/Initialize()
	. = ..()
	AddElement(/datum/element/corp_label/wy)


/obj/item/weapon/gun/pistol/highpower/tactical
	name = "\improper MK-44 SOCOM Automagnum"
	desc = "Originally designed as a replacement for the USCM's M44 combat revolver, it was rejected at the last minute by a committee, citing its need to be cocked after every loaded magazine to be too cumbersome and antiquated. The design has recently been purchased by the Henjin-Garcia company and sold to the Colonial Marshals and other various unscrupulous armed groups. This one has a sleek, dark design."
	current_mag = /obj/item/ammo_magazine/pistol/highpower/black
	icon_state = "highpower_tac"
	item_state = "highpower_tac"
	starting_attachment_types = list(/obj/item/attachable/suppressor, /obj/item/attachable/lasersight, /obj/item/attachable/reflex)
	flags_gun_features = GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_ONE_HAND_WIELDED|GUN_AMMO_COUNTER



//-------------------------------------------------------
//mod88 based off VP70 - Counterpart to M1911, offers burst and capacity ine exchange of low accuracy and damage.


/obj/item/weapon/gun/revolver/cmb
	name = "\improper Spearhead Autorevolver"
	desc = "An automatic revolver chambered in .357, often loaded with hollowpoint on spaceships to prevent hull damage. Commonly issued to Colonial Marshals."
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/guns_by_faction/colony/revolvers.dmi'
	icon_state = "spearhead"
	item_state = "spearhead"
	fire_sound = null
	fire_sounds = list('modular/new_varadero/sound/weapons/gun_cmb_1.ogg', 'modular/new_varadero/sound/weapons/gun_cmb_2.ogg')
	fire_rattle = 'modular/new_varadero/sound/weapons/gun_cmb_rattle.ogg'
	cylinder_click = list('modular/new_varadero/sound/weapons/handling/gun_cmb_click1.ogg', 'modular/new_varadero/sound/weapons/handling/gun_cmb_click2.ogg')
	current_mag = /obj/item/ammo_magazine/internal/revolver/cmb/hollowpoint
	force = 12
	attachable_allowed = list(
		/obj/item/attachable/suppressor, // Muzzle
		/obj/item/attachable/suppressor/sleek,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/extended_barrel/vented,
		/obj/item/attachable/heavy_barrel,
		/obj/item/attachable/compensator,
		/obj/item/attachable/reddot, // Rail
		/obj/item/attachable/reddot/small,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/scope/mini,
		/obj/item/attachable/gyro, // Under
		/obj/item/attachable/lasersight,
		/obj/item/attachable/flashlight/under_barrel,
	)


/obj/item/weapon/gun/revolver/cmb/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/corp_label/spearhead)


/obj/item/weapon/gun/revolver/cmb/click_empty(mob/user)
	if(user)
		to_chat(user, SPAN_WARNING(SPAN_BOLD("*click*")))
		playsound(user, pick('modular/new_varadero/sound/weapons/handling/gun_cmb_click1.ogg', 'modular/new_varadero/sound/weapons/handling/gun_cmb_click2.ogg'), 25, 1, 5) //5 tile range
	else
		playsound(src, pick('modular/new_varadero/sound/weapons/handling/gun_cmb_click1.ogg', 'modular/new_varadero/sound/weapons/handling/gun_cmb_click2.ogg'), 25, 1, 5)


/obj/item/weapon/gun/revolver/cmb/Fire(atom/target, mob/living/user, params, reflex = 0, dual_wield)
	playsound('modular/new_varadero/sound/weapons/gun_cmb_bass.ogg') // badass shooting bass
	return ..()


/obj/item/weapon/gun/revolver/cmb/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 29, "muzzle_y" = 19, "rail_x" = 11, "rail_y" = 23, "under_x" = 22, "under_y" = 16, "stock_x" = 20, "stock_y" = 18)


/obj/item/weapon/gun/revolver/cmb/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_6)
	accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_4
	accuracy_mult_unwielded = BASE_ACCURACY_MULT - HIT_ACCURACY_MULT_TIER_4
	scatter = SCATTER_AMOUNT_TIER_7
	scatter_unwielded = SCATTER_AMOUNT_TIER_5
	damage_mult = BASE_BULLET_DAMAGE_MULT + BULLET_DAMAGE_MULT_TIER_3
	recoil = RECOIL_AMOUNT_TIER_5
	recoil_unwielded = RECOIL_AMOUNT_TIER_3


/obj/item/weapon/gun/revolver/cmb/custom
	name = "\improper Spearhead custom autorevolver"
	desc = "An automatic revolver chambered in .357, custom made of darker metal and with a wooden handle, clearly made for a person with taste in mind."
	icon_state = "black_spearhead"
	item_state = "black_spearhead"
	current_mag = /obj/item/ammo_magazine/internal/revolver/cmb
	flags_gun_features = GUN_ANTIQUE|GUN_ONE_HAND_WIELDED|GUN_CAN_POINTBLANK|GUN_INTERNAL_MAG|GUN_TRICKSTER


/obj/item/weapon/gun/revolver/cmb/custom/tactical
	starting_attachment_types = list(/obj/item/attachable/extended_barrel, /obj/item/attachable/lasersight, /obj/item/attachable/reflex)

/obj/structure/bed/medevac_stretcher/prop
	var/prop = TRUE
	prop = TRUE
	foldabletype = null
	stretcher_activated = TRUE


/obj/structure/closet/secure_closet/freezer/fridge/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	storage_capacity = 100


/obj/structure/closet/yautja
	name = "alien closet"
	desc = "A suspicious dark metal alien closet, what horrors can be stored inside?"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	storage_capacity = 100


/obj/structure/closet/yautja/big
	icon = 'modular/new_varadero/icons/obj/structures/props/hunter/32x32_hunter_props.dmi'
	storage_capacity = 100

/obj/structure/fence/overgrown
	name = "overgrown fence"
	desc = "A large metal mesh strewn between two poles, tangled with vines and creeping growth. Still separates areas, but nature is reclaiming it."
	icon = 'modular/new_varadero/icons/obj/structures/props/fences/overgrown_fence.dmi'


/obj/structure/fence/slim/warning
	name = "fence"
	desc = "A large metal mesh strewn between two poles. Intended as a cheap way to separate areas, while allowing one to see through it."
	icon = 'modular/new_varadero/icons/obj/structures/props/fences/electric_fence_alt.dmi'


/obj/structure/fence/slim/warning/door
	name = "fence door"
	desc = "A sturdy chainlink door set between two metal poles. A cheap way to section off areas while still allowing visibility through it."
	icon_state = "door_closed"
	door = TRUE
	forms_junctions = FALSE
	icon = 'modular/new_varadero/icons/obj/structures/props/fences/electric_fence_alt_door.dmi'


/obj/structure/largecrate/supply/supplies/mre/twe
	name = "\improper TWE ORP rations crate (x60)"
	desc = "A supply crate containing sixty TWE ORP ration packets."
	supplies = list(/obj/item/ammo_box/magazine/misc/mre/twe = 5)


/obj/structure/machinery/autolathe/armylathe/partial
	stored_material =  list("metal" = 56250, "plastic" = 20000) //15 metal and 10 plastic sheets


/obj/structure/machinery/chem_dispenser/soda/beer/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	breakable = FALSE


/obj/structure/machinery/chem_dispenser/yauja

	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	breakable = FALSE


/obj/structure/machinery/chem_master/yautja
	name = "chemical distributor"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	breakable = FALSE


/obj/structure/machinery/computer/objective
	var/is_objective
	name = "data terminal"
	var/label = ""
	desc = "A computer data terminal with an incomprehensible label."
	var/uploading = 0
	icon_state = "medlaptop"
	unslashable = TRUE
	unacidable = TRUE
	explo_proof = TRUE
	is_objective = TRUE
	var/datum/cm_objective/retrieve_data/terminal/objective


/obj/structure/machinery/computer/objective/Initialize()
	. = ..()
	label = "[pick(GLOB.greek_letters)]-[rand(100,999)]"
	name = "data terminal [label]"
	objective = new /datum/cm_objective/retrieve_data/terminal(src)

///Disabled explosions due to issues with the Objectives UI should it be destroyed.

/obj/structure/machinery/computer/objective/ex_act(severity)
	return


/obj/structure/machinery/computer/objective/Destroy()
	objective?.terminal = null
	qdel(objective)
	objective = null
	return ..()


/obj/structure/machinery/computer/objective/attack_hand(mob/living/user)
	if (!check_if_usable(user))
		return

	if(input(user,"Enter the password","Password","") != objective.decryption_password)
		to_chat(user, SPAN_WARNING("The terminal rejects the password."))
		return

	// Check if the terminal became unusable since we started entering the password.
	if (!check_if_usable(user))
		return

	uploading = 1
	objective.activate()
	to_chat(user, SPAN_NOTICE("You start uploading the data."))
	user.count_niche_stat(STATISTICS_NICHE_UPLOAD)


/obj/structure/machinery/computer/objective/proc/check_if_usable(mob/living/user)
	if(!powered())
		to_chat(user, SPAN_WARNING("This terminal has no power!"))
		return
	if(!SSvaradero_objectives.comms.state == OBJECTIVE_COMPLETE)
		to_chat(user, SPAN_WARNING("The terminal flashes a network connection error."))
		return
	if(objective.state == OBJECTIVE_COMPLETE)
		to_chat(user, SPAN_WARNING("There's a message on the screen that the data upload finished successfully."))
		return
	if(uploading)
		to_chat(user, SPAN_WARNING("Looks like the terminal is already uploading, better make sure nothing interupts it!"))
		return

	return TRUE

// --------------------------------------------
// *** Upload data from an inserted disk ***
// --------------------------------------------

/obj/structure/machinery/cryopod/joe/seegson // joe storage closets
	icon = 'modular/new_varadero/icons/obj/structures/machinery/working_joe_storage.dmi'
	icon_state = "working_joe_storage_empty"
	unslashable = TRUE
	unacidable = TRUE
	explo_proof = TRUE


/obj/structure/machinery/cryopod/joe/seegson/go_in_cryopod(mob/mob, silent = FALSE)
	if(!isworkingjoe(mob))
		to_chat(mob, SPAN_NOTICE("This isn't for you!"))
		return
	if(occupant)
		return
	mob.forceMove(src)
	occupant = mob
	icon_state = "working_joe_storage_bluebag[rand(1,2)]"
	set_light(2)
	time_entered = world.time
	start_processing()

	if(!silent)
		if(mob.client)
			to_chat(mob, SPAN_BOLDNOTICE("If you log out or close your client now, your character will permanently removed from the round in 10 minutes. If you ghost, timer will be decreased to 2 minutes."))
			if(!should_block_game_interaction(src)) // Set their queue time now because the client has to actually leave to despawn and at that point the client is lost
				mob.client.player_details.larva_queue_time = max(mob.client.player_details.larva_queue_time, world.time)
		var/area/location = get_area(src)
		if(mob.job != GET_MAPPED_ROLE(JOB_SQUAD_MARINE))
			message_admins("[key_name_admin(mob)], [mob.job], has entered \a [src] at [location] after playing for [duration2text(world.time - mob.life_time_start)].")
		playsound(src, 'modular/new_varadero/sound/items/zip.ogg', 30)
	silent_exit = silent


/obj/structure/machinery/cryopod/joe/seegson/go_out()
	if(!occupant)
		return
	occupant.forceMove(get_turf(src))
	occupant = null
	stop_processing()
	icon_state = "working_joe_storage_bluebag_empty"
	set_light(0)
	playsound(src, 'modular/new_varadero/sound/items/zip.ogg', 30)
	SEND_SIGNAL(src, COMSIG_CRYOPOD_GO_OUT)


/obj/structure/machinery/cryopod/joe/seegson/alt
	icon_state = "working_joe_storage_empty_alt"
	unslashable = TRUE
	unacidable = TRUE


/obj/structure/machinery/cryopod/joe/seegson/alt/go_in_cryopod(mob/mob, silent = FALSE)
	if(!isworkingjoe(mob))
		to_chat(mob, SPAN_NOTICE("This isn't for you!"))
		return
	if(occupant)
		return
	mob.forceMove(src)
	occupant = mob
	icon_state = "working_joe_storage_bluebag[rand(1,2)]_alt"
	set_light(2)
	time_entered = world.time
	start_processing()

	if(!silent)
		if(mob.client)
			to_chat(mob, SPAN_BOLDNOTICE("If you log out or close your client now, your character will permanently removed from the round in 10 minutes. If you ghost, timer will be decreased to 2 minutes."))
			if(!should_block_game_interaction(src)) // Set their queue time now because the client has to actually leave to despawn and at that point the client is lost
				mob.client.player_details.larva_queue_time = max(mob.client.player_details.larva_queue_time, world.time)
		var/area/location = get_area(src)
		if(mob.job != GET_MAPPED_ROLE(JOB_SQUAD_MARINE))
			message_admins("[key_name_admin(mob)], [mob.job], has entered \a [src] at [location] after playing for [duration2text(world.time - mob.life_time_start)].")
		playsound(src, 'modular/new_varadero/sound/items/zip.ogg', 30)
	silent_exit = silent


/obj/structure/machinery/cryopod/joe/seegson/alt/go_out()
	if(!occupant)
		return
	occupant.forceMove(get_turf(src))
	occupant = null
	stop_processing()
	icon_state = "working_joe_storage_bluebag_empty_alt"
	set_light(0)
	playsound(src, 'modular/new_varadero/sound/items/zip.ogg', 30)
	SEND_SIGNAL(src, COMSIG_CRYOPOD_GO_OUT)


/obj/structure/machinery/defenses/sentry/premade/lowammo/dumb
	name = "modified UA-577 Gauss Turret"
	desc = "A deployable, semi-automated turret with AI targeting capabilities. Armed with an M30 Autocannon and a high-capacity drum magazine. This one's IFF system has been disabled, and it will open fire on any targets within range."
	faction_group = null
	ammo = new /obj/item/ammo_magazine/sentry/premade/lowammo/dumb


/obj/structure/machinery/door/poddoor/shutters/almayer/red
	icon_state = "shutterred1"
	base_icon_state = "shutterred"


/obj/structure/machinery/door/poddoor/shutters/almayer/red/open
	density = FALSE


/obj/structure/machinery/door/poddoor/yautja
	name = "Yautja Shutter"
	desc = "A heavily reinforced metal-alloy door, designed to be virtually indestructible—nothing can penetrate its defenses."
	icon = 'modular/new_varadero/icons/obj/structures/doors/hunter/hunter_shutter.dmi'
	icon_state = "hdoor1"
	base_icon_state = "hdoor"
	unslashable = TRUE
	emp_proof = TRUE
	openspeed = 6


/obj/structure/machinery/door/poddoor/yautja/open
	density = FALSE


/obj/structure/machinery/gibber/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/juicer/yautja
	name = "Gibs Juicer"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/machinery/landinglight/delayone
	parent_type = /obj/structure/machinery/landinglight/varadero
	icon_state = "landingstripe1"
	icon_on = "landingstripe1_on"


/obj/structure/machinery/landinglight/delaythree
	parent_type = /obj/structure/machinery/landinglight/varadero
	icon_state = "landingstripe3"
	icon_on = "landingstripe3_on"


/obj/structure/machinery/landinglight/delaytwo
	parent_type = /obj/structure/machinery/landinglight/varadero
	icon_state = "landingstripe2"
	icon_on = "landingstripe2_on"


/obj/structure/machinery/microwave/yautja
	name = "alien microwave"
	desc = "Dark alloy sinister machine that heats up cold food."
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'

/obj/structure/machinery/portable_atmospherics/canister/oxygen/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/machinery/portable_atmospherics/hydroponics/yautja
	icon_state = "yautja_tray"

/obj/structure/machinery/power/apc/fully_broken/no_cell/east
	pixel_x = 30
	dir = 4


/obj/structure/machinery/power/power_generator
	name = "power generator"
	desc = "A machine that generates power."
	power_machine = TRUE

	//5,000W is our power output
	var/power_gen = 5000
	var/obj/structure/machinery/power/apc/apc_in_area = null //apc to power
	///% of power produced
	var/power_gen_percent = 0


/obj/structure/machinery/power/power_generator/connect_to_network()
	. = ..()
	if(!anchored || !current_area)
		return .

	apc_in_area = current_area.get_apc()
	if(apc_in_area && LAZYFIND(apc_in_area.connected_power_sources, src) == 0)
		LAZYADD(apc_in_area.connected_power_sources, src)


/obj/structure/machinery/power/power_generator/disconnect_from_network()
	. = ..()
	if(apc_in_area)
		LAZYREMOVE(apc_in_area.connected_power_sources, src)
		apc_in_area = null


/obj/structure/machinery/power/power_generator/add_avail(amount)
	if(apc_in_area)
		if(apc_in_area.area != current_area)
			LAZYREMOVE(apc_in_area.connected_power_sources, src)
			apc_in_area = null
		else if(current_area.requires_power)
			return // In the off chance somehow theres an APC where power isn't required it wouldn't handle gens
	else
		apc_in_area = current_area.get_apc()
		if(apc_in_area)
			if(LAZYFIND(apc_in_area.connected_power_sources, src) == 0)
				LAZYADD(apc_in_area.connected_power_sources, src)
			return

	..(amount)


/obj/structure/machinery/power/power_generator/proc/HasFuel() //Placeholder for fuel check.
	return 1


/obj/structure/machinery/power/power_generator/proc/UseFuel() //Placeholder for fuel use.
	return


/obj/structure/machinery/power/power_generator/proc/DropFuel()
	return


/obj/structure/machinery/power/power_generator/proc/handleInactive()
	return

/obj/structure/machinery/power/power_generator/port_gen
	name = "Placeholder Generator" //seriously, don't use this. It can't be anchored without VV magic.
	desc = "A portable generator for emergency backup power."
	icon = 'modular/new_varadero/icons/obj/structures/machinery/power.dmi'
	icon_state = "portgen0"
	density = TRUE
	anchored = FALSE
// directwired = 0
	use_power = USE_POWER_NONE
	unslashable = FALSE
	power_gen = 5000
	power_gen_percent = 100
	is_on = FALSE

	var/open = 0
	var/recent_fault = 0
	var/datum/looping_sound/generator/soundloop


/obj/structure/machinery/power/power_generator/port_gen/Initialize()
	. = ..()
	soundloop = new(src)


/obj/structure/machinery/power/power_generator/port_gen/Destroy()
	QDEL_NULL(soundloop)
	return ..()


/obj/structure/machinery/power/power_generator/port_gen/process()
	if(is_on && HasFuel() && !crit_fail && anchored && (powernet || apc_in_area))
		add_avail(power_gen * power_gen_percent / 100)
		UseFuel()
		src.updateDialog()

	else
		is_on = 0
		stop_processing()
		icon_state = initial(icon_state)
		handleInactive()


/obj/structure/machinery/power/power_generator/port_gen/attack_hand(mob/user as mob)
	if(..())
		return
	if(!anchored)
		return


/obj/structure/machinery/power/power_generator/port_gen/proc/TogglePower()
	if(is_on)
		is_on = FALSE
		stop_processing()
		icon_state = initial(icon_state)
		soundloop.stop()
	else if(HasFuel())
		is_on = TRUE
		start_processing()
		soundloop.start()


/obj/structure/machinery/power/power_generator/port_gen/get_examine_text(mob/user)
	. = ..()
	if(is_on)
		. += SPAN_NOTICE("The generator is on.")
	else
		. += SPAN_NOTICE("The generator is off.")


/obj/structure/machinery/power/power_generator/port_gen/attack_alien(mob/living/carbon/xenomorph/attacking_xeno)
	if(!is_on && !anchored)
		return ..()

	if(attacking_xeno.mob_size < MOB_SIZE_XENO)
		to_chat(attacking_xeno, SPAN_XENOWARNING("You're too small to do any significant damage to affect this!"))
		return XENO_NO_DELAY_ACTION

	attacking_xeno.animation_attack_on(src)
	attacking_xeno.visible_message(SPAN_DANGER("[attacking_xeno] slashes [src]!"), SPAN_DANGER("You slash [src]!"))
	playsound(attacking_xeno, pick('modular/new_varadero/sound/effects/metalhit.ogg', 'modular/new_varadero/sound/weapons/alien_claw_metal1.ogg', 'modular/new_varadero/sound/weapons/alien_claw_metal2.ogg', 'modular/new_varadero/sound/weapons/alien_claw_metal3.ogg'), 25, 1)

	if(is_on)
		is_on = FALSE
		stop_processing()
		icon_state = initial(icon_state)
		visible_message(SPAN_NOTICE("[src] sputters to a stop!"))
		return XENO_NONCOMBAT_ACTION

	if(anchored)
		anchored = FALSE
		visible_message(SPAN_NOTICE("[src]'s bolts are dislodged!"))
		return XENO_NONCOMBAT_ACTION


/obj/structure/machinery/power/power_generator/port_gen/handle_tail_stab(mob/living/carbon/xenomorph/xeno, blunt_stab)
	return TAILSTAB_COOLDOWN_NONE

//A power generator that runs on solid plasma sheets.

/obj/structure/machinery/power/power_generator/port_gen/pacman
	name = "P.A.C.M.A.N.-type Portable Generator"
	var/sheets = 0
	var/max_sheets = 100
	var/sheet_name = ""
	var/sheet_path = /obj/item/stack/sheet/mineral/phoron
	var/board_path = /obj/item/circuitboard/machine/pacman
	var/sheet_left = 0 // How much is left of the sheet
	var/time_per_sheet = 70
	var/heat = 0


/obj/structure/machinery/power/power_generator/port_gen/pacman/Initialize()
	. = ..()
	if(anchored)
		connect_to_network()

	QDEL_NULL_LIST(component_parts)
	LAZYADD(component_parts, new /obj/item/stock_parts/matter_bin(src))
	LAZYADD(component_parts, new /obj/item/stock_parts/micro_laser(src))
	LAZYADD(component_parts, new /obj/item/stack/cable_coil(src))
	LAZYADD(component_parts, new /obj/item/stack/cable_coil(src))
	LAZYADD(component_parts, new /obj/item/stock_parts/capacitor(src))
	LAZYADD(component_parts, new board_path(src))
	var/obj/sheet = new sheet_path(null)
	sheet_name = sheet.name
	RefreshParts()


/obj/structure/machinery/power/power_generator/port_gen/pacman/Destroy()
	DropFuel()
	. = ..()


/obj/structure/machinery/power/power_generator/port_gen/pacman/RefreshParts()
	var/temp_rating = 0
	var/temp_reliability = 0
	for(var/obj/item/stock_parts/SP in component_parts)
		if(istype(SP, /obj/item/stock_parts/matter_bin))
			max_sheets = SP.rating * SP.rating * 50
		else if(istype(SP, /obj/item/stock_parts/micro_laser) || istype(SP, /obj/item/stock_parts/capacitor))
			temp_rating += SP.rating
	for(var/obj/item/CP in component_parts)
		temp_reliability += CP.reliability
	reliability = min(floor(temp_reliability / 4), 100)
	power_gen = floor(initial(power_gen) * (max(2, temp_rating) / 2))


/obj/structure/machinery/power/power_generator/port_gen/pacman/get_examine_text(mob/user)
	. = ..()
	. += SPAN_NOTICE(" The generator has [sheets] units of [sheet_name] fuel left, producing [power_gen] per cycle.")
	if(crit_fail) . += SPAN_DANGER("The generator seems to have broken down.")


/obj/structure/machinery/power/power_generator/port_gen/pacman/HasFuel()
	if(power_gen_percent != 0 && sheets >= 1 / (time_per_sheet / (power_gen_percent / 100)) - sheet_left)
		return 1
	return 0


/obj/structure/machinery/power/power_generator/port_gen/pacman/DropFuel()
	if(sheets)
		var/fail_safe = 0
		while(sheets > 0 && fail_safe < 100)
			fail_safe++
			var/obj/item/stack/sheet/S = new sheet_path(loc)
			var/amount = min(sheets, S.max_amount)
			S.amount = amount
			sheets -= amount


/obj/structure/machinery/power/power_generator/port_gen/pacman/UseFuel()
	if(power_gen_percent == 0) // 0 division is a bad thing (no)
		is_on = FALSE
		return

	var/needed_sheets = 1 / (time_per_sheet / (power_gen_percent / 100))
	var/temp = min(needed_sheets, sheet_left)
	needed_sheets -= temp
	sheet_left -= temp
	sheets -= floor(needed_sheets)
	needed_sheets -= floor(needed_sheets)
	if (sheet_left <= 0 && sheets > 0)
		sheet_left = 1 - needed_sheets
		sheets--

	var/lower_limit = 56 + (power_gen_percent / 100) * 10
	var/upper_limit = 76 + (power_gen_percent / 100) * 10
	var/bias = 0
	if ((power_gen_percent / 100) > 4)
		upper_limit = 400
		bias = (power_gen_percent / 100) * 3
	if (heat < lower_limit)
		heat += 3
	else
		heat += rand(-7 + bias, 7 + bias)
		if (heat < lower_limit)
			heat = lower_limit
		if (heat > upper_limit)
			heat = upper_limit

	if (heat > 300)
		overheat()
		qdel(src)
	return


/obj/structure/machinery/power/power_generator/port_gen/pacman/handleInactive()
	if (heat > 0)
		heat = max(heat - 2, 0)
		src.updateDialog()


/obj/structure/machinery/power/power_generator/port_gen/pacman/proc/overheat()
	explosion(src.loc, 2, 5, 2, -1)


/obj/structure/machinery/power/power_generator/port_gen/pacman/attackby(obj/item/O as obj, mob/user as mob)
	if(istype(O, sheet_path))
		var/obj/item/stack/addstack = O
		var/amount = min((max_sheets - sheets), addstack.amount)
		if(amount < 1)
			to_chat(user, SPAN_NOTICE("The [src.name] is full!"))
			return
		to_chat(user, SPAN_NOTICE("You add [amount] sheets to the [src.name]."))
		sheets += amount
		addstack.use(amount)
		updateUsrDialog()
		return
	else if(!is_on)

		if(HAS_TRAIT(O, TRAIT_TOOL_WRENCH))

			if(!anchored)
				connect_to_network()
				to_chat(user, SPAN_NOTICE("You secure the generator to the floor."))
			else
				disconnect_from_network()
				to_chat(user, SPAN_NOTICE("You unsecure the generator from the floor."))

			playsound(src.loc, 'modular/new_varadero/sound/items/Deconstruct.ogg', 25, 1)
			anchored = !anchored

		else if(HAS_TRAIT(O, TRAIT_TOOL_SCREWDRIVER))
			open = !open
			playsound(src.loc, 'modular/new_varadero/sound/items/Screwdriver.ogg', 25, 1)
			if(open)
				to_chat(user, SPAN_NOTICE("You open the access panel."))
			else
				to_chat(user, SPAN_NOTICE("You close the access panel."))
		else if(HAS_TRAIT(O, TRAIT_TOOL_CROWBAR) && open)
			var/obj/structure/machinery/constructable_frame/new_frame = new /obj/structure/machinery/constructable_frame(src.loc)
			for(var/obj/item/I in component_parts)
				if(I.reliability < 100)
					I.crit_fail = 1
				I.forceMove(src.loc)
			while ( sheets > 0 )
				var/obj/item/stack/sheet/G = new sheet_path(src.loc)

				if ( sheets > 50 )
					G.amount = 50
				else
					G.amount = sheets

				sheets -= G.amount

			new_frame.state = CONSTRUCTION_STATE_PROGRESS
			new_frame.update_icon()
			qdel(src)


/obj/structure/machinery/power/power_generator/port_gen/pacman/attack_hand(mob/user as mob)
	..()
	if (!anchored)
		return

	tgui_interact(user)


/obj/structure/machinery/power/power_generator/port_gen/pacman/attack_remote(mob/user as mob)
	tgui_interact(user)


/obj/structure/machinery/power/power_generator/port_gen/pacman/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "port_gen", name)
		ui.open()


/obj/structure/machinery/power/power_generator/port_gen/pacman/ui_data()
	var/data = list(
		"is_on" = is_on,
		"sheet_name" = capitalize(sheet_name),
		"sheets" = sheets,
		"stack_percent" = round(sheet_left * 100, 0.1),

		"anchored" = anchored,
		"connected" = (powernet == null ? 0 : 1),
		"ready_to_boot" = anchored && HasFuel(),
		"power_generated" = display_power(power_gen),
		"power_output" = display_power(power_gen * (power_gen_percent / 100)),
		"power_available" = (powernet == null ? 0 : display_power(avail())),
		"heat" = heat
	)
	. = data


/obj/structure/machinery/power/power_generator/port_gen/pacman/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()

	if(.)
		return
	switch(action)
		if("toggle_power")
			TogglePower()
			. = TRUE

		if("eject")
			if(!is_on)
				DropFuel()
				. = TRUE

		if("lower_power")
			if (power_gen_percent > 100)
				power_gen_percent -= 100
				. = TRUE

		if("higher_power")
			if (power_gen_percent < 400)
				power_gen_percent += 100
				. = TRUE


/obj/structure/machinery/power/power_generator/port_gen/pacman/inoperable(additional_flags)
	return (stat & (BROKEN|additional_flags)) //Removes NOPOWER check since its a goddam generator and doesn't need power


/obj/structure/machinery/power/power_generator/port_gen/pacman/mrs
	name = "M.R.S.P.A.C.M.A.N.-type Portable Generator"
	icon_state = "portgen2"
	sheet_path = /obj/item/stack/sheet/mineral/tritium
	power_gen = 40000
	time_per_sheet = 150
	board_path = /obj/item/circuitboard/machine/pacman/mrs


/obj/structure/machinery/power/power_generator/port_gen/pacman/mrs/overheat()
	explosion(src.loc, 4, 4, 4, -1)

/obj/structure/machinery/power/power_generator/reactor
	name = "\improper S-52 fusion reactor"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/fusion_eng.dmi'
	icon_state = "off"
	desc = "A Westingland S-52 Fusion Reactor."
	directwired = FALSE  //Requires a cable directly underneath
	unslashable = TRUE
	unacidable = TRUE
	anchored = TRUE
	density = TRUE
	throwpass = FALSE
	power_gen = 50000 //50,000W

	///Whether the reactor is on the ship
	var/is_ship_reactor = FALSE
	///Whether the reactor is guaranteed to be fully repaired
	var/is_reserved_level = FALSE
	///If the generator is overloaded
	var/overloaded = FALSE //Only possible during hijack once fuel is at 100%

	///How damaged the reactor is
	var/buildstate = BUILDSTATE_FUNCTIONAL

	///Original fail rate of the reactor
	var/original_fail_rate = 0
	///% chance of the reactor failing every check_failure
	var/fail_rate = 0
	///How often the reactor checks if it can fail
	var/fail_check_ticks = REACTOR_FAIL_CHECK_TICKS
	///How many ticks since last fail check
	var/cur_tick = 0 //Tick updater

	///All icon states split by power_gen_percent
	var/list/power_percent_states = list(10, 25, 50, 75, 100) //Easier to add more icon states to one without also adding them to the other

	///Whether the reactor requires a fusion cell
	var/require_fusion_cell = TRUE
	///The reactors fuel cell, fail rate increases if empty
	var/obj/item/fuel_cell/fusion_cell


/obj/structure/machinery/power/power_generator/reactor/Initialize(mapload, ...)
	. = ..()
	if(is_mainship_level(z)) //Only ship reactors can overload
		is_ship_reactor = TRUE

	if(!buildstate && is_ground_level(z)) //Colony reactors start damaged
		switch(rand(1, 6))
			if(1 to 3) //50%
				buildstate = BUILDSTATE_DAMAGE_WELD
			if(4 to 5) //34%
				buildstate = BUILDSTATE_DAMAGE_WIRE
			if(6) //16%
				buildstate = BUILDSTATE_DAMAGE_WRENCH

	if(!buildstate && is_reserved_level(z))
		buildstate = BUILDSTATE_FUNCTIONAL

	if(require_fusion_cell) //Set up fuel cell if needed
		fusion_cell = new /obj/item/fuel_cell/used(src)
		fusion_cell.fuel_amount = fusion_cell.max_fuel_amount

	fail_rate = original_fail_rate
	update_icon()

	if(is_on)
		start_processing()

	return INITIALIZE_HINT_ROUNDSTART


/obj/structure/machinery/power/power_generator/reactor/LateInitialize() //Need to wait for powernets to start existing first
	. = ..()

	if(QDELETED(src))
		return
	if(powernet)
		return

	if(!connect_to_network()) //Make sure its connected to a powernet
		CRASH("[src] has failed to connect to a power network. Check that it has been mapped correctly.")


/obj/structure/machinery/power/power_generator/reactor/Destroy()
	QDEL_NULL(fusion_cell)
	return ..()


/obj/structure/machinery/power/power_generator/reactor/get_examine_text(mob/user)
	. = ..()

	if(!is_on)
		. += SPAN_INFO("It is offline.")

	if(!ishuman(user))
		return
	if(is_on)
		. += SPAN_INFO("The power gauge reads: [power_gen_percent]%")

	switch(buildstate)
		if(BUILDSTATE_DAMAGE_WELD)
			. += SPAN_INFO(SPAN_BOLD("Use a blowtorch to repair it."))
		if(BUILDSTATE_DAMAGE_WIRE)
			. += SPAN_INFO(SPAN_BOLD("Use wirecutters to repair it."))
		if(BUILDSTATE_DAMAGE_WRENCH)
			. += SPAN_INFO(SPAN_BOLD("Use a wrench to repair it."))

	if(buildstate || require_fusion_cell && !HasFuel())
		if(is_on)
			. += SPAN_INFO("The emergency shutdown button is visible.")
		else
			. += SPAN_INFO("The emergency start lever is visible.")

	if(!fusion_cell)
		. += SPAN_INFO("There is no fuel cell in it.")
	else
		switch(fusion_cell.get_fuel_percent())
			if(-INFINITY to 0)
				. += SPAN_INFO("[fusion_cell] is empty.")
			if(1 to 9)
				. += SPAN_INFO("[fusion_cell] is critically low.")
			if(10 to 24)
				. += SPAN_INFO("[fusion_cell] is low.")
			if(25 to 49)
				. += SPAN_INFO("[fusion_cell] is less than half full.")
			if(50 to 74)
				. += SPAN_INFO("[fusion_cell] is over half full.")
			if(75 to 99)
				. += SPAN_INFO("[fusion_cell] is nearly full.")
			if(99 to INFINITY)
				. += SPAN_INFO("[fusion_cell] is full.")

	if(is_ship_reactor && SShijack.sd_unlocked)
		if(overloaded)
			. += SPAN_INFO("It is overloaded.")
			return
		if(skillcheck(user, SKILL_ENGINEER, SKILL_ENGINEER_TRAINED))
			. += SPAN_INFO("You could overload its safeties with a multitool.")


/obj/structure/machinery/power/power_generator/reactor/power_change()
	. = ..()
	if(overloaded)
		set_overloading(FALSE)
		visible_message(SPAN_NOTICE("[src]'s overload suddenly ceases as primary power is lost."))


/obj/structure/machinery/power/power_generator/reactor/HasFuel()
	return fusion_cell && fusion_cell.fuel_amount > 0


/obj/structure/machinery/power/power_generator/reactor/process()
	if(!is_on) //if off, turn off
		start_functioning(FALSE)
		return

	if(buildstate)
		if(require_fusion_cell) //if broken and fuel cell, lose fuel
			if(fusion_cell && fusion_cell.fuel_amount)
				fusion_cell.modify_fuel(rand(-5, -20))
				visible_message(SPAN_DANGER("[src] hisses as fuel starts to pool around it."))
		else //Otherwise just start to break down faster
			visible_message(SPAN_DANGER("[src] sparks and seizes."))
			fail_rate += 2.5

	if(require_fusion_cell && !HasFuel()) //empty fuel
		if(prob(20))
			visible_message(SPAN_DANGER("[src] flashes that the fuel cell is [fusion_cell ? "empty" : "missing"] as the engine seizes."))
		fail_rate += 2.5

	if(overloaded && prob(1)) // up to 18 generators at 1% every 3.5 seconds means that every ~21 seconds or so, one generator will make noise assuming all are overloaded
		if(prob(50))
			visible_message(SPAN_NOTICE("[src] loudly hums."))
			playsound(src, 'modular/new_varadero/sound/machines/resource_node/node_idle.ogg', 60, TRUE)
		else
			visible_message(SPAN_NOTICE("[src] makes a worrying hiss."))
			playsound(src, 'modular/new_varadero/sound/machines/hiss.ogg', 60, TRUE)

	if(power_gen_percent < 100)
		power_gen_percent = min(power_gen_percent + 1, 100)

	add_avail(power_gen * (power_gen_percent / 100))
	check_failure(buildstate > BUILDSTATE_DAMAGE_WIRE || require_fusion_cell && !HasFuel())
	update_icon()


/obj/structure/machinery/power/power_generator/reactor/proc/check_failure(damaged_reactor = FALSE)
	if(cur_tick < fail_check_ticks) //Nope, not time for it yet
		cur_tick++
		if(damaged_reactor)
			cur_tick += fail_check_ticks/5 //fail much faster if damaged
		return
	cur_tick = 0 //reset the timer

	fail_rate = clamp(fail_rate, 0, 100)
	if(!prob(fail_rate)) //Oh snap, we failed! Shut it down!
		return

	visible_message(SPAN_DANGER("[src] seizes and breaks down."))
	if(buildstate >= BUILDSTATE_DAMAGE_WELD)
		start_functioning(FALSE)
	buildstate = clamp(buildstate + 1, BUILDSTATE_FUNCTIONAL, BUILDSTATE_DAMAGE_WELD)


/obj/structure/machinery/power/power_generator/reactor/attack_hand(mob/user)
	. = TRUE
	if(overloaded)
		to_chat(user, SPAN_DANGER("[src] is not responding to your attempt to shut the reactor down."))
		return FALSE
	add_fingerprint(user)

	if(buildstate || require_fusion_cell && !HasFuel())
		if(is_on)
			to_chat(user, SPAN_NOTICE("You press [src]'s emergency shutdown button."))
			visible_message(SPAN_NOTICE("[user] presses [src]'s emergency shutdown button."))
			start_functioning(FALSE)
			return

		visible_message(SPAN_NOTICE("[user] starts to hold [src]'s emergency start lever."))
		if(!do_after(user, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD, src))
			to_chat(user, SPAN_NOTICE("You let go of the emergency start lever."))
			return FALSE
		start_functioning(TRUE)
		return

	if(is_on)
		visible_message(SPAN_WARNING("[src] beeps softly and stops humming as [user] shuts off the generator."))
		start_functioning(FALSE)
		return

	visible_message(SPAN_NOTICE("[src] beeps loudly as [user] starts the reactor."))
	start_functioning(TRUE)


/obj/structure/machinery/power/power_generator/reactor/attack_alien(mob/living/carbon/xenomorph/xeno)
	. = XENO_NONCOMBAT_ACTION
	if(buildstate >= BUILDSTATE_DAMAGE_WELD)
		to_chat(xeno, SPAN_WARNING("You see no reason to attack [src]."))
		return

	if(xeno.action_busy)
		to_chat(xeno, SPAN_WARNING("You cannot damage [src] while doing something else."))
		return

	if(overloaded)
		xeno.animation_attack_on(src)
		playsound(src, 'modular/new_varadero/sound/effects/metalhit.ogg', 25, 1)
		xeno.visible_message(SPAN_DANGER("[xeno] [xeno.slashes_verb] [src], stopping its overload process!"),
		SPAN_DANGER("You [xeno.slash_verb] [src], stopping its overload process!"), null, 5, CHAT_TYPE_XENO_COMBAT)
		set_overloading(FALSE)
		return

	var/looping = FALSE
	while(buildstate < BUILDSTATE_DAMAGE_WELD)
		to_chat(xeno, SPAN_NOTICE("You [looping ? "continue damaging" : "start to damage"] [src]."))
		if(!do_after(xeno, 10 SECONDS, INTERRUPT_ALL, BUSY_ICON_HOSTILE, src, numticks = 20))
			to_chat(xeno, SPAN_DANGER("You stop damaging [src]."))
			break
		xeno.animation_attack_on(src)
		playsound(src, 'modular/new_varadero/sound/effects/metalhit.ogg', 25, 1)
		xeno.visible_message(SPAN_DANGER("[xeno] [xeno.slashes_verb] [src], [is_on ? "disabling" : "damaging"] it!"))
		switch(buildstate)
			if(BUILDSTATE_FUNCTIONAL)
				visible_message(SPAN_DANGER("[src] starts to fall apart!"))
			if(BUILDSTATE_DAMAGE_WRENCH)
				visible_message(SPAN_DANGER("[src] sparks as wires fall out!"))
			if(BUILDSTATE_DAMAGE_WIRE)
				visible_message(SPAN_DANGER("[src] gets torn apart!"))
		buildstate = clamp(buildstate + 1, BUILDSTATE_FUNCTIONAL, BUILDSTATE_DAMAGE_WELD)
		update_icon()
		looping = TRUE


/obj/structure/machinery/power/power_generator/reactor/handle_tail_stab(mob/living/carbon/xenomorph/xeno, blunt_stab)
	return TAILSTAB_COOLDOWN_NONE


/obj/structure/machinery/power/power_generator/reactor/attackby(obj/item/attacking_item, mob/user)
	//Fuel Cells
	if(user.action_busy)
		return

	if(istype(attacking_item, /obj/item/fuel_cell))
		var/obj/item/fuel_cell/cell = attacking_item
		if(fusion_cell)
			to_chat(user, SPAN_WARNING("[src] already has [fusion_cell]. Before you can replace it with [cell] you need to remove it with a crowbar."))
			return

		to_chat(user, SPAN_NOTICE("You start inserting [cell] into [src]."))
		if(!do_after(user, 10 SECONDS * user.get_skill_duration_multiplier(SKILL_ENGINEER), INTERRUPT_ALL, BUSY_ICON_BUILD, src))
			return

		if(!user.drop_inv_item_to_loc(cell, src))
			to_chat(user, SPAN_NOTICE("You fail to insert [cell] into [src]."))
			return
		to_chat(user, SPAN_NOTICE("You insert [cell] into [src]."))
		fusion_cell = cell
		update_icon()
		if(cell.new_cell)
			fail_rate = original_fail_rate
			cell.new_cell = FALSE
		return

	if(HAS_TRAIT(attacking_item, TRAIT_TOOL_CROWBAR))
		if(!fusion_cell)
			to_chat(user, SPAN_WARNING("There is no fuel cell to remove from [src]."))
			return

		to_chat(user, SPAN_NOTICE("You start prying [fusion_cell] out of [src]."))
		if(!do_after(user, 10 SECONDS * user.get_skill_duration_multiplier(SKILL_ENGINEER), INTERRUPT_ALL, BUSY_ICON_BUILD, src))
			return

		to_chat(user, SPAN_NOTICE("You remove [fusion_cell] from [src]."))
		fusion_cell.update_icon()
		user.put_in_hands(fusion_cell)
		fusion_cell = null
		update_icon()
		return

	//Repairing
	if(HAS_TRAIT(attacking_item, TRAIT_TOOL_BLOWTORCH))
		if(!attempt_repair(attacking_item, BUILDSTATE_DAMAGE_WELD, user))
			return
		var/obj/item/tool/weldingtool/welder = attacking_item
		if(!welder.remove_fuel(1, user))
			return
		playsound(loc, 'modular/new_varadero/sound/items/Welder2.ogg', 25, 1)
		buildstate = BUILDSTATE_DAMAGE_WIRE
		update_icon()
		return

	if(HAS_TRAIT(attacking_item, TRAIT_TOOL_WIRECUTTERS))
		if(!attempt_repair(attacking_item, BUILDSTATE_DAMAGE_WIRE, user))
			return
		playsound(loc, 'modular/new_varadero/sound/items/Wirecutter.ogg', 25, 1)
		buildstate = BUILDSTATE_DAMAGE_WRENCH
		update_icon()
		return

	if(HAS_TRAIT(attacking_item, TRAIT_TOOL_WRENCH))
		if(!attempt_repair(attacking_item, BUILDSTATE_DAMAGE_WRENCH, user))
			return
		playsound(loc, 'modular/new_varadero/sound/items/Ratchet.ogg', 25, 1)
		buildstate = BUILDSTATE_FUNCTIONAL
		update_icon()
		return

	//Self Destruct
	if(HAS_TRAIT(attacking_item, TRAIT_TOOL_MULTITOOL))
		if(!SShijack.sd_unlocked)
			return
		if(!is_ship_reactor)
			return

		if(!skillcheck(user, SKILL_ENGINEER, SKILL_ENGINEER_TRAINED))
			return

		to_chat(user, SPAN_WARNING("You start [overloaded ? "restoring" : "overloading"] the safeties on [src]."))
		if(!do_after(user, 2 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD))
			return

		if(inoperable())
			to_chat(user, SPAN_WARNING("[src] needs to be working and have external power in order to be [overloaded ? "restored" : "overloaded"]."))
			return

		set_overloading(!overloaded)
		to_chat(user, SPAN_WARNING("You finish [overloaded ? "overloading" : "restoring"] the safeties on [src]."))
		log_game("[key_name(user)] has [overloaded ? "overloaded" : "restored the safeties of"] a generator.")
		return

	. = ..()


/obj/structure/machinery/power/power_generator/reactor/update_icon()
	switch(buildstate)
		if(BUILDSTATE_DAMAGE_WELD)
			icon_state = "weld"
		if(BUILDSTATE_DAMAGE_WIRE)
			icon_state = "wire"
		if(BUILDSTATE_DAMAGE_WRENCH)
			icon_state = "wrench"
	if(buildstate)
		return

	if(!is_on)
		icon_state = "off"
		return

	if(require_fusion_cell && !fusion_cell)
		icon_state = "cell_missing"
		return

	if(overloaded)
		icon_state = "overloaded"
		return

	var/abs_percent = 100
	var/closest_percent
	for(var/current_percent in power_percent_states)
		if(abs(current_percent-power_gen_percent) >= abs_percent)
			continue
		abs_percent = abs(current_percent-power_gen_percent)
		closest_percent = current_percent
		if(!abs_percent)
			break
	icon_state = "on-[closest_percent]"


/obj/structure/machinery/power/power_generator/reactor/ex_act(severity)
	. = FALSE
	if(severity <= EXPLOSION_THRESHOLD_MLOW)
		return

	var/datum/effect_system/spark_spread/sparks = new
	sparks.set_up(7, FALSE, loc)
	buildstate = clamp(buildstate + 1, BUILDSTATE_FUNCTIONAL, BUILDSTATE_DAMAGE_WELD)
	sparks.start()

	if(!overloaded)
		return
	set_overloading(FALSE)


/obj/structure/machinery/power/power_generator/reactor/bullet_act(obj/projectile/bullet)
	. = ..()
	if(buildstate >= BUILDSTATE_DAMAGE_WELD)
		return
	if(!prob(5))
		return

	var/datum/effect_system/spark_spread/sparks = new
	sparks.set_up(7, FALSE, loc)
	buildstate = clamp(buildstate + 1, BUILDSTATE_FUNCTIONAL, BUILDSTATE_DAMAGE_WELD)
	sparks.start()


/obj/structure/machinery/power/power_generator/reactor/proc/start_functioning(enabling)
	if(enabling)
		is_on = TRUE
		start_processing()
		update_icon()
		return
	is_on = FALSE
	power_gen_percent = 0
	cur_tick = 0
	set_overloading(FALSE)
	update_icon()


/obj/structure/machinery/power/power_generator/reactor/proc/attempt_repair(obj/item/tool, repair_type, mob/user)
	if(!tool || !repair_type)
		return
	if(!buildstate)
		to_chat(user, SPAN_NOTICE("[src] does not need repairs."))
		return
	if(buildstate != repair_type)
		to_chat(user, SPAN_WARNING("You need a different tool to repair [src]."))
		return

	var/repair_time = 20 SECONDS
	repair_time *= user.get_skill_duration_multiplier(SKILL_ENGINEER)
	if(!skillcheck(user, SKILL_ENGINEER, SKILL_ENGINEER_TRAINED))
		repair_time += 5 SECONDS

	switch(repair_type)
		if(BUILDSTATE_DAMAGE_WELD)
			playsound(loc, 'modular/new_varadero/sound/items/Welder.ogg', 25, 1)
		if(BUILDSTATE_DAMAGE_WIRE)
			playsound(loc, 'modular/new_varadero/sound/items/Wirecutter.ogg', 25, 1)
		if(BUILDSTATE_DAMAGE_WRENCH)
			playsound(loc, 'modular/new_varadero/sound/items/Ratchet.ogg', 25, 1)

	to_chat(user, SPAN_NOTICE("You start repairing [src] with [tool]."))
	if(!do_after(user, repair_time, INTERRUPT_ALL, BUSY_ICON_BUILD, src))
		return

	return TRUE


/obj/structure/machinery/power/power_generator/reactor/proc/set_overloading(new_overloading)
	if(!is_ship_reactor)
		return
	if(overloaded == new_overloading)
		return

	overloaded = new_overloading
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_GENERATOR_SET_OVERLOADING, overloaded)
	update_icon()


/obj/structure/machinery/power/power_generator/reactor/colony
	name = "\improper G-11 geothermal generator"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/geothermal.dmi'
	desc = "A thermoelectric generator sitting atop a plasma-filled borehole."

	is_on = FALSE
	power_gen = 100000 //100,000W at full capacity
	original_fail_rate = 10


/obj/structure/machinery/vending/coffee/tent
	unacidable = FALSE
	needs_power = FALSE

/obj/structure/machinery/vending/coffee/tent/Initialize()
	AddComponent(/datum/component/tent_supported_object)
	return ..()

/// Ingredients vendor

/obj/structure/machinery/vending/cola/alt
	icon_state = "Cola_Machine_alt"


/obj/structure/machinery/vending/dinnerware/yautja
	name = "dinnerplate dispenser"
	desc = "A kitchen and restaurant equipment vendor."
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	hacking_safety = TRUE


/obj/structure/machinery/vending/dinnerware/yautja/checking_id()
	return FALSE


/obj/structure/machinery/vending/snack/alt
	icon_state = "snack_alt"


/obj/structure/pipes/unary/freezer/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'



/obj/structure/platform/metal/stair_cut/almayer_smooth_left
	icon_state = "platform_sm_stair"
	explo_proof = TRUE


/obj/structure/platform_decoration/metal/hunter
	name = "raised metal corner"
	desc = "The corner of what appears to be raised piece of metal, often used to imply the illusion of elevation in non-Euclidean 2d spaces. But you don't know that, you're just a spaceman with a rifle."
	icon_state = "hunter_platform_deco"
	layer = LOWER_ITEM_LAYER


/obj/structure/platform_decoration/metal/hunter/east
	dir = EAST

/obj/structure/platform_decoration/metal/hunter/north
	dir = NORTH

/obj/structure/platform_decoration/metal/hunter/west
	dir = WEST

//------------------------------------//
// Rock based Platforms "decoration"  //
//------------------------------------//


/obj/structure/prop/vehicles/tank/miltruck/destroyed
	icon_state = "track_destroyed"


/obj/structure/reagent_dispensers/tank/fuel
	name = "fuel tank"
	desc = "A tank filled with fuel."
	icon_state = "weldtank"
	amount_per_transfer_from_this = 10
	chemical = "fuel"
	black_market_value = 25

	var/modded = 0
	var/obj/item/device/assembly_holder/rig = null
	var/exploding = 0
	var/reinforced = FALSE
	var/datum/weakref/source_mob


/obj/structure/reagent_dispensers/tank/fuel/get_examine_text(mob/user)
	. = ..()
	if(user != loc)
		return
	if(modded)
		. += SPAN_DANGER("The fuel faucet is wrenched open, leaking the fuel!")
	if(rig)
		. += SPAN_NOTICE("There is some kind of device rigged to the tank.")
	if(reinforced)
		. += SPAN_NOTICE("It seems to be reinforced with metal shielding.")

/obj/structure/reagent_dispensers/tank/fuel/attack_hand()
	if(rig)
		usr.visible_message("[usr] begins to detach [rig] from \the [src].", "You begin to detach [rig] from \the [src]")
		if(do_after(usr, 20, INTERRUPT_ALL|BEHAVIOR_IMMOBILE, BUSY_ICON_BUILD))
			usr.visible_message(SPAN_NOTICE("[usr] detaches [rig] from \the [src]."), SPAN_NOTICE("You detach [rig] from \the [src]"))
			rig.forceMove(get_turf(usr))
			rig = null
			update_icon()
	else
		. = ..()

/obj/structure/reagent_dispensers/tank/fuel/attackby(obj/item/W as obj, mob/user as mob)
	src.add_fingerprint(user)

	if(user.action_busy)
		to_chat(user, SPAN_WARNING("You're already performing an action!"))
		return

	if(istype(W,/obj/item/device/assembly_holder))

		if(rig)
			to_chat(user, SPAN_DANGER("There is another device in the way."))
			return ..()

		user.visible_message("[user] begins rigging [W] to \the [src].", "You begin rigging [W] to \the [src]")

		if(!do_after(user, 20, INTERRUPT_ALL, BUSY_ICON_HOSTILE, src, INTERRUPT_ALL))
			return

		if(rig)
			to_chat(user, SPAN_DANGER("There is another device in the way."))
			return ..()

		user.visible_message(SPAN_NOTICE("[user] rigs [W] to \the [src]."), SPAN_NOTICE("You rig [W] to \the [src]"))

		var/obj/item/device/assembly_holder/H = W
		if (istype(H.a_left,/obj/item/device/assembly/igniter) || istype(H.a_right,/obj/item/device/assembly/igniter))
			msg_admin_niche("[key_name_admin(user)] rigged [name] at [loc.loc.name] ([loc.x],[loc.y],[loc.z]) for explosion. [ADMIN_JMP(loc)]")
			log_game("[key_name(user)] rigged [name] at [loc.loc.name] ([loc.x],[loc.y],[loc.z]) for explosion.")

		rig = W
		user.drop_inv_item_to_loc(W, src)

		update_icon()

	else if(istype(W,/obj/item/stack/sheet/plasteel))
		var/obj/item/stack/sheet/plasteel/M = W
		if(M.get_amount() < STACK_10)
			to_chat(user, SPAN_WARNING("You don't have enough of [M] to reinforce [src]."))
			return

		user.visible_message(SPAN_NOTICE("[user] begins reinforcing the exterior of [src] with [M]."),
		SPAN_NOTICE("You begin reinforcing [src] with [M]."))

		if(!do_after(user, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD, src, INTERRUPT_ALL) || reinforced)
			return

		if(!M.use(STACK_10))
			to_chat(user, SPAN_WARNING("You don't have enough of [M] to reinforce [src]."))
			return

		user.visible_message(SPAN_NOTICE("[user] reinforces the exterior of [src] with [M]."),
		SPAN_NOTICE("You reinforce [src] with [M]."))

		reinforced = TRUE
		update_icon()

	else if(HAS_TRAIT(W, TRAIT_TOOL_CROWBAR))

		user.visible_message(SPAN_DANGER("[user] begins to remove the shielding from [src]."),
		SPAN_NOTICE("You begin to remove the shielding from [src]."))

		if(!do_after(user, 3 SECONDS, INTERRUPT_ALL, BUSY_ICON_BUILD, src, INTERRUPT_ALL) || !reinforced)
			return

		user.visible_message(SPAN_DANGER("[user] removes the shielding from [src]."),
		SPAN_NOTICE("You remove the shielding from [src]."))
		new /obj/item/stack/sheet/plasteel(loc, STACK_10)

		reinforced = FALSE
		update_icon()

	return ..()


/obj/structure/reagent_dispensers/tank/fuel/bullet_act(obj/projectile/Proj)
	if(exploding)
		return 0
	if(ismob(Proj.firer))
		source_mob = WEAKREF(Proj.firer)

	if(Proj.damage > 10 && prob(60) && !reinforced)
		if(Proj.firer)
			message_admins("[key_name_admin(Proj.firer)] fired a projectile at [name] in [loc.loc.name] ([loc.x],[loc.y],[loc.z]) [ADMIN_JMP(loc)].")
			log_game("[key_name(Proj.firer)] fired a projectile at [name] in [loc.loc.name] ([loc.x],[loc.y],[loc.z]).")
		exploding = TRUE
		explode()

	return TRUE

/obj/structure/reagent_dispensers/tank/fuel/ex_act(severity)
	if(exploding)
		return

	if(severity >= EXPLOSION_THRESHOLD_HIGH)
		exploding = TRUE
		explode(TRUE)
	else if(!reinforced)
		exploding = TRUE
		explode()

	if(src)
		return ..()

/obj/structure/reagent_dispensers/tank/fuel/proc/explode(force)
	reagents.source_mob = source_mob
	if(reagents.handle_volatiles() || force)
		deconstruct(FALSE)
		return

	exploding = FALSE
	update_icon()


/obj/structure/reagent_dispensers/tank/fuel/update_icon(cut_overlays = TRUE)
	if(cut_overlays)
		overlays.Cut()
	. = ..()

	if(rig)
		overlays += image(icon, "t_signaller")
		if(exploding)
			overlays += image(icon, "t_boom")
		else
			overlays += image(icon, "t_active")
	else
		overlays += image(icon, "t_inactive")

	if(reinforced)
		overlays += image(icon, icon_state = "t_reinforced")

/obj/structure/reagent_dispensers/tank/fuel/fire_act(temperature, volume)
	if(temperature > T0C+500 && !reinforced)
		explode()
	return ..()

/obj/structure/reagent_dispensers/tank/fuel/Move()
	. = ..()
	if(. && modded && reagents && !reagents.locked)
		leak_fuel(amount_per_transfer_from_this/10.0)

/obj/structure/reagent_dispensers/tank/fuel/proc/leak_fuel(amount)
	if(reagents.total_volume == 0)
		return

	amount = min(amount, reagents.total_volume)
	reagents.remove_reagent(chemical,amount)
	new /obj/effect/decal/cleanable/liquid_fuel(src.loc, amount)

/obj/structure/reagent_dispensers/tank/fuel/flamer_fire_act(damage, datum/cause_data/flame_cause_data)
	if(!reinforced)
		reagents.source_mob = flame_cause_data?.weak_mob
		explode()

/obj/structure/reagent_dispensers/tank/fuel/handle_charge_collision(mob/living/carbon/xenomorph/xeno, datum/action/xeno_action/onclick/charger_charge/charger_ability)
	if(!charger_ability.momentum)
		charger_ability.stop_momentum()
		return

	exploding = TRUE
	explode()

	if(QDELETED(src))
		charger_ability.lose_momentum(CCA_MOMENTUM_LOSS_QUARTER) //Lose two turfs worth of speed
		return XENO_CHARGE_TRY_MOVE

	health -= CHARGER_DESTROY //Usually knocks it down.
	healthcheck()

	if(QDELETED(src))
		charger_ability.lose_momentum(CCA_MOMENTUM_LOSS_QUARTER) //Lose two turfs worth of speed
		return XENO_CHARGE_TRY_MOVE

	charger_ability.stop_momentum()



/obj/structure/reagent_dispensers/tank/fuel/handle_vehicle_bump(obj/vehicle/multitile/V)
	reagents.source_mob = V.seats[VEHICLE_DRIVER]
	if(reagents.handle_volatiles())
		if(V.seats[VEHICLE_DRIVER])
			log_game("[key_name(V.seats[VEHICLE_DRIVER])] exploded [name] by ramming it with [V] in [get_area(src)] ([loc.x],[loc.y],[loc.z]).")
		visible_message(SPAN_DANGER("\The [V] crushes \the [src], causing explosion!"))
	else
		visible_message(SPAN_DANGER("\The [V] crushes \the [src]!"))
	playsound(V, 'modular/new_varadero/sound/effects/metal_crash.ogg', 20)
	qdel(src)
	return FALSE


/obj/structure/reagent_dispensers/tank/fuel/gas
	name = "gas tank"
	desc = "A gas tank."


/obj/structure/reagent_dispensers/tank/fuel/gas/leak_fuel(amount)
	if(reagents.total_volume == 0)
		return

	amount = min(amount, reagents.total_volume)
	reagents.remove_reagent(chemical,amount)


/obj/structure/reagent_dispensers/tank/fuel/gas/hydrogen
	name = "hydrogen tank"
	desc = "A tank filled with hydrogen gas."
	icon_state = "hydrogentank"
	chemical = "hydrogen"


/obj/structure/reagent_dispensers/tank/fuel/oxygentank
	name = "oxygen tank"
	desc = "A tank filled with sweet, sweet oxygen."
	icon_state = "oxygentank"
	chemical = "oxygen"


/obj/structure/reagent_dispensers/tank/fuel/spacecraft
	name = "spacecraft fuel-mix tank"
	desc = "A fuel tank mix with fuel designed for various spacecraft, very combustible."
	icon_state = "weldtank_alt"


/obj/structure/reagent_dispensers/tank/fuel/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/reagent_dispensers/tank/water
	name = "water tank"
	desc = "A tank filled with water."
	icon_state = "watertank"
	chemical = "water"


/obj/structure/reagent_dispensers/tank/water/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/sign/banners/united_americas_flag_worn
	name = "\improper Worn United Americas flag"
	desc = "A very worn flag of United Americas. Inspires patriotism, fear, or revulsion depending on the viewer's political leanings."
	icon_state = "uaflag_worn"

/obj/structure/sign/poster/art2
	icon_state = "poster101"


/obj/structure/sign/poster/art2/Initialize()
	serial_number = 101
	.=..()


/obj/structure/terminal
	name = "terminal"
	icon = 'modular/new_varadero/icons/obj/structures/machinery/power.dmi'
	icon_state = "term"
	desc = "It's an underfloor wiring terminal for power equipment."
	plane = FLOOR_PLANE
	level = 1
	var/obj/structure/machinery/power/master = null
	anchored = TRUE
	layer = WIRE_TERMINAL_LAYER
	unacidable = TRUE //so xenos can't melt visible SMES terminals on the planet to break the SMES



/obj/structure/terminal/Initialize()
	. = ..()
	var/turf/T = src.loc
	if(level==1)
		hide(T.intact_tile)


/obj/structure/terminal/Destroy()
	. = ..()
	if(!master)
		return

	master.vars["terminal"] = null
	master = null


/obj/structure/terminal/hide(i)
	if(i)
		invisibility = 101
		icon_state = "term-f"
	else
		invisibility = 0
		icon_state = "term"

/obj/structure/terminal/afterShuttleMove(turf/oldT, list/movement_force, shuttle_dir, shuttle_preferred_direction, move_dir, rotation)
	. = ..()
	var/turf/T = src.loc
	if(level==1)
		hide(T.intact_tile)




/obj/structure/transmitter
	name = "telephone receiver"
	icon = 'modular/new_varadero/icons/obj/structures/phone.dmi'
	icon_state = "wall_phone"
	desc = "It is a wall mounted telephone. The fine text reads: To log your details with the mainframe please insert your keycard into the slot below. Unfortunately the slot is jammed. You can still use the phone, however."

	var/phone_category = "Uncategorised"
	var/phone_color = "white"
	var/phone_id = "Telephone"
	var/phone_icon

	var/obj/item/phone/varadero/attached_to
	var/atom/tether_holder

	var/obj/structure/transmitter/outbound_call
	var/obj/structure/transmitter/inbound_call
	var/pickup_sound = "rtb_handset"

	var/next_ring = 0

	var/phone_type = /obj/item/phone/varadero

	var/range = PHONE_RANGE_SHORT

	var/enabled = TRUE
	/// Whether or not the phone is receiving calls or not. Varies between on/off or forcibly on/off.
	var/do_not_disturb = PHONE_DND_OFF
	/// The Phone_ID of the last person to call this telephone.
	var/last_caller

	var/base_icon_state

	var/timeout_timer_id
	var/timeout_duration = 30 SECONDS

	var/list/networks_receive = list(FACTION_MARINE)
	var/list/networks_transmit = list(FACTION_MARINE)

	var/datum/looping_sound/telephone/busy/busy_loop
	var/datum/looping_sound/telephone/hangup/hangup_loop
	var/datum/looping_sound/telephone/ring/outring_loop
	var/call_sound = 'modular/new_varadero/sound/machines/telephone/telephone_ring.ogg'


/obj/structure/transmitter/Initialize(mapload, ...)
	. = ..()
	base_icon_state = icon_state

	attached_to = new phone_type(src)
	RegisterSignal(attached_to, COMSIG_PARENT_PREQDELETED, PROC_REF(override_delete))
	update_icon()

	outring_loop = new(attached_to)
	busy_loop = new(attached_to)
	hangup_loop = new(attached_to)

	if(!get_turf(src))
		return

	GLOB.transmitters += src


/obj/structure/transmitter/update_icon()
	. = ..()
	SEND_SIGNAL(src, COMSIG_TRANSMITTER_UPDATE_ICON)
	if(attached_to.loc != src)
		icon_state = "[base_icon_state]_ear"
		return

	if(inbound_call)
		icon_state = "[base_icon_state]_ring"
	else
		icon_state = base_icon_state


/obj/structure/transmitter/proc/override_delete()
	SIGNAL_HANDLER
	recall_phone()
	return COMPONENT_ABORT_QDEL


#define TRANSMITTER_UNAVAILABLE(T) (\
	T.get_calling_phone() \
	|| !T.attached_to \
	|| T.attached_to.loc != T \
	|| !T.enabled\
)


/obj/structure/transmitter/proc/get_transmitters()
	var/list/phone_list = list()

	for(var/possible_phone in GLOB.transmitters)
		var/obj/structure/transmitter/target_phone = possible_phone
		var/current_dnd = FALSE
		switch(target_phone.do_not_disturb)
			if(PHONE_DND_ON, PHONE_DND_FORCED)
				current_dnd = TRUE
		if(TRANSMITTER_UNAVAILABLE(target_phone) || current_dnd) // Phone not available
			continue
		var/net_link = FALSE
		for(var/network in networks_transmit)
			if(network in target_phone.networks_receive)
				net_link = TRUE
				continue
		if(!net_link)
			continue

		var/id = target_phone.phone_id
		var/num_id = 1
		while(id in phone_list)
			id = "[target_phone.phone_id] [num_id]"
			num_id++

		target_phone.phone_id = id
		phone_list[id] = target_phone

	return phone_list


/obj/structure/transmitter/ui_status(mob/user, datum/ui_state/state)
	. = ..()
	if(TRANSMITTER_UNAVAILABLE(src))
		return UI_CLOSE


/obj/structure/transmitter/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	if(TRANSMITTER_UNAVAILABLE(src))
		return

	if(!ishuman(usr))
		return

	var/mob/living/carbon/human/user = usr

	switch(action)
		if("call_phone")
			call_phone(user, params["phone_id"])
			. = TRUE
			SStgui.close_uis(src)
		if("toggle_dnd")
			toggle_dnd(user)

	update_icon()


/obj/structure/transmitter/ui_data(mob/user)
	var/list/data = list()

	data["availability"] = do_not_disturb
	data["last_caller"] = last_caller

	return data


/obj/structure/transmitter/ui_static_data(mob/user)
	. = list()

	.["available_transmitters"] = get_transmitters() - list(phone_id)
	var/list/transmitters = list()
	for(var/i in GLOB.transmitters)
		var/obj/structure/transmitter/T = i
		transmitters += list(list(
			"phone_category" = T.phone_category,
			"phone_color" = T.phone_color,
			"phone_id" = T.phone_id,
			"phone_icon" = T.phone_icon
		))

	.["transmitters"] = transmitters


/obj/structure/transmitter/proc/call_phone(mob/living/carbon/human/user, calling_phone_id)
	var/list/transmitters = get_transmitters()
	transmitters -= phone_id

	if(!length(transmitters) || !(calling_phone_id in transmitters))
		to_chat(user, SPAN_PURPLE("[icon2html(src, user)] No transmitters could be located to call!"))
		return

	var/obj/structure/transmitter/T = transmitters[calling_phone_id]
	if(!istype(T) || QDELETED(T))
		transmitters -= T
		CRASH("Qdelled/improper atom inside transmitters list! (istype returned: [istype(T)], QDELETED returned: [QDELETED(T)])")

	if(TRANSMITTER_UNAVAILABLE(T))
		return

	outbound_call = T
	outbound_call.inbound_call = src
	T.last_caller = src.phone_id
	T.update_icon()

	to_chat(user, SPAN_PURPLE("[icon2html(src, user)] Dialing [calling_phone_id].."))
	playsound(get_turf(user), pickup_sound)
	timeout_timer_id = addtimer(CALLBACK(src, PROC_REF(reset_call), TRUE), timeout_duration, TIMER_UNIQUE|TIMER_OVERRIDE|TIMER_STOPPABLE)
	outring_loop.start()

	START_PROCESSING(SSobj, src)
	START_PROCESSING(SSobj, T)

	user.put_in_hands(attached_to)


/obj/structure/transmitter/proc/toggle_dnd(mob/living/carbon/human/user)
	switch(do_not_disturb)
		if(PHONE_DND_ON)
			do_not_disturb = PHONE_DND_OFF
			to_chat(user, SPAN_NOTICE("Do Not Disturb has been disabled. You can now receive calls."))
		if(PHONE_DND_OFF)
			do_not_disturb = PHONE_DND_ON
			to_chat(user, SPAN_WARNING("Do Not Disturb has been enabled. No calls will be received."))
		else
			return FALSE
	return TRUE


/obj/structure/transmitter/attack_hand(mob/user)
	. = ..()

	if(!attached_to || attached_to.loc != src)
		return

	if(!ishuman(user))
		return

	if(!enabled)
		return

	if(!get_calling_phone())
		tgui_interact(user)
		return

	var/obj/structure/transmitter/T = get_calling_phone()

	if(T.attached_to && ismob(T.attached_to.loc))
		var/mob/M = T.attached_to.loc
		to_chat(M, SPAN_PURPLE("[icon2html(src, M)] [phone_id] has picked up."))
		playsound(T.attached_to.loc, 'modular/new_varadero/sound/machines/telephone/remote_pickup.ogg', 20)
		if(T.timeout_timer_id)
			deltimer(T.timeout_timer_id)
			T.timeout_timer_id = null

	to_chat(user, SPAN_PURPLE("[icon2html(src, user)] Picked up a call from [T.phone_id]."))
	playsound(get_turf(user), pickup_sound)

	T.outring_loop.stop()
	user.put_in_active_hand(attached_to)
	update_icon()




/obj/structure/transmitter/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "PhoneMenu", phone_id)
		ui.open()


/obj/structure/transmitter/proc/set_tether_holder(atom/A)
	tether_holder = A

	if(attached_to)
		attached_to.reset_tether()


/obj/structure/transmitter/proc/reset_call(timeout = FALSE)
	var/obj/structure/transmitter/T = get_calling_phone()
	if(T)
		if(T.attached_to && ismob(T.attached_to.loc))
			var/mob/M = T.attached_to.loc
			to_chat(M, SPAN_PURPLE("[icon2html(src, M)] You hear a click as the phone goes dead. [phone_id] has hung up on you."))
			T.hangup_loop.start()

		if(attached_to && ismob(attached_to.loc))
			var/mob/M = attached_to.loc
			if(timeout)
				to_chat(M, SPAN_PURPLE("[icon2html(src, M)] Your call to [T.phone_id] has reached voicemail, nobody picked up the phone."))
				busy_loop.start()
				outring_loop.stop()
			else
				to_chat(M, SPAN_PURPLE("[icon2html(src, M)] You have hung up on [T.phone_id]."))

	if(outbound_call)
		outbound_call.inbound_call = null
		outbound_call = null

	if(inbound_call)
		inbound_call.outbound_call = null
		inbound_call = null

	if(timeout_timer_id)
		deltimer(timeout_timer_id)
		timeout_timer_id = null

	if(T)
		if(T.timeout_timer_id)
			deltimer(T.timeout_timer_id)
			T.timeout_timer_id = null

		T.update_icon()
		STOP_PROCESSING(SSobj, T)

	outring_loop.stop()

	STOP_PROCESSING(SSobj, src)


/obj/structure/transmitter/process()
	if(inbound_call)
		if(!attached_to)
			STOP_PROCESSING(SSobj, src)
			return

		if(attached_to.loc == src)
			if(next_ring < world.time)
				playsound(loc, call_sound, 75)
				visible_message(SPAN_WARNING("[src] rings vigorously!"))
				next_ring = world.time + 3 SECONDS

	else if(outbound_call)
		var/obj/structure/transmitter/T = get_calling_phone()
		if(!T)
			STOP_PROCESSING(SSobj, src)
			return

		var/obj/item/phone/varadero/P = T.attached_to

		if(P && attached_to.loc == src && P.loc == T && next_ring < world.time)
			playsound(get_turf(attached_to), call_sound, 20, FALSE, 14)
			visible_message(SPAN_WARNING("[src] rings vigorously!"))
			next_ring = world.time + 3 SECONDS

	else
		STOP_PROCESSING(SSobj, src)
		return



/obj/structure/transmitter/proc/recall_phone()
	if(ismob(attached_to.loc))
		var/mob/M = attached_to.loc
		M.drop_held_item(attached_to)
		playsound(get_turf(M), pickup_sound, 100, FALSE, 7)

	attached_to.forceMove(src)
	reset_call()
	busy_loop.stop()
	outring_loop.stop()
	hangup_loop.stop()

	update_icon()


/obj/structure/transmitter/proc/get_calling_phone()
	if(outbound_call)
		return outbound_call
	else if(inbound_call)
		return inbound_call

	return


/obj/structure/transmitter/proc/handle_speak(message, datum/language/L, mob/speaking)
	if(L.flags & SIGNLANG)
		return

	var/obj/structure/transmitter/T = get_calling_phone()
	if(!istype(T))
		return

	var/obj/item/phone/varadero/P = T.attached_to

	if(!P || !attached_to)
		return

	P.handle_hear(message, L, speaking)
	attached_to.handle_hear(message, L, speaking)
	playsound(P, "talk_phone", 5)
	log_say("TELEPHONE: [key_name(speaking)] on Phone '[phone_id]' to '[T.phone_id]' said '[message]'")


/obj/structure/transmitter/attackby(obj/item/W, mob/user)
	if(W == attached_to)
		recall_phone()
	else
		. = ..()


/obj/structure/transmitter/Destroy()
	if(attached_to)
		if(attached_to.loc == src)
			UnregisterSignal(attached_to, COMSIG_PARENT_PREQDELETED)
			qdel(attached_to)
		else
			attached_to.attached_to = null
		attached_to = null

	GLOB.transmitters -= src
	SStgui.close_uis(src)

	reset_call()
	return ..()


/obj/structure/transmitter/colony_net
	networks_receive = list(FACTION_COLONIST)
	networks_transmit = list(FACTION_COLONIST)


/obj/structure/transmitter/colony_net/rotary
	name = "rotary telephone"
	icon_state = "rotary_phone"
	desc = "The finger plate is a little stiff."


/obj/structure/window/framed/colony/reinforced/hull/yautja
	name = "alien hull window"
	icon_state = "pred_window0"
	basestate = "pred_window"

//Chigusa windows


/obj/structure/window/framed/colony/reinforced/yautja
	name = "alien reinforced window"
	icon_state = "pred_window0"
	basestate = "pred_window"


/obj/structure/window/framed/shiva/orange
	icon_state = "shiva_window_oj0"
	basestate = "shiva_window_oj"
	window_frame = /obj/structure/window_frame/shiva/orange


/obj/structure/xenoautopsy/tank/broken/yautja
	parent_type = /obj/structure/xenoautopsy/tank/varadero/broken/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/xenoautopsy/tank/hugger/yautja
	parent_type = /obj/structure/xenoautopsy/tank/varadero/hugger/yautja
	desc = "There's something floating in the tank, perhaps it's kept for someone's mere amusement..."
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	broken_state = /obj/structure/xenoautopsy/tank/broken/yautja


/turf/closed/shuttle/dropship3/tornado/transparent
	opacity = FALSE


/turf/open/gm/coast/beachcorner2/east
	dir = EAST


/turf/open/predship
	name = "floor"
	icon = 'modular/new_varadero/icons/turf/floors/hunter/hunter_floors.dmi'
	icon_state = "floor"
	supports_surgery = TRUE
	allow_construction = FALSE

// Main floor/walkway


/turf/open/predship
	name = "floor"
	icon = 'modular/new_varadero/icons/turf/floors/hunter/hunter_floors.dmi'
	icon_state = "floor"

// Hunter Ship Hull


/turf/open/predship/hull
	name = "hull"
	desc = FALSE
	icon = 'modular/new_varadero/icons/turf/floors/hunter/hunter_floors.dmi'
	icon_state = "outerhull"
	allow_construction = FALSE


/turf/open/predship/hull/non_weedable_hull
	icon_state = "outerhull_dir"


/turf/open/predship/hull/non_weedable_hull/west
	dir = WEST


/turf/open/predship/hunter_catwalk_new
	icon_state = "hunter_catwalk_new"


/turf/open/predship/hunter_grate
	icon_state = "hunter_grate"


/turf/open/predship/hunter_grate/east
	dir = EAST


/turf/open/predship/hunter_grate/north
	dir = NORTH


/turf/open/predship/hunter_grate/west
	dir = WEST


/turf/open/predship/hunter_grille
	icon_state = "hunter_grille"


/turf/open/predship/mainfloor/borderless_horizontal
	icon_state = "borderless_h"

// Upper platform


/turf/open/predship/mainfloor/corner
	icon_state = "20,3"


/turf/open/predship/mainfloor/corner/east
	dir = EAST


/turf/open/predship/mainfloor/corner/north
	dir = NORTH


/turf/open/predship/mainfloor/corner/west
	dir = WEST


/turf/open/predship/mainfloor/direction_1
	icon_state = "3,2"


/turf/open/predship/mainfloor/direction_1/east
	dir = EAST


/turf/open/predship/mainfloor/direction_2
	icon_state = "20,4"


/turf/open/predship/mainfloor/direction_2/east
	dir = EAST


/turf/open/predship/mainfloor/direction_2/north
	dir = NORTH


/turf/open/predship/mainfloor/direction_2/west
	dir = WEST


/turf/open/predship/mainfloor/direction_4
	icon_state = "21,6"


/turf/open/predship/mainfloor/direction_4/east
	dir = EAST


/turf/open/predship/mainfloor/direction_4/north
	dir = NORTH


/turf/open/predship/mainfloor/direction_4/west
	dir = WEST

// Edge


/turf/open/predship/mainfloor/edge
	icon_state = "2,2"


/turf/open/predship/mainfloor/edge/east
	dir = EAST


/turf/open/predship/mainfloor/edge/north
	dir = NORTH


/turf/open/predship/mainfloor/edge/west
	dir = WEST

// Corner


/turf/open/predship/mainfloor/upper
	icon_state = "11,5"


/turf/open/predship/mainfloor/upper/east
	dir = EAST


/turf/open/predship/mainfloor/upper/north
	dir = NORTH


/turf/open/predship/mainfloor/upper/west
	dir = WEST

// Red tiles


/turf/open/predship/plating
	icon = 'modular/new_varadero/icons/turf/floors/corsat.dmi'
	icon_state = "plating"

/turf/open/predship/red_glow
	icon_state = "hunter_glow"


/turf/open/predship/red_glow/on
	icon_state = "hunter_glow"
	light_on = TRUE
	light_power = 2
	light_range = 3
	light_color = "#ff0000"


/turf/open/predship/shuttle_border
	icon_state = "17,15"


/turf/open/predship/shuttle_border/east
	dir = EAST


/turf/open/predship/shuttle_border/north
	dir = NORTH


/turf/open/predship/tile/hunter_tile_1
	icon = 'modular/new_varadero/icons/turf/floors/hunter/hunter_floors.dmi'
	icon_state = "hunter_tile_1"


/turf/open/predship/tile/hunter_tile_1/east
	dir = EAST



/turf/open/predship/tile/hunter_tile_1/west
	dir = WEST


/turf/open/predship/tile/hunter_tile_6
	icon = 'modular/new_varadero/icons/turf/floors/hunter/hunter_floors.dmi'
	icon_state = "hunter_tile_6"


/turf/open/predship/tile/hunter_tile_6/north
	dir = NORTH


/turf/open/predship/tile/hunter_tile_6/west
	dir = WEST


/turf/open/predship/tile/red
	icon_state = "hunter_red"


/turf/open/predship/tile/red3
	icon_state = "hunter_red_3"


/turf/open/predship/tile/red4
	icon_state = "hunter_red_4"


/turf/open/predship/tile/red4/glow
	icon_state = "hunter_red_4"
	light_on = TRUE
	light_power = 1
	light_range = 2
	light_color = "#ff0000"


/turf/open/predship/hull
	is_weedable = NOT_WEEDABLE
