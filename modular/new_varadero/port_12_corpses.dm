//*****************************************************************************************************/


//*****************************************************************************************************/
// Civilians


//********* NEW VARADERO **************/

// LACN - Marines


// LACN - Marines


/datum/equipment_preset/corpse/new_varadero
	flags = EQUIPMENT_PRESET_STUB


/datum/equipment_preset/corpse/new_varadero/lacn_marine
	name = "Corpse - LACN - Unarmed Marine"
	assignment = JOB_LACN_MARINE
	faction = FACTION_LACN
	rank  = JOB_LACN_MARINE
	paygrades = list(PAY_SHORT_NE2 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/pfc
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,)


/datum/equipment_preset/corpse/new_varadero/lacn_marine/load_gear(mob/living/carbon/human/new_human)
	var/obj/item/clothing/under/marine/lacn/uniform = new()
	var/obj/item/clothing/accessory/ranks/navy/e2/pin = new()
	var/obj/item/clothing/accessory/patch/uasquare/uasquare_patch = new()
	uniform.attach_accessory(new_human,pin)
	uniform.attach_accessory(new_human,uasquare_patch)
	new_human.equip_to_slot_or_del(uniform, WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/lacn, WEAR_HEAD)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine/brown(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)


/datum/equipment_preset/corpse/new_varadero/lacn_marine/burst
	name = "Corpse - Burst - LACN - Unarmed Marine"
	xenovictim = TRUE


/datum/equipment_preset/corpse/new_varadero/lacn_marine_a
	name = "Corpse - LACN - Marine"
	assignment = JOB_LACN_MARINE
	faction = FACTION_LACN
	rank  = JOB_LACN_MARINE
	paygrades = list(PAY_SHORT_NE2 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/pfc
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,)


/datum/equipment_preset/corpse/new_varadero/lacn_marine_a/proc/spawn_pouch(mob/living/carbon/human/new_human)
	var/i = rand(1,6)
	switch(i)
		if (1)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_L_STORE)
		if (2)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/splint/random_amount(new_human), WEAR_IN_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/hypospray/autoinjector/tricord/random_amount(new_human), WEAR_IN_L_STORE)
		if (3)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/hypospray/autoinjector/bicaridine/random_amount(new_human), WEAR_IN_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/hypospray/autoinjector/tramadol/random_amount(new_human), WEAR_IN_L_STORE)
		if (4)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/hypospray/autoinjector/emergency(new_human), WEAR_IN_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_L_STORE)
		if (5)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/hypospray/autoinjector/kelotane/random_amount(new_human), WEAR_IN_L_STORE)
		if (6)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/splint/random_amount(new_human), WEAR_IN_L_STORE)


/datum/equipment_preset/corpse/new_varadero/lacn_marine_a/proc/spawn_fluff_item(mob/living/carbon/human/new_human)
	var/i = rand(1,5)
	switch(i)
		if (1)
			new_human.equip_to_slot_or_del(new /obj/item/storage/fancy/cigarettes/spirit(new_human), WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/matches(new_human), WEAR_IN_BACK)
		if (2)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/cans/souto/classic(new_human), WEAR_IN_BACK)
		if (3)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/drinks/cans/space_mountain_wind(new_human), WEAR_IN_BACK)
		if (4)
			new_human.equip_to_slot_or_del(new /obj/item/reagent_container/food/snacks/chocolatebar(new_human), WEAR_IN_BACK)


/datum/equipment_preset/corpse/new_varadero/lacn_marine_a/load_gear(mob/living/carbon/human/new_human)
	var/choice = rand(1,12)
	var/obj/item/clothing/under/marine/lacn/uniform = new()
	var/obj/item/clothing/accessory/ranks/navy/e2/pin = new()
	var/obj/item/clothing/accessory/patch/uasquare/uasquare_patch = new()
	uniform.attach_accessory(new_human,pin)
	uniform.attach_accessory(new_human,uasquare_patch)
	new_human.equip_to_slot_or_del(uniform, WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/marine/light/vest/lacn(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine/brown(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)
	spawn_pouch(new_human)
	spawn_fluff_item(new_human)

	switch(choice)
		if(1 to 4)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/lacn, WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/holster, WEAR_ACCESSORY)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
		if(5 to 6)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/big/fake(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/accessory/storage/holster(new_human), WEAR_ACCESSORY)
			new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/m20a/unloaded, WEAR_J_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/magazine(new_human), WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/backpack/lacn(new_human), WEAR_BACK)
		if(7)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/lacn/boonie, WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/pistol/m1911, WEAR_J_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/magazine, WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/pistol/m1911, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/pistol/m1911, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
		if(8 to 10)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/lacn/boonie, WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/big/new_bimex/black(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/l42a, WEAR_J_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/magazine(new_human), WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/l42a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/l42a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/l42a, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/backpack/lacn(new_human), WEAR_BACK)
		if(11 to 12)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/weapon/gun/rifle/m20a/unloaded, WEAR_J_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/magazine(new_human), WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/backpack/lacn(new_human), WEAR_BACK)
	..()


