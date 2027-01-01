/datum/human_ai_brain/dima
	var/obj/item/weapon/gun/dropped_primary_weapon
	var/next_reload_line = 0
	var/obj/item/weapon/gun/rejected_reload_weapon
	var/list/rejected_reload_magazines = list()

/datum/human_ai_brain/dima/on_item_drop(datum/source, obj/item/dropped)
	var/was_primary = dropped == primary_weapon && !gun_data?.disposable
	. = ..()
	if(was_primary && isgun(dropped))
		dropped_primary_weapon = dropped

/datum/human_ai_brain/dima/on_item_pickup(datum/source, obj/item/picked_up)
	. = ..()
	if(picked_up == dropped_primary_weapon)
		set_primary_weapon(dropped_primary_weapon)
		dropped_primary_weapon = null

/datum/human_ai_brain/dima/say_reload_line(chance = reload_line_chance)
	if(world.time < next_reload_line)
		return
	next_reload_line = world.time + 30 SECONDS
	return ..()

/mob/living/carbon/human/dima_bot/movement_delay()
	. = ..()
	if(!client)
		. = max(1, . * 0.5)
		move_delay = .

/datum/ai_action/dima_weapon_recovery
	name = "Dima Bot Weapon Recovery"
	action_flags = ACTION_USING_HANDS|ACTION_USING_LEGS

/datum/ai_action/dima_weapon_recovery/get_weight(datum/human_ai_brain/brain)
	var/datum/human_ai_brain/dima/dima_brain = brain
	var/obj/item/weapon/gun/dropped = dima_brain?.dropped_primary_weapon
	var/datum/dima_bot/controller = brain.dima_controller
	if(!controller || controller.working || controller.bot.client || !dropped || QDELETED(dropped) || !isturf(dropped.loc) || dropped.z != controller.bot.z || get_dist(controller.bot, dropped) > 8)
		return 0
	if(!controller.bot.Adjacent(dropped) && !controller.within_orders(dropped))
		return 0
	return 17

/datum/ai_action/dima_weapon_recovery/trigger_action()
	var/datum/human_ai_brain/dima/dima_brain = brain
	var/obj/item/weapon/gun/dropped = dima_brain?.dropped_primary_weapon
	var/datum/dima_bot/controller = brain?.dima_controller
	if(!controller || !dropped || QDELETED(dropped) || !isturf(dropped.loc))
		return ONGOING_ACTION_COMPLETED
	if(!controller.bot.Adjacent(dropped))
		if(controller.within_orders(dropped))
			controller.move_for_order(get_turf(dropped))
		return ONGOING_ACTION_COMPLETED
	if(brain.primary_weapon && brain.primary_weapon != dropped)
		brain.holster_primary()
	if(controller.bot.Adjacent(dropped) && controller.bot.put_in_hands(dropped, FALSE))
		brain.set_primary_weapon(dropped)
		dima_brain.dropped_primary_weapon = null
		brain.to_pickup -= dropped
		brain.tried_reload = FALSE
		brain.appraise_inventory()
	return ONGOING_ACTION_COMPLETED


/datum/human_ai_brain/dima/proc/find_reload_magazine()
	if(rejected_reload_weapon != primary_weapon)
		rejected_reload_weapon = primary_weapon
		rejected_reload_magazines.Cut()
	for(var/obj/item/ammo_magazine/magazine as anything in equipment_map[HUMAN_AI_AMMUNITION])
		if(QDELETED(magazine) || !(istype(primary_weapon, magazine.gun_type) || (magazine.type in primary_weapon.accepted_ammo)) || !magazine.ai_can_use(tied_human, src))
			continue
		if(rejected_reload_magazines[magazine] == magazine.current_rounds)
			continue
		return magazine

/datum/ai_action/reload/dima/get_weight(datum/human_ai_brain/dima/brain)
	if(!istype(brain) || !brain.gun_data || !brain.should_reload())
		return 0
	if(brain.gun_data.disposable || brain.find_reload_magazine())
		brain.tried_reload = FALSE
		return 15
	brain.tried_reload = TRUE
	return 0

/datum/ai_action/reload/dima/reload()
	set waitfor = FALSE
	var/datum/human_ai_brain/dima/dima_brain = brain
	var/obj/item/weapon/gun/weapon = brain.primary_weapon
	var/datum/firearm_appraisal/appraisal = brain.gun_data
	if(appraisal.disposable)
		return ..()
	var/obj/item/ammo_magazine/magazine = dima_brain.find_reload_magazine()
	if(!magazine)
		brain.tried_reload = TRUE
		qdel(src)
		return
	currently_reloading = TRUE
	appraisal.do_reload(weapon, magazine, brain.tied_human, brain)
	if(QDELETED(src) || QDELETED(dima_brain) || dima_brain.primary_weapon != weapon || QDELETED(weapon))
		return
	currently_reloading = FALSE
	if(weapon.has_ammunition())
		dima_brain.say_reload_line()
	else if(!QDELETED(magazine))
		dima_brain.rejected_reload_magazines[magazine] = magazine.current_rounds
