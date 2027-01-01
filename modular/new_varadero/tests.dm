#ifdef UNIT_TESTS
/datum/unit_test/new_varadero_port
#ifdef VARADERO_TESTS
	focus = TRUE
#endif

/datum/unit_test/new_varadero_port/Run()
	var/datum/map_config/config = allocate(/datum/map_config)
	if(!config.LoadConfig("maps/new_varadero_remap.json", TRUE, GROUND_MAP))
		Fail("Remap config did not load", __FILE__, __LINE__)
		return
	var/list/presets = config.survivor_types + config.synth_survivor_types + config.CO_survivor_types
	if(length(presets) != 18)
		Fail("Expected all 18 original survivor presets, got [length(presets)]", __FILE__, __LINE__)
	var/list/audited_types = list()
	for(var/preset_type as anything in presets)
		for(var/iteration in 1 to 4)
			var/mob/living/carbon/human/human = allocate(/mob/living/carbon/human)
			arm_equipment(human, preset_type)
			if(human.assigned_equipment_preset?.type != preset_type || !human.w_uniform || !human.shoes || !human.get_idcard())
				Fail("Incomplete equipment for [preset_type] iteration [iteration]", __FILE__, __LINE__)
			var/list/inventory = human.GetAllContents(searchDepth = 5)
			for(var/obj/item/item as anything in inventory)
				if(!istype(item) || !item.icon || !item.icon_state)
					continue
				if(!(item.icon_state in icon_states(item.icon)))
					Fail("Missing inventory: [item.type] [item.icon] / [item.icon_state]", __FILE__, __LINE__)
				if(audited_types[item.type])
					continue
				audited_types[item.type] = TRUE
				var/atom/old_location = item.loc
				item.forceMove(human)
				for(var/slot in list(WEAR_L_HAND, WEAR_R_HAND))
					var/image/held = item.get_mob_overlay(human, slot)
					if(held && held.icon_state && !(held.icon_state in icon_states(held.icon)) && GLOB.varadero_source_hand_states[slot][held.icon_state])
						Fail("Missing hand: [item.type] [slot] [held.icon] / [held.icon_state]", __FILE__, __LINE__)
				item.forceMove(old_location)
				for(var/obj/item/clothing/accessory/accessory in item.contents)
					var/image/worn_accessory = accessory.get_mob_overlay(human, istype(item, /obj/item/clothing/under) ? WEAR_BODY : WEAR_JACKET)
					if(worn_accessory?.icon_state && !(worn_accessory.icon_state in icon_states(worn_accessory.icon)))
						Fail("Missing accessory: [accessory.type] [worn_accessory.icon] / [worn_accessory.icon_state]", __FILE__, __LINE__)
			var/list/worn_items = list(WEAR_BODY = human.w_uniform, WEAR_JACKET = human.wear_suit, WEAR_HEAD = human.head, WEAR_BACK = human.back, WEAR_WAIST = human.belt, WEAR_FEET = human.shoes, WEAR_HANDS = human.gloves)
			for(var/slot in worn_items)
				var/obj/item/item = worn_items[slot]
				if(!item)
					continue
				var/image/overlay = item.get_mob_overlay(human, slot)
				if(!overlay || !(overlay.icon_state in icon_states(overlay.icon)))
					Fail("Missing worn: [item.type] [slot] [overlay?.icon] / [overlay?.icon_state]", __FILE__, __LINE__)
			human.regenerate_icons()
			if(iteration == 1)
				fcopy(getFlatIcon(human, no_anim = TRUE), "output/upstream-ports/varadero-survivor-[findtext("[preset_type]", "new_varadero_remap/") ? copytext("[preset_type]", findtext("[preset_type]", "new_varadero_remap/") + length("new_varadero_remap/")) : "synth"].png")
			qdel(human)
		CHECK_TICK
	log_world("VARADERO AUDIT: [length(presets)] presets, [length(audited_types)] item types, four equipment applications each")
#endif