/datum/equipment_preset/corpse/new_varadero/lacn_marine_a/burst
	name = "Corpse - Burst - LACN - Marine"
	xenovictim = TRUE

//LACN - Medical


//LACN - Medical


/datum/equipment_preset/corpse/new_varadero/lacn_medic
	name = "Corpse - LACN - Medic"
	assignment = JOB_LACN_MEDIC
	faction = FACTION_LACN
	rank  = JOB_LACN_MEDIC
	paygrades = list(PAY_SHORT_NE3 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/combat_medic
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,ACCESS_CIVILIAN_LOGISTICS,ACCESS_CIVILIAN_MEDBAY,)


/datum/equipment_preset/corpse/new_varadero/lacn_medic/load_gear(mob/living/carbon/human/new_human)
	var/choice = rand(1,12)

	var/obj/item/clothing/under/marine/lacn/uniform = new()
	var/obj/item/clothing/accessory/ranks/navy/e3/pin = new()
	var/obj/item/clothing/accessory/patch/uasquare/uasquare_patch = new()
	uniform.attach_accessory(new_human,pin)
	uniform.attach_accessory(new_human,uasquare_patch)
	new_human.equip_to_slot_or_del(uniform, WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/marine/light/vest/lacn(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine/brown(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/medic(new_human), WEAR_HEAD)

	switch(choice)
		if(1 to 3)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/backpack/lacn(new_human), WEAR_BACK)
		if(4 to 7)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_BELT)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
		if(8 to 11)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_BELT)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/ointment/random_amount(new_human), WEAR_IN_BELT)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
		if(12)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn/partial(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/device/defibrillator, WEAR_IN_BACK)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/magazine, WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/rifle/m20a/heap/empty, WEAR_IN_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/backpack/lacn(new_human), WEAR_BACK)
	..()


/datum/equipment_preset/corpse/new_varadero/lacn_medic/burst
	name = "Corpse - Burst - LACN - Medic"
	xenovictim = TRUE


/datum/equipment_preset/corpse/new_varadero/doctor
	name = "Corpse - LACN - Medical Technician"
	assignment = JOB_LACN_DOCTOR
	faction = FACTION_LACN
	rank = JOB_LACN_DOCTOR
	paygrades = list(PAY_SHORT_NE5 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/doctor
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/silver
	access = list(ACCESS_CIVILIAN_PUBLIC,ACCESS_CIVILIAN_LOGISTICS,ACCESS_CIVILIAN_MEDBAY,)


/datum/equipment_preset/corpse/new_varadero/doctor/load_gear(mob/living/carbon/human/new_human)
	var/choice = rand(1,12)

	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/medic(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine/brown(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)

	switch(choice)
		if(1 to 4)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/hud/health(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/marine/light/vest(new_human), WEAR_JACKET)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_BELT)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/ointment/random_amount(new_human), WEAR_IN_BELT)
		if(5 to 8)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/hud/health(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/windbreaker/windbreaker_green(new_human), WEAR_JACKET)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_BELT)
		if(9 to 11)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/hud/health/prescription(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/labcoat/brown(new_human), WEAR_JACKET)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/bruise_pack/random_amount(new_human), WEAR_IN_BELT)
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/ointment/random_amount(new_human), WEAR_IN_BELT)
		if(12)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/hud/health(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/utility/white(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/marine/light/vest(new_human), WEAR_JACKET)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/medical/lifesaver/lacn/partial(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/device/defibrillator, WEAR_IN_BACK)
	..()


/datum/equipment_preset/corpse/new_varadero/doctor/burst
	name = "Corpse - Burst - LACN - Medical Technician"
	xenovictim = TRUE


// LACN - MP


// LACN - MP


/datum/equipment_preset/corpse/new_varadero/lacn_police
	name = "Corpse - LACN - Army Police"
	assignment = JOB_LACN_POLICE
	faction = FACTION_LACN
	rank  = JOB_LACN_POLICE
	paygrades = list(PAY_SHORT_NE6 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/MP
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,ACCESS_CIVILIAN_RESEARCH,ACCESS_CIVILIAN_ENGINEERING,ACCESS_CIVILIAN_LOGISTICS,ACCESS_CIVILIAN_BRIG,ACCESS_CIVILIAN_MEDBAY,ACCESS_CIVILIAN_COMMAND,)


/datum/equipment_preset/corpse/new_varadero/lacn_police/load_gear(mob/living/carbon/human/new_human)
	var/choice = rand(1,12)

	var/obj/item/clothing/under/marine/lacn/police/uniform = new()
	var/obj/item/clothing/accessory/ranks/navy/e6/pin = new()
	var/obj/item/clothing/accessory/armband/mp/mp_armband = new()
	uniform.attach_accessory(new_human,pin)
	uniform.attach_accessory(new_human,mp_armband)
	new_human.equip_to_slot_or_del(uniform, WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human))
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/marine/brown(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/storage/belt/security/MP/full(new_human), WEAR_WAIST)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/marine/light/vest/lacn/police(new_human), WEAR_JACKET)

	switch(choice)
		if(1 to 6)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/sechud(new_human), WEAR_EYES)
		if(7 to 10)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/lacn/socap(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/sechud(new_human), WEAR_EYES)
		if(11)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/sechud/prescription(new_human), WEAR_EYES)
		if(12)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/sechud/prescription(new_human), WEAR_EYES)
	..()


