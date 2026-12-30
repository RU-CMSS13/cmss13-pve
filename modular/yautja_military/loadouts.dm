/datum/equipment_preset/yautja/soldier
	name = "Yautja Military Caste Soldier (!DEATHSQUAD!)"
	assignment = JOB_MCASTE_SOLDIER
	rank = JOB_MCASTE_SOLDIER
	flags = EQUIPMENT_PRESET_EXTRA
	uses_special_name = TRUE // we got evil predator codenames at the function
	faction = FACTION_MILITARY_CASTE
	faction_group = list(FACTION_YAUTJA, FACTION_MILITARY_CASTE)
	skills = /datum/skills/yautja/soldier

	minimap_icon = "predator_soldier"

/datum/equipment_preset/yautja/soldier/load_status(mob/living/carbon/human/new_human)
	new_human.nutrition = NUTRITION_MAX

/datum/equipment_preset/yautja/soldier/load_name(mob/living/carbon/human/new_human, randomise)
	var/list/mcaste_names = list(
		"P'kya-uha",
		"K'var-de",
		"Vor'mekta",
		"Mar'cte",
		"Kuj-hade",
		"Mai-itaje",
		"Yu'var-at",
		"Kha'irat",
		"N'yaka-de",
		"Pt'mon-ad",
		"Dt'einou",
		"M'nor-itn",
		"Jal-khon'ir",
		"Nrak'ytara",
		"Hul'potl",
		"Na-ir'mon",
		"Er'mon-at",
		"Jeh'din",
		"Khal'irir",
		"Dae-sirat",
		"Mon'kal-at",
		"Yhi'ra-tem",
		"D'thelat",
		"Ir-paya",
		"An'khos-ir",
		"Vhe'talid",
		"Da'thol-ai",
		"Ve'kirad"
	)
	var/codename = pick(mcaste_names)
	new_human.change_real_name(new_human, codename)
	if(new_human.client?.check_whitelist_status(WHITELIST_YAUTJA)) // whitelisted players look more senior, no actual gear difference
		codename = ("Elite " + new_human.real_name)
		new_human.change_real_name(new_human, codename)

