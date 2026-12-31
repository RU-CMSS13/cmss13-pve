#ifdef UNIT_TESTS
#define SQUAD_CHECK(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/dima_squad_specialists
#ifdef DIMA_FIRING_TESTS
	focus = TRUE
#endif

/datum/unit_test/dima_squad_specialists/Run()
	var/turf/center = locate(run_loc_floor_bottom_left.x + 12, run_loc_floor_bottom_left.y + 12, run_loc_floor_bottom_left.z)
	var/area/laboratory = allocate(/area)
	laboratory.requires_power = FALSE
	laboratory.temperature = T20C
	laboratory.pressure = ONE_ATMOSPHERE
	laboratory.gas_type = GAS_TYPE_AIR
	laboratory.base_lighting_alpha = 255
	for(var/turf/tile in range(10, center))
		var/turf/floor = new /turf/open/floor/plating(tile)
		floor.change_area(get_area(floor), laboratory)
		floor.luminosity = 1
	center = locate(center.x, center.y, center.z)
	var/mob/living/carbon/human/leader = allocate(/mob/living/carbon/human, get_step(center, WEST))
	leader.faction = FACTION_MARINE
	leader.skills = new /datum/skills/SL(leader)
	var/datum/dima_bot/engineer = GLOB.dima_bot_registry.spawn_bot(center, "technician")
	var/datum/dima_bot/medic = GLOB.dima_bot_registry.spawn_bot(get_step(center, NORTH), "medic")
	allocated += engineer.bot
	allocated += medic.bot
	GLOB.human_ai_brains -= engineer.brain
	GLOB.human_ai_brains -= medic.brain
	SQUAD_CHECK(engineer.claim(leader) && medic.claim(leader), "Cannot claim specialists")
	var/datum/component/dima_bot_controls/controls = leader.AddComponent(/datum/component/dima_bot_controls)
	controls.selected = null
	SQUAD_CHECK(length(controls.squad_members()) == 2, "Squad roster missing owned bots")
	SQUAD_CHECK(controls.dispatch_order("hold") && engineer.order == "hold" && medic.order == "hold", "Broadcast failed")
	SQUAD_CHECK(!controls.dispatch_order("demolish"), "Demolition broadcast allowed")
	controls.selected = medic
	SQUAD_CHECK(controls.dispatch_order("follow") && medic.order == "follow" && engineer.order == "hold", "Individual order leaked")
	SQUAD_CHECK(!medic.issue_order(leader, "demolish"), "Medic received demolition")
	engineer.issue_order(leader, "follow")
	var/turf/closed/wall/wall = new /turf/closed/wall(get_step(center, EAST))
	wall.hull = FALSE
	var/obj/item/explosive/plastic/charge = locate() in engineer.owned_items()
	charge.antigrief_protection = FALSE
	charge.timer = 60
	engineer.demolition_target = wall
	engineer.demolition_generation = engineer.order_generation
	engineer.demolition_step()
	SQUAD_CHECK(charge.active && charge.plant_target == wall && !(charge in engineer.owned_items()), "Native planting did not use real stock")
	qdel(charge)
	var/obj/limb/limb = leader.get_limb("chest")
	var/datum/wound/internal_bleeding/wound = new(0)
	limb.wounds += wound
	var/datum/component/dima_ib_consent/consent = leader.AddComponent(/datum/component/dima_ib_consent)
	consent.offer(medic)
	SQUAD_CHECK(!medic.operate_internal(leader, medic.order_generation), "Surgery began without consent")
	SQUAD_CHECK(consent.respond(leader, "no"), "Cannot decline")
	SQUAD_CHECK(!medic.operate_internal(leader, medic.order_generation) && medic.has_internal_wounds(leader), "Refusal ignored")
	var/obj/item/reagent_container/hypospray/autoinjector/iron/iron = locate() in medic.owned_items()
	SQUAD_CHECK(iron && medic.appropriate_medicine(leader, iron.reagents), "Declined patient not offered carried blood support")
	var/iron_before = iron.reagents.total_volume
	SQUAD_CHECK(medic.treat_patient(leader, medic.order_generation), "Refused patient not scanned")
	SQUAD_CHECK(medic.treat_patient(leader, medic.order_generation) && iron.reagents.total_volume < iron_before, "Refused patient did not receive actual iron")
	consent.answer = null
	SQUAD_CHECK(consent.respond(leader, "yes"), "Cannot accept")
	medic.prepare_ib_patient(leader, medic.order_generation)
	SQUAD_CHECK(istype(leader.buckled, /obj/structure/bed/roller), "Patient not placed on actual roller")
	leader.set_resting(TRUE, TRUE)
	leader.pain.feels_pain = FALSE
	var/limit = 12
	while(limit-- > 0 && (medic.has_internal_wounds(leader) || leader.incision_depths["chest"] != SURGERY_DEPTH_SURFACE))
		medic.operate_internal(leader, medic.order_generation)
	SQUAD_CHECK(!medic.has_internal_wounds(leader), "Native surgery failed to mend internal wound")
	SQUAD_CHECK(leader.incision_depths["chest"] == SURGERY_DEPTH_SURFACE, "Medic did not close incision")
#undef SQUAD_CHECK
#endif