/datum/equipment_preset/corpse/new_varadero/lacn_police/burst
	name = "Corpse - Burst - LACN - Army Police"
	xenovictim = TRUE

// LACN - Flight crew


// LACN - Flight crew


/datum/equipment_preset/corpse/new_varadero/lacn_pilot
	name = "Corpse - LACN - Pilot"
	assignment = JOB_LACN_PILOT
	faction = FACTION_LACN
	rank  = JOB_LACN_PILOT
	paygrades = list(PAY_SHORT_NO1 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/pilot
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,ACCESS_CIVILIAN_RESEARCH,ACCESS_CIVILIAN_ENGINEERING,ACCESS_CIVILIAN_LOGISTICS,ACCESS_CIVILIAN_BRIG,ACCESS_CIVILIAN_MEDBAY,ACCESS_CIVILIAN_COMMAND,)


/datum/equipment_preset/corpse/new_varadero/lacn_pilot/load_gear(mob/living/carbon/human/new_human)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/pilot(new_human), WEAR_BODY)
	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yellow(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/jacket/marine/lacn/flight(new_human), WEAR_JACKET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/pilot(new_human), WEAR_HEAD)
	..()


/datum/equipment_preset/corpse/new_varadero/lacn_groundcrew
	name = "Corpse - LACN - Ground Crew"
	assignment = JOB_LACN_GROUND
	faction = FACTION_LACN
	rank  = JOB_LACN_GROUND
	paygrades = list(PAY_SHORT_NE4 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/crew_chief
	flags = EQUIPMENT_PRESET_START_OF_ROUND
	idtype = /obj/item/card/id/dogtag
	access = list(ACCESS_CIVILIAN_PUBLIC,ACCESS_CIVILIAN_ENGINEERING,ACCESS_CIVILIAN_LOGISTICS,)


/datum/equipment_preset/corpse/new_varadero/lacn_groundcrew/load_gear(mob/living/carbon/human/new_human)
	var/choice = rand(1,12)

	new_human.equip_to_slot_or_del(new /obj/item/device/radio/headset/almayer/sof/survivor_lacn(new_human), WEAR_L_EAR)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/shoes/marine/urban/knife(new_human), WEAR_FEET)
	new_human.equip_to_slot_or_del(new /obj/item/clothing/gloves/yellow(new_human), WEAR_HANDS)
	new_human.equip_to_slot_or_del(new /obj/item/storage/backpack/molle/lacn(new_human), WEAR_BACK)

	switch(choice)
		if(1 to 2)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/utility/red(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/glasses/sunglasses/big/fake(new_human), WEAR_EYES)
			new_human.equip_to_slot_or_del(new /obj/item/tool/extinguisher(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/req(new_human), WEAR_BODY)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/jacket/marine/lacn/flight(new_human), WEAR_JACKET)
		if(3 to 4)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/welding(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/utility(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/engi(new_human), WEAR_BODY)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/jacket/marine/vest(new_human), WEAR_JACKET)
		if(5 to 9)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/utility(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/storage/belt/utility(new_human), WEAR_WAIST)
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/electronics, WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/engi/alt(new_human), WEAR_BODY)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/webbing/brown/lacn(new_human), WEAR_JACKET)
		if(10 to 12)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/head/helmet/marine/lacn/utility/white(new_human), WEAR_HEAD)
			new_human.equip_to_slot_or_del(new /obj/item/storage/fancy/cigarettes/spirit(new_human), WEAR_R_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/matches(new_human), WEAR_L_STORE)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/under/marine/lacn/engi(new_human), WEAR_BODY)
			new_human.equip_to_slot_or_del(new /obj/item/clothing/suit/storage/jacket/marine/vest(new_human), WEAR_JACKET)
	..()


/datum/equipment_preset/corpse/new_varadero/lacn_groundcrew/burst
	name = "Corpse - Burst - LACN - Ground Crew"
	xenovictim = TRUE
