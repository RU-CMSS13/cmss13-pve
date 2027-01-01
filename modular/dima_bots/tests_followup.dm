#if defined(UNIT_TESTS) && defined(DIMA_FOLLOWUP_TESTS)
#define DIMA_FOLLOW_CHECK(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }

/datum/unit_test/dima_followup
	focus = TRUE

/datum/unit_test/dima_followup/Run()
	var/turf/center = locate(run_loc_floor_bottom_left.x + 12, run_loc_floor_bottom_left.y + 12, run_loc_floor_bottom_left.z)
	var/area/laboratory = allocate(/area)
	laboratory.base_lighting_alpha = 255
	for(var/turf/tile in range(6, center))
		var/turf/floor = new /turf/open/floor/plating(tile)
		floor.change_area(get_area(floor), laboratory)
		floor.luminosity = 1
	center = locate(center.x, center.y, center.z)
	var/mob/living/carbon/human/leader = allocate(/mob/living/carbon/human, get_step(center, WEST))
	leader.faction = FACTION_MARINE
	leader.set_skills(/datum/skills/SL)
	leader.skills.set_skill(SKILL_LEADERSHIP, 1)
	for(var/role in list("rifleman", "technician", "medic"))
		var/datum/dima_bot/controller = GLOB.dima_bot_registry.spawn_bot(center, role)
		DIMA_FOLLOW_CHECK(controller, "[role] failed to spawn")
		var/mob/living/carbon/human/bot = controller.bot
		allocated += bot
		var/datum/human_ai_brain/dima/brain = controller.brain
		GLOB.human_ai_brains -= brain
		DIMA_FOLLOW_CHECK(controller.claim(leader, announce = FALSE), "[role] follow claim failed")
		controller.issue_order(leader, "follow")
		var/turf/goal = locate(center.x + 5, center.y, center.z)
		leader.forceMove(goal)
		leader.invisibility = 100
		var/obj/structure/surface/table/obstacle = allocate(/obj/structure/surface/table, get_step(center, EAST))
		controller.follow_commander()
		var/deadline = world.time + 5 SECONDS
		while(bot.loc == center && world.time < deadline)
			sleep(0.2 SECONDS)
		DIMA_FOLLOW_CHECK(bot.loc == obstacle.loc, "[role] did not climb the obstacle toward the unseen commander")
		while(get_dist(bot, leader) > 2 && world.time < deadline)
			controller.follow_commander()
			sleep(0.2 SECONDS)
		DIMA_FOLLOW_CHECK(get_dist(bot, leader) <= 2 && controller.order == "follow", "[role] fell behind the unseen commander")
		qdel(obstacle)

		controller.order = "hold"
		var/obj/item/weapon/gun/owned = brain.primary_weapon
		DIMA_FOLLOW_CHECK(owned, "[role] lacks a primary weapon")
		var/obj/item/weapon/gun/stranger = allocate(owned.type, bot.loc)
		DIMA_FOLLOW_CHECK(!brain.dropped_primary_weapon, "[role] selected a foreign gun")
		bot.drop_inv_item_on_ground(owned, force = TRUE)
		DIMA_FOLLOW_CHECK(brain.dropped_primary_weapon == owned, "[role] did not track its dropped gun")
		var/datum/ai_action/dima_weapon_recovery/recovery = allocate(/datum/ai_action/dima_weapon_recovery, brain)
		recovery.trigger_action()
		DIMA_FOLLOW_CHECK(brain.primary_weapon == owned && stranger.loc != bot, "[role] failed to recover its own gun")

		var/obj/item/ammo_magazine/spare = brain.find_reload_magazine()
		if(!spare)
			var/spare_type = owned.current_mag?.type || initial(owned.current_mag)
			DIMA_FOLLOW_CHECK(ispath(spare_type, /obj/item/ammo_magazine), "[role] firearm has no magazine type for the reload fixture")
			allocate(spare_type, bot.back)
			brain.appraise_inventory()
			spare = brain.find_reload_magazine()
		DIMA_FOLLOW_CHECK(spare, "[role] could not find a compatible spare")
		brain.rejected_reload_magazines[spare] = spare.current_rounds
		DIMA_FOLLOW_CHECK(brain.find_reload_magazine() != spare, "[role] reused an unchanged rejected magazine")

		leader.invisibility = 0
		leader.forceMove(get_step(bot, WEST))
		controller.next_rescue_scan = 0
		var/mob/living/carbon/human/patient = role == "medic" ? leader : bot
		patient.apply_damage(18, BRUTE, "chest")
		brain.in_combat = TRUE
		controller.update_rescue()
		DIMA_FOLLOW_CHECK(!controller.rescue_stage, "[role] started treating during combat")
		brain.exit_combat()
		controller.update_rescue()
		DIMA_FOLLOW_CHECK(controller.rescue_stage == (role == "medic" ? "approach" : "self_aid"), "[role] selected the wrong post-combat treatment")
		controller.rescue_step()
		deadline = world.time + 5 SECONDS
		while(controller.working && world.time < deadline)
			sleep(0.2 SECONDS)
		if(role == "medic")
			DIMA_FOLLOW_CHECK(controller.last_scanned_patient == leader, "Medic did not scan the ally without a heal order")
		else
			DIMA_FOLLOW_CHECK(patient.reagents.has_reagent("bicaridine") || patient.getBruteLoss() < 18 || !patient.is_bleeding(), "[role] did not apply owned medicine")
		controller.medical_call(list("Медик!"))
		DIMA_FOLLOW_CHECK(controller.next_medical_call == world.time + 2 MINUTES, "[role] medical speech cooldown was not two minutes")
		var/icon/appearance = getFlatIcon(bot, defdir = SOUTH, no_anim = TRUE)
		if(appearance)
			fcopy(appearance, "data/screenshots/dima-followup-[role].png")
		qdel(bot)
		leader.forceMove(get_step(center, WEST))

#undef DIMA_FOLLOW_CHECK
#endif