/datum/equipment_preset/yautja/soldier/load_gear(mob/living/carbon/human/new_human, client/mob_client)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yautja/hunter/soldier(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/chainshirt/hunter(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/yautja(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/armor/yautja/hunter/full/powered(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/yautja/hunter/knife/powered(new_human), WEAR_FEET)

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/yautja/military(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/flamer/yautja/deathsquad(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmacarbine(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/yautja(new_human), WEAR_WAIST)

	new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/snacks/mre_food/clf/meatpie(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/tool/yautja_cleaner(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmapistol(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/launcher/spike(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja/deathsquad(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja/deathsquad(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja/deathsquad(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/legcuffs/xeno_restraints/strong(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/handcuffs(new_human), WEAR_IN_BELT)

	new_human.equip_to_slot_or_del(new /obj/item/storage/mcaste_herb_container/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/medicomp/full(new_human), WEAR_L_STORE)

/datum/equipment_preset/yautja/soldier/enforcer
	name = "Yautja Military Caste Enforcer (!DEATHSQUAD!)"
	assignment = JOB_MCASTE_ENFORCER
	rank = JOB_MCASTE_ENFORCER

	minimap_icon = "predator_enforcer"

/datum/equipment_preset/yautja/soldier/enforcer/load_name(mob/living/carbon/human/new_human, randomise)
	var/list/mcaste_names = list(
		"P'kya-uha",
		"K'var-de",
		"Vor'mekta",
		"Mar'cte",
		"Kuj-hade",
		"Mai-itaje",
		"Yu'var-at",
		"Kha'irat",
		"N'yaka-de",
		"Pt'mon-ad",
		"Dt'einou",
		"M'nor-itn",
		"Jal-khon'ir",
		"Nrak'ytara",
		"Hul'potl",
		"Na-ir'mon",
		"Er'mon-at",
		"Jeh'din",
		"Khal'irir",
		"Dae-sirat",
		"Mon'kal-at",
		"Yhi'ra-tem",
		"D'thelat",
		"Ir-paya",
		"An'khos-ir",
		"Vhe'talid",
		"Da'thol-ai",
		"Ve'kirad"
	)
	var/codename = ("Enforcer " + pick(mcaste_names))
	new_human.change_real_name(new_human, codename)
	if(new_human.client?.check_whitelist_status(WHITELIST_YAUTJA)) // whitelisted players look more senior, no actual gear difference
		codename = ("High " + new_human.real_name)
		new_human.change_real_name(new_human, codename)


/datum/equipment_preset/yautja/soldier/enforcer/load_gear(mob/living/carbon/human/new_human, client/mob_client)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yautja/hunter/soldier(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/chainshirt/hunter(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/yautja(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/armor/yautja/hunter/full/powered/enforcer(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/yautja/hunter/knife/powered(new_human), WEAR_FEET)

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/yautja/military(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmacarbine(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/yautja_cannon_pack(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/yautja(new_human), WEAR_WAIST)

	new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/snacks/mre_food/clf/meatpie(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/tool/yautja_cleaner(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmapistol(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/launcher/spike(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/legcuffs/xeno_restraints/strong(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/handcuffs(new_human), WEAR_IN_BELT)

	new_human.equip_to_slot_or_del(new /obj/item/storage/mcaste_herb_container/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/medicomp/full(new_human), WEAR_L_STORE)

/datum/equipment_preset/yautja/soldier/low_threat
	name = "Yautja Military Caste Soldier (Weaker)"

/datum/equipment_preset/yautja/soldier/low_threat/load_gear(mob/living/carbon/human/new_human, client/mob_client)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yautja/hunter/soldier(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/chainshirt/hunter(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/yautja(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/armor/yautja/hunter/full/powered(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/yautja/hunter/knife/powered(new_human), WEAR_FEET)

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/yautja/military(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/flamer/yautja(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmarifle/military(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/yautja(new_human), WEAR_WAIST)

	new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/snacks/mre_food/clf/meatpie(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/tool/yautja_cleaner(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmapistol(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/launcher/spike(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/yautja(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/legcuffs/xeno_restraints/strong(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/handcuffs(new_human), WEAR_IN_BELT)

	new_human.equip_to_slot_or_del(new /obj/item/storage/mcaste_herb_container/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/medicomp/full(new_human), WEAR_L_STORE)

/datum/equipment_preset/yautja/soldier/enforcer/low_threat
	name = "Yautja Military Caste Enforcer (Weaker)"

/datum/equipment_preset/yautja/soldier/enforcer/low_threat/load_gear(mob/living/carbon/human/new_human, client/mob_client)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yautja/hunter/soldier(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/chainshirt/hunter(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/yautja(new_human), WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/armor/yautja/hunter/full/powered(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/yautja/hunter/knife/powered(new_human), WEAR_FEET)

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/yautja/military(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/yautja_cannon_pack(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmarifle/military(new_human), WEAR_J_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/yautja(new_human), WEAR_WAIST)

	new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/snacks/mre_food/clf/meatpie(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/bracer_attachments/wristblades(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/tool/yautja_cleaner(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/energy/yautja/plasmapistol(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/launcher/spike(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/legcuffs/xeno_restraints/strong(new_human), WEAR_IN_BELT)
	new_human.equip_to_slot_or_del(new /obj/item/restraint/handcuffs(new_human), WEAR_IN_BELT)

	new_human.equip_to_slot_or_del(new /obj/item/storage/mcaste_herb_container/full(new_human), WEAR_R_STORE)
	new_human.equip_to_slot_or_del(new /obj/item/storage/medicomp/full(new_human), WEAR_L_STORE)
