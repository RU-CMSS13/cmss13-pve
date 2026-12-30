/obj/structure/prop/almayer/name_stencil/liberty
	name = "SS Liberty"
	icon_state = "l1"

/obj/structure/machinery/computer/crew/alt/clf
	faction = FACTION_CLF

/obj/structure/machinery/light/small/blue/liberty
	light_color = LIGHT_COLOR_BLUE

/obj/structure/machinery/light/small/blue/bridge/liberty
	name = "ship status indicator"
	desc = "A small indicator light wired into the ship's systems. It changes color to signal the current shipwide code."
	brightness = 1
	light_color = "#0090ff"

/obj/structure/machinery/light/small/blue/bridge/liberty/Initialize(mapload, ...)
	. = ..()
	set_light_on(TRUE)

	RegisterSignal(SSdcs, COMSIG_GLOB_SECURITY_LEVEL_CHANGED, PROC_REF(color_change))

/obj/structure/machinery/light/small/blue/bridge/liberty/proc/color_change(datum/source, new_color)
	SIGNAL_HANDLER
	var/obj/structure/machinery/light/small/blue/bridge/lampa = src
	switch(new_color)
		if(SEC_LEVEL_GREEN)
			set_light(l_color = "#0090ff")
			lampa.remove_filter("sprite_color")
		if(SEC_LEVEL_BLUE)
			set_light(l_color = "#c70f0f")
			lampa.add_filter("sprite_color", 1, list("type" = "color", "color" = "#C02526"))
		if(SEC_LEVEL_RED, SEC_LEVEL_DELTA)
			set_light(l_color = "#c70f0f")
			lampa.add_filter("sprite_color", 1, list("type" = "color", "color" = "#C02526"))

/obj/structure/machinery/light/small/red/without_offset/set_pixel_location()
	return

/obj/structure/machinery/light/double/blue/liberty
	light_color = LIGHT_COLOR_BLUE

/obj/item/storage/box/packet/m203_he
	name = "\improper M203 40mm HE grenade packet"
	desc = "It contains six M203 40mm HE grenades. Can only be used via a grenade launcher."
	storage_slots = 6
	icon_state = "nadeboxupp"
	packet_icon = "upp-p"
	content_type = /obj/item/explosive/grenade/high_explosive/impact

/obj/item/storage/box/packet/m203_inc
	name = "\improper M203 40mm incendiary grenade packet"
	desc = "It contains six M203 40mm incendiary grenades. Handle with care."
	storage_slots = 6
	icon_state = "nadeboxupp"
	packet_icon = "upp-p"
	content_type = /obj/item/explosive/grenade/incendiary/impact

/obj/item/storage/box/packet/stick
	name = "\improper Webley Mk15 stick grenade packet"
	desc = "It contains five Webley Mk15 high explosive stick grenades."
	packet_icon = "hedp-p"
	content_type = /obj/item/explosive/grenade/high_explosive/stick

/obj/item/ammo_box/magazine/M16/pve
	magazine_type = /obj/item/ammo_magazine/rifle/m16/extended/pve

/obj/item/ammo_box/magazine/automag
	name = "magazine box (VP70 x 16)"
	icon_state = "base_ar10"
	flags_equip_slot = SLOT_BACK
	overlay_ammo_type = "_reg"
	overlay_gun_type = "_m44"
	overlay_content = "_reg"
	num_of_magazines = 16
	magazine_type = /obj/item/ammo_magazine/pistol/highpower/automag

/obj/item/ammo_box/magazine/automag/empty
	empty = TRUE

/obj/item/storage/box/guncase/heavy/motiondetectors/clf
	name = "\improper motion detectors case"
	desc = "A case containing four individual handheld motion detectors."
	icon_state = "mdcase"
	storage_slots = 4
	can_hold = list(/obj/item/device/motiondetector/hacked/pmc)

/obj/item/storage/box/guncase/heavy/motiondetectors/clf/fill_preset_inventory()
	new /obj/item/device/motiondetector/hacked/clf(src)
	new /obj/item/device/motiondetector/upp/hacked/clf(src)
	new /obj/item/device/motiondetector/hacked/clf(src)
	new /obj/item/device/motiondetector/upp/hacked/clf(src)

/obj/item/clothing/head/uppcap/Initialize(mapload, new_protection[] = list(MAP_ICE_COLONY = ICE_PLANET_MIN_COLD_PROT))
	. = ..()
	// SS220 EDIT: CM-PVE #1255 UPP camouflage — conditional gamemode skin
	if(!(flags_atom & NO_SNOW_TYPE))
		select_gamemode_skin(type)
	update_icon()

/obj/item/clothing/head/uppcap/civi
	name = "\improper UL2c cap"
	icon_state = "upp_cap_civi"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/boonie
	name = "\improper UL5 hat"
	desc = "Standard issue soft brimmed hat for Territorial Guard units stationed in areas with extreme heat."
	icon = 'icons/obj/items/clothing/cm_hats.dmi'
	icon_state = "upp_boonie"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/boonie/canc
	name = "\improper boonie hat"
	desc = "A boonie hat in CANC uniform colors."
	icon_state = "canc_boonie"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/beret/naval
	name = "\improper UL4 Naval Infantry beret"
	desc = "A black beret worn by the UPP's Naval Infantry. Wear it with pride."
	icon = 'icons/obj/items/clothing/cm_hats.dmi'
	icon_state = "upp_beret_naval"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/beret/guerilla
	name = "\improper red beret"
	desc = "A red beret popular with communist revolutionaries."
	icon = 'icons/obj/items/clothing/cm_hats.dmi'
	icon_state = "upp_beret_revolution"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/beret
	name = "\improper UL3 beret"
	desc = "Standard issue beret of the UPP's military."
	icon_state = "upp_beret"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/beret/para
	name = "\improper UL6 Recon Infantry beret"
	desc = "A red beret worn by the UPP-SOF \"Rozbòjnik\" Group. Wear it with pride."
	icon = 'icons/obj/items/clothing/cm_hats.dmi'
	icon_state = "upp_beret_revolution"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/peaked
	name = "\improper UL3 peaked cap"
	desc = "Standard issue peaked service cap of the UPP's military."
	icon_state = "upp_peaked"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/peaked/police
	name = "\improper UL3 PaP peaked cap"
	desc = "Standard issue peaked cap of the People's Armed Police."
	icon_state = "upp_peaked_police"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/peaked/mss
	name = "\improper UL3 MSS peaked cap"
	desc = "Standard issue peaked cap of the Ministry of Space Security."
	icon_state = "upp_peaked_mss"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/peaked/canc
	name = "\improper CANC peaked cap"
	desc = "Standard issue peaked cap of the Chinese-Asian Nation Cooperative."
	icon_state = "canc_peaked"
	flags_atom = NO_SNOW_TYPE

/obj/item/clothing/head/uppcap/ushanka
	name = "\improper UL2 ushanka"
	desc = "Standard issue cold weather hat of the UPP's military."
	icon_state = "upp_ushanka"
	flags_atom = NO_SNOW_TYPE
	item_state = "upp_ushanka"
	var/tied = FALSE
	var/original_state = "upp_ushanka"
	flags_inv_hide = HIDEEARS

/obj/item/clothing/head/uppcap/ushanka/verb/flaps_up()
	set name = "Tie Up/Down"
	set category = "Object"
	set src in usr
	if(usr.is_mob_incapacitated())
		return

	tied = !tied
	if(tied)
		to_chat(usr, SPAN_NOTICE("You tie \the [src] up."))
		icon_state += "_up"
	else
		to_chat(usr, SPAN_NOTICE("You untie \the [src]."))
		icon_state = original_state



	update_clothing_icon(src) //Update the on-mob icon.

/obj/item/clothing/head/uppcap/ushanka/civi
	name = "\improper UL2c ushanka"
	icon_state = "upp_ushanka_civi"
	item_state = "upp_ushanka_civi"
	original_state = "upp_ushanka_civi"
	flags_inv_hide = HIDEEARS

/turf/open/floor/almayer/tcomms/glowing
	icon_state = "tcomms"
	light_color = "#2a9abf"
	light_range = 3

/turf/open/floor/almayer/tcomms/glowing/Initialize(mapload, ...)
	. = ..()
	set_light_on(TRUE)

/obj/structure/gun_rack/mar40/unloaded
	initial_stored = 2
	populate_type = /obj/item/weapon/gun/rifle/mar40/carbine/tactical/clf/unloaded

/obj/structure/gun_rack/m16/unloaded
	initial_stored = 2
	populate_type = /obj/item/weapon/gun/rifle/m16/tactical/unloaded

/obj/structure/closet/secure_closet/marine_personal/clf/spawn_gear()
	new /obj/item/clothing/under/colonist/clf(src)
	new /obj/item/clothing/under/colonist/clf/operative(src)
	new /obj/item/clothing/shoes/marine/civilian/knife(src)
	new /obj/item/clothing/accessory/patch/clf_patch(src)

/obj/structure/closet/secure_closet/marine_personal/clf/rifleman
	job = JOB_SQUAD_MARINE

/obj/structure/closet/secure_closet/marine_personal/clf/engineer
	job = JOB_SQUAD_ENGI

/obj/structure/closet/secure_closet/marine_personal/clf/corpsman
	job = JOB_SQUAD_MEDIC

/obj/structure/closet/secure_closet/marine_personal/clf/squad_leader
	job = JOB_SQUAD_LEADER

/obj/structure/closet/secure_closet/marine_personal/clf/squad_leader/spawn_gear()
	new /obj/item/clothing/under/colonist/clf(src)
	new /obj/item/clothing/under/colonist/clf/leader(src)
	new /obj/item/clothing/shoes/marine/civilian/knife(src)
	new /obj/item/clothing/accessory/patch/clf_patch(src)
	new /obj/item/clothing/accessory/clf_cape(src)

/obj/structure/closet/secure_closet/marine_personal/clf/corpsman/spawn_gear()
	new /obj/item/clothing/under/colonist/clf/medic(src)

/obj/effect/landmark/late_join/clf
	name = "clf late join"
	squad = SQUAD_CLF

/obj/structure/machinery/cm_vending/clothing/engi/clf
	name = "\improper WeyTech Section Engineering Equipment Rack"
	desc = "An automated rack hooked up to a colossal storage of standard-issue Engineering equipment."
	icon_state = "eng_gear"
	req_access = list(ACCESS_CLF_ENGINEERING)
	vendor_role = list(JOB_SQUAD_ENGI)
	vendor_theme = VENDOR_THEME_CLF

/obj/structure/machinery/cm_vending/clothing/engi/clf/get_listed_products(mob/user)
	return GLOB.cm_vending_clothing_clf_engi

/obj/structure/machinery/cm_vending/clothing/medic/clf
	name = "\improper ColMarTech Medical Gear Rack"
	vendor_theme = VENDOR_THEME_CLF
	req_access = list(ACCESS_CLF_MEDICAL)

/obj/structure/machinery/cm_vending/clothing/medic/clf/get_listed_products(mob/user)
	return GLOB.cm_vending_clothing_clf_medic

/obj/structure/machinery/cm_vending/gear/medic_chemical/clf
	name = "\improper ColMarTech Section Medical Chemical Rack"
	req_access = list(ACCESS_CLF_MEDICAL)
	vendor_theme = VENDOR_THEME_CLF

/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/clf
	name = "\improper WeyTech Surplus Uniform Vendor"
	desc = "An automated supply rack hooked up to a small storage of standard RMC uniforms."
	icon_state = "clf_gear"
	req_access = list(ACCESS_CLF_GENERAL)
	req_one_access = list()
	listed_products = list()
	hackable = TRUE
	vendor_theme = VENDOR_THEME_CLF

/obj/structure/machinery/cm_vending/sorted/uniform_supply/squad_prep/clf/populate_product_list(scale)
	listed_products = list(
		list("STANDARD EQUIPMENT", -1, null, null, null),
		list("CLF Synthetic Reset Key", 2, /obj/item/device/defibrillator/synthetic/clf, VENDOR_ITEM_REGULAR), // SS220 EDIT: faction synthetic reset key
		list("Beret", round(scale * 10), /obj/item/clothing/head/beret/cm/clf, VENDOR_ITEM_REGULAR),
		list("CLF Headband", round(scale * 10), /obj/item/clothing/head/headband/rebel, VENDOR_ITEM_REGULAR),
		list("USCM Utility Cap", round(scale * 10), /obj/item/clothing/head/cmcap, VENDOR_ITEM_REGULAR),
		list("UPP UL2 Cap", round(scale * 10), /obj/item/clothing/head/uppcap, VENDOR_ITEM_REGULAR),
		list("Radio Headset", round(scale * 10), /obj/item/device/radio/headset/almayer/marine/solardevils/clf, VENDOR_ITEM_REGULAR),
		list("Colonial Liberation Front Uniform", round(scale * 10), /obj/item/clothing/under/colonist/clf, VENDOR_ITEM_REGULAR),
		list("Fingerless Combat Gloves", round(scale * 10), /obj/item/clothing/gloves/marine/fingerless, VENDOR_ITEM_REGULAR),
		list("Combat Boots, Black", round(scale * 10), /obj/item/clothing/shoes/marine/civilian/knife, VENDOR_ITEM_REGULAR),

		list("WEBBINGS", -1, null, null),
		list("M3 Pattern Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Magazine Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/mag, VENDOR_ITEM_REGULAR),
		list("M3 Pattern Small Pouch Webbing", 2, /obj/item/clothing/accessory/storage/webbing/m3/small, VENDOR_ITEM_REGULAR),

		list("HELMET", -1, null, null),
		list("Armored Militia Cowl", 2, /obj/item/clothing/head/militia, VENDOR_ITEM_REGULAR),
		list("Armored Bucket", 2, /obj/item/clothing/head/militia/bucket, VENDOR_ITEM_RECOMMENDED),
		list("CLF Reinforced Helmet", 1, /obj/item/clothing/head/helmet/marine/veteran/ua_riot/clf, VENDOR_ITEM_REGULAR),
		list("CLF Wet Ops Helmet", 2, /obj/item/clothing/head/helmet/marine/veteran/clf, VENDOR_ITEM_REGULAR),
		list("CLF Wet Ops Riot Helmet", 2, /obj/item/clothing/head/helmet/marine/veteran/clf/riot, VENDOR_ITEM_REGULAR),
		list("CLF Wet Ops Heavy Helmet", 2, /obj/item/clothing/head/helmet/marine/veteran/clf/heavy, VENDOR_ITEM_REGULAR),

		list("ARMOR", -1, null, null),
		list("Colonial Militia Hauberk", round(scale * 10), /obj/item/clothing/suit/storage/militia, VENDOR_ITEM_RECOMMENDED),
		list("Colonial Militia Partial Hauberk", round(scale * 10), /obj/item/clothing/suit/storage/militia/partial, VENDOR_ITEM_REGULAR),
		list("Colonial Militia Vest", round(scale * 10), /obj/item/clothing/suit/storage/militia/vest, VENDOR_ITEM_REGULAR),
		list("Colonial Militia Brace", round(scale * 10), /obj/item/clothing/suit/storage/militia/brace, VENDOR_ITEM_REGULAR),
		list("CLF-WP Raincover", round(scale * 10), /obj/item/clothing/suit/storage/jacket/marine/rmc/service/clf_wy/raincover, VENDOR_ITEM_REGULAR),
		list("CLF Repainted Body Armor", round(scale * 5), /obj/item/clothing/suit/storage/marine/veteran/ua_riot/clf, VENDOR_ITEM_REGULAR),
		list("CLF Hunter Rig", round(scale * 5), /obj/item/clothing/suit/storage/marine/veteran/ua_riot/clf/jacket, VENDOR_ITEM_REGULAR),

		list("BACKPACK", -1, null, null, null),
		list("Ammo Rack", round(scale * 5), /obj/item/storage/backpack/marine/ammo_rack, VENDOR_ITEM_REGULAR),
		list("Standard Backpack", round(scale * 10), /obj/item/storage/backpack, VENDOR_ITEM_REGULAR),
		list("Lightweight Combat Pack", round(scale * 5), /obj/item/storage/backpack/lightpack/five_slot, VENDOR_ITEM_REGULAR),

		list("BELTS", -1, null, null),
		list("M276 Pattern Ammo Load Rig", round(scale * 10), /obj/item/storage/belt/marine, VENDOR_ITEM_RECOMMENDED),
		list("Type 48 General Utility Pouch", round(scale * 10), /obj/item/storage/backpack/general_belt/upp, VENDOR_ITEM_REGULAR),
		list("M276 Pattern General Pistol Holster Rig", round(scale * 10), /obj/item/storage/belt/gun/m4a3, VENDOR_ITEM_REGULAR),

		list("POUCHES", -1, null, null, null),
		list("Flare Pouch (Full)", floor(scale * 5), /obj/item/storage/pouch/flare/rmc/full, VENDOR_ITEM_REGULAR),
		list("Large Magazine Pouch", floor(scale * 5), /obj/item/storage/pouch/magazine/large, VENDOR_ITEM_REGULAR),
		list("Large General Pouch", floor(scale * 5), /obj/item/storage/pouch/general/large, VENDOR_ITEM_REGULAR),
		list("Large Pistol Magazine Pouch", floor(scale * 5), /obj/item/storage/pouch/magazine/pistol/large, VENDOR_ITEM_REGULAR),
		list("Sidearm Holster", floor(scale * 5), /obj/item/storage/pouch/pistol, VENDOR_ITEM_REGULAR), // SS220 EDIT: source tether holster
		list("Sidearm Carrier", floor(scale * 5), /obj/item/storage/pouch/pistol/mag_carrier, VENDOR_ITEM_REGULAR), // SS220 EDIT: source magazine carrier
		list("Explosive Pouch", floor(scale * 2), /obj/item/storage/pouch/explosive, VENDOR_ITEM_REGULAR),
		list("Sling Pouch", floor(scale * 2), /obj/item/storage/pouch/sling, VENDOR_ITEM_REGULAR),

		list("MASK", -1, null, null, null),
		list("Gasmask", round(scale * 15), /obj/item/clothing/mask/gas, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS", -1, null, null, null),
		list("Ballistic goggles", round(scale * 10), /obj/item/clothing/glasses/mgoggles/upp, VENDOR_ITEM_REGULAR),
		list("Prescription ballistic goggles", round(scale * 10), /obj/item/clothing/glasses/mgoggles/upp/prescription, VENDOR_ITEM_REGULAR),
		list("Firearm Lubricant", round(scale * 15), /obj/item/prop/helmetgarb/gunoil, VENDOR_ITEM_REGULAR),
		list("Colonial Liberation Front Shoulder Patch", round(scale * 15), /obj/item/clothing/accessory/patch/clf_patch, VENDOR_ITEM_REGULAR),
		list("Bedroll", round(scale * 20), /obj/item/roller/bedroll, VENDOR_ITEM_REGULAR),
		list("Canteen", round(scale * 20), /obj/item/reagent_container/food/drinks/flask/canteen, VENDOR_ITEM_REGULAR),
		)

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/clf
	name = "\improper WeyTech Automated Utilities Section Vendor"
	desc = "An automated supply rack hooked up to a small storage of various utilities and tools. Can be accessed by any Royal Marine."
	req_access = list(ACCESS_CLF_GENERAL)
	req_one_access = list()
	listed_products = list()
	hackable = TRUE
	vendor_theme = VENDOR_THEME_CLF

/obj/structure/machinery/cm_vending/sorted/cargo_guns/squad/clf/populate_product_list(scale)
	listed_products = list(
		list("FOOD", -1, null, null),
		list("Wrapped Makeshift Meal", round(scale * 5), /obj/item/mre_food_packet/clf, VENDOR_ITEM_REGULAR),

		list("MEDICAL", -1, null, null),
		list("Gauze", round(scale * 10), /obj/item/stack/medical/bruise_pack, VENDOR_ITEM_REGULAR),
		list("Ointment", round(scale * 10), /obj/item/stack/medical/ointment, VENDOR_ITEM_REGULAR),
		list("Trauma Treatment Pack", round(scale * 15), /obj/item/stack/medical/advanced/bruise_pack, VENDOR_ITEM_REGULAR),
		list("Burn Treatment Pack", round(scale * 15), /obj/item/stack/medical/advanced/ointment, VENDOR_ITEM_REGULAR),
		list("Splints", round(scale * 15), /obj/item/stack/medical/splint, VENDOR_ITEM_REGULAR),
		list("Emergency Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/emergency, VENDOR_ITEM_REGULAR),
		list("Bicaridine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/bicaridine, VENDOR_ITEM_REGULAR),
		list("Kelotane Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/kelotane, VENDOR_ITEM_REGULAR),
		list("Tricordrazine Autoinjector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tricord, VENDOR_ITEM_REGULAR),
		list("Tramadol Injector", round(scale * 15), /obj/item/reagent_container/hypospray/autoinjector/tramadol, VENDOR_ITEM_REGULAR),

		list("EXPLOSIVES", -1, null, null),
		list("Plastic Explosives", round(scale * 1), /obj/item/explosive/plastic, VENDOR_ITEM_REGULAR),
		list("Breaching Charge", round(scale * 1), /obj/item/explosive/plastic/breaching_charge, VENDOR_ITEM_REGULAR),

		list("FLARE AND LIGHT", -1, null, null),
		list("Combat Flashlight", round(scale * 10), /obj/item/device/flashlight/combat, VENDOR_ITEM_REGULAR),
		list("R52 Marking Flare Pack", round(scale * 10), /obj/item/storage/box/flare/upp, VENDOR_ITEM_REGULAR),

		list("SIDEARMS", -1, null, null),
		list("HG 44 'Automag' Pistol", round(scale * 2), /obj/item/weapon/gun/pistol/highpower/automag/unloaded, VENDOR_ITEM_REGULAR),

		list("MISCELLANEOUS", -1, null, null),
		list("Fire Extinguisher (Portable)", round(scale * 2), /obj/item/tool/extinguisher/mini, VENDOR_ITEM_REGULAR),
		list("Roller Bed", round(scale * 2), /obj/item/roller, VENDOR_ITEM_REGULAR),
		list("Machete Scabbard (Full)", round(scale * 5), /obj/item/storage/large_holster/machete/full, VENDOR_ITEM_REGULAR),
		list("2155 Pattern Entrenching Tool", round(scale * 2), /obj/item/tool/shovel/etool/rmc/folded, VENDOR_ITEM_REGULAR),
		list("Binoculars", round(scale * 2), /obj/item/device/binoculars/civ, VENDOR_ITEM_REGULAR),
		list("Rail Flashlight", round(scale * 5), /obj/item/attachable/flashlight, VENDOR_ITEM_REGULAR),
		list("Two-point Sling", round(scale * 2), /obj/item/attachable/sling, VENDOR_ITEM_REGULAR),
		list("KA-BAR Utility Knife", round(scale * 25), /obj/item/weapon/knife/marine/kabar, VENDOR_ITEM_REGULAR),
		)

/datum/squad/marine/clf
	name = SQUAD_CLF
	chat_color = "#6f679c"
	minimap_color = MINIMAP_SQUAD_CLF
	use_stripe_overlay = FALSE
	radio_freq = CLF_FREQ
	usable = TRUE
	access = list(ACCESS_CLF_GENERAL)
	faction = FACTION_CLF

/datum/squad/marine/clf/New()
	. = ..()

	UnregisterSignal(SSdcs, COMSIG_GLOB_PLATOON_NAME_CHANGE, PROC_REF(rename_platoon))

/datum/job/marine/engineer/ai/clf
	total_positions = 1
	spawn_positions = 1
	title = JOB_SQUAD_ENGI_CLF
	flags_startup_parameters = ROLE_ADD_TO_DEFAULT|ROLE_ADD_TO_SQUAD
	gear_preset = /datum/equipment_preset/uscm/clf/eng
	job_options = null
	supervisors = "the cell leader and cell command"
	entry_message_body = "You are an experienced engineer in your cell. Having rich experience as an engineer from the colony, as well as extensive combat experience, you bring a lot of benefits to your cell. <br> You are also responsible for communications both on the planet during operations and on your home ship."

/obj/effect/landmark/start/marine/engineer/clf
	name = JOB_SQUAD_ENGI_CLF
	squad = SQUAD_CLF
	job = /datum/job/marine/engineer/ai/clf

/datum/job/marine/leader/ai/clf
	title = JOB_SQUAD_LEADER_CLF
	gear_preset = /datum/equipment_preset/uscm/clf/sl
	job_options = null
	supervisors = "the cell command"
	entry_message_body = "You are the leader of your cell. Give orders, complete your tasks, but always remember that <b>you and your guys are one team</b>.<br>You don't like the rigor of the entire army, so you shouldn't torment your people with formations and demands to take something specific if the task doesn't require it. "

/obj/effect/landmark/start/marine/leader/clf
	name = JOB_SQUAD_LEADER_CLF
	squad = SQUAD_CLF
	job = /datum/job/marine/leader/ai/clf

/datum/job/marine/medic/ai/clf
	title = JOB_SQUAD_MEDIC_CLF
	gear_preset = /datum/equipment_preset/uscm/clf/med
	job_options = null
	supervisors = "the cell leader and cell command"
	entry_message_body = "You are an experienced medic in your cell. You have a lot of combat and medical experience behind you.<br>Unfortunately, your only problem as a doctor is the lack of medicine for long-term operations."

/obj/effect/landmark/start/marine/medic/clf
	name = JOB_SQUAD_MEDIC_CLF
	squad = SQUAD_CLF
	job = /datum/job/marine/medic/ai/clf

/datum/job/marine/standard/ai/clf
	title = JOB_SQUAD_MARINE_CLF
	total_positions = 4
	spawn_positions = 4
	gear_preset = /datum/equipment_preset/uscm/clf
	job_options = null
	supervisors = "the cell leader and cell command"
	entry_message_body = "You are an ordinary fighter in your cell. You don't have any specific functions in the squad, so you can be anyone and anything.<br> There makes no difference whether you were an experienced veteran who left the army after the Xibou massacre, or were an ordinary volunteer. Now you are an experienced rebel with a wealth of military experience behind you."

/obj/effect/landmark/start/marine/clf
	name = JOB_SQUAD_MARINE_CLF
	squad = SQUAD_CLF
	job = /datum/job/marine/standard/ai/clf

/datum/equipment_preset/uscm/clf
	name = "Colonial Liberation Front, Insurgent"
	paygrades = list(PAY_SHORT_REB = JOB_PLAYTIME_TIER_0)
	languages = list(LANGUAGE_JAPANESE, LANGUAGE_RUSSIAN)
	role_comm_title = "Insurgent"
	access = list(ACCESS_CLF_GENERAL)
	faction_group = FACTION_LIST_CLF
	faction = FACTION_CLF
	idtype = /obj/item/card/id/dogtag
	assignment = JOB_SQUAD_MARINE_CLF
	rank = JOB_SQUAD_MARINE
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE
	skills = /datum/skills/clf_special_forces/regular

/datum/equipment_preset/uscm/clf/eng
	name = "Colonial Liberation Front, Network Operator"
	paygrades = list(PAY_SHORT_OPR = JOB_PLAYTIME_TIER_0)
	role_comm_title = "Operator"
	access = list(ACCESS_CLF_GENERAL, ACCESS_CLF_ENGINEERING, ACCESS_CLF_FLIGHT)
	assignment = JOB_SQUAD_ENGI_CLF
	rank = JOB_SQUAD_ENGI
	skills = /datum/skills/clf_special_forces/regular/combat_engineer

/datum/equipment_preset/uscm/clf/med
	name = "Colonial Liberation Front, Sawbones"
	paygrades = list(PAY_SHORT_CDOC = JOB_PLAYTIME_TIER_0)
	role_comm_title = "Sawbones"
	access = list(ACCESS_CLF_GENERAL, ACCESS_CLF_MEDICAL)
	assignment = JOB_SQUAD_MEDIC_CLF
	rank = JOB_SQUAD_MEDIC
	skills = /datum/skills/clf_special_forces/regular/combat_medic

/datum/equipment_preset/uscm/clf/sl
	name = "Colonial Liberation Front, Cell Leader"
	paygrades = list(PAY_SHORT_REBC = JOB_PLAYTIME_TIER_0)
	role_comm_title = "Cell Leader"
	access = list(ACCESS_CLF_GENERAL, ACCESS_CLF_MEDICAL, ACCESS_CLF_ENGINEERING, ACCESS_CLF_SECURITY, ACCESS_CLF_ARMORY, ACCESS_CLF_FLIGHT, ACCESS_CLF_LEADERSHIP)
	assignment = JOB_SQUAD_LEADER_CLF
	rank = JOB_SQUAD_LEADER
	skills = /datum/skills/clf_special_forces/regular/team_leader

/obj/item/weapon/gun/pistol/highpower/automag/unloaded
	current_mag = null

/obj/item/weapon/gun/rifle/mar40/carbine/tactical/clf
	starting_attachment_types = null

/obj/item/weapon/gun/rifle/mar40/carbine/tactical/clf/unloaded
	current_mag = null

/obj/item/weapon/gun/rifle/m16/tactical
	desc = "Chambered in 5.56x45mm, popular on the Frontier for home defense and hunting. This one has been equipped with an after-market ammo-counter."
	flags_gun_features = GUN_AMMO_COUNTER|GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_AUTO_EJECT_CASINGS

/obj/item/weapon/gun/rifle/m16/tactical/unloaded
	current_mag = null

/obj/item/ammo_magazine/rifle/m16/extended/pve
	name = "\improper M16 extended magazine"
	desc = "An FMJ 5.56x45mm magazine for the M16 assault rifle and its clones. Holds 80 rounds."
	max_rounds = 80

/obj/item/clothing/head/beret/cm/clf
	name = "\improper Colonial Liberation Front beret"
	desc = "A repurposed captured police beret, with a CLF insignia mounted on place where police cockade would usually sit."
	icon_state = "CLF_beret"

/obj/item/device/motiondetector/upp/hacked/clf
	name = "hacked UDO-58 motion detector"
	desc = "Ustroystvo Dalnego Obnaruzhenia/Long Range Detection Device. A military grade, hand-held motion detection device designed not long after its analogue in the USCM was developed. The device can penetrate most anything and has an approximate range of 28 meters. Can also be utilized to scan vehicle interiors. This one is programmed to operate with CLF IFF."
	iff_signal = FACTION_CLF

/obj/item/device/radio/headset/almayer/marine/solardevils/clf
	name = "CLF headset"
	desc = "A special headset used by Colonial Liberation Front."
	icon_state = "uscm_headset"
	item_state = "uscm_headset"
	frequency = CLF_FREQ
	misc_tracking = TRUE
	minimap_type = MINIMAP_FLAG_CLF
	hud_type = list(MOB_HUD_FACTION_CLF)
	inbuilt_tracking_options = list(
		"Cell Leader" = TRACKER_SL,
		"Landing Zone" = TRACKER_LZ
	)

/obj/item/clothing/suit/storage/jacket/marine/rmc/service/clf_wy/raincover
	name = "\improper Плащ-палатка CLF-WP"
	desc = "Дождевик из плотной ткани, используемый рядовым составом Ячейки CLF-WP."
	icon = 'modular/clf/icons/clf_wy_suit.dmi'
	item_icons = list(WEAR_JACKET = 'modular/clf/icons/clf_wy_suit_worn.dmi')
	icon_state = "clf_raincover"
	item_state = "clf_raincover"
	item_state_slots = list(WEAR_JACKET = "clf_raincover")
	uniform_restricted = null
	flags_armor_protection = BODY_FLAG_CHEST|BODY_FLAG_GROIN
	armor_melee = CLOTHING_ARMOR_LOW
	armor_bullet = CLOTHING_ARMOR_LOW
	armor_laser = CLOTHING_ARMOR_LOW
	armor_energy = CLOTHING_ARMOR_NONE
	armor_bomb = CLOTHING_ARMOR_LOW
	armor_bio = CLOTHING_ARMOR_LOW
	armor_rad = CLOTHING_ARMOR_LOW

/obj/item/clothing/head/helmet/marine/veteran/ua_riot/clf
	name = "CLF reinforced helmet"
	item_state = "ua_riot"
	item_state_slots = list(WEAR_HEAD = "ua_riot")

/obj/item/defenses/handheld/sentry/clf
	name = "handheld UA 520-C sentry gun"
	desc = "A compact version of the UPPA defenses. Designed for quick deployment of the associated type in the field."
	icon = 'icons/obj/structures/machinery/defenses/clf_defenses.dmi'
	icon_state = "Normal uac_sentry_handheld"
	defense_type = /obj/structure/machinery/defenses/sentry/clf

/obj/item/defenses/handheld/planted_flag/clf
	name = "handheld CLF planted flag"
	desc = "A compact version of the CLF defenses. Designed for deployment in the field."
	icon = 'icons/obj/structures/machinery/defenses/clf_defenses.dmi'
	icon_state = "CLF planted_flag_handheld"
	deployment_time = 5 SECONDS
	defense_type = /obj/structure/machinery/defenses/planted_flag/clf

/obj/effect/essentials_set/clf_engi
	spawned_gear_list = list(
		/obj/item/clothing/glasses/welding/superior,
		/obj/item/tool/shovel/etool/folded,
		/obj/item/device/lightreplacer,
		/obj/item/weapon/gun/smg/nailgun/compact/tactical,
		/obj/item/device/sentry_computer,
	)

GLOBAL_LIST_INIT(cm_vending_clothing_clf_engi, list(
		list("ENGINEERING SET (MANDATORY)", 0, null, null, null),
		list("Essential Engineering Set", 0, /obj/effect/essentials_set/clf_engi, MARINE_CAN_BUY_ESSENTIALS, VENDOR_ITEM_MANDATORY),

		list("HANDHELD DEFENSE (CHOOSE 1)", 0, null, null, null),
		list("JIMA Planted Flag", 0, /obj/item/defenses/handheld/planted_flag/clf, MARINE_CAN_BUY_ATTACHMENT, VENDOR_ITEM_MANDATORY),
		list("UA 571-C Sentry Gun", 0, /obj/item/defenses/handheld/sentry/clf, MARINE_CAN_BUY_ATTACHMENT, VENDOR_ITEM_MANDATORY),

		list("ENGINEERING SUPPLIES", 0, null, null, null),
		list("Super-Capacity Power Cell", 10, /obj/item/cell/super, null, VENDOR_ITEM_REGULAR),
		list("Hyper-Capacity Power Cell", 15, /obj/item/cell/hyper, null, VENDOR_ITEM_REGULAR),
		list("Metal x10", 5, /obj/item/stack/sheet/metal/small_stack, null, VENDOR_ITEM_RECOMMENDED),
		list("Plasteel x10", 7, /obj/item/stack/sheet/plasteel/small_stack, null, VENDOR_ITEM_RECOMMENDED),
		list("Sandbags x25", 10, /obj/item/stack/sandbags_empty/half, null, VENDOR_ITEM_REGULAR),
		list("Plastic Explosive", 3, /obj/item/explosive/plastic, null, VENDOR_ITEM_REGULAR),
		list("Breaching Charge", 5, /obj/item/explosive/plastic/breaching_charge, null, VENDOR_ITEM_RECOMMENDED),
		list("ES-11 Mobile Fuel Canister", 4, /obj/item/tool/weldpack/minitank, null, VENDOR_ITEM_REGULAR),
		list("Nailgun Magazine (7x45mm)", 3, /obj/item/ammo_magazine/smg/nailgun, null, VENDOR_ITEM_REGULAR),
		list("Nailgun Magazine Box (x10)", 12, /obj/item/ammo_box/magazine/nailgun, null, VENDOR_ITEM_REGULAR),

		list("EXPLOSIVES", 0, null, null, null),
		list("M40 HEDP High Explosive Packet (x3 grenades)", 10, /obj/item/storage/box/packet/high_explosive, null, VENDOR_ITEM_REGULAR),
		list("M40 HIDP Incendiary Packet (x3 grenades)", 15, /obj/item/storage/box/packet/incendiary, null, VENDOR_ITEM_REGULAR),
		list("M40 WPDP White Phosphorus Packet (x3 grenades)", 15, /obj/item/storage/box/packet/phosphorus, null, VENDOR_ITEM_REGULAR),
		list("M40 HSDP Smoke Packet (x3 grenades)", 5, /obj/item/storage/box/packet/smoke, null, VENDOR_ITEM_REGULAR),
		list("M20 Mine Box (x5 mines)", 15, /obj/item/storage/box/explosive_mines, null, VENDOR_ITEM_REGULAR),
		list("M40 MFHS Metal Foam Grenade", 5, /obj/item/explosive/grenade/metal_foam, null, VENDOR_ITEM_REGULAR),
		list("G2 Electroshock Grenade Packet (x3 grenades)",  20, /obj/item/storage/box/packet/sebb, null, VENDOR_ITEM_REGULAR),

		list("PRIMARY AMMUNITION", 0, null, null, null),
		list("M16 Incendiary Magazine (5.56x45mm)", 12, /obj/item/ammo_magazine/rifle/m16/incendiary, null, VENDOR_ITEM_REGULAR),
		list("M16 Toxin Magazine (10x20mm)", 16, /obj/item/ammo_magazine/rifle/m16/toxin, null, VENDOR_ITEM_REGULAR),
		list("M16 HEAP Magazine (10x20mm)", 20, /obj/item/ammo_magazine/rifle/m16/heap, null, VENDOR_ITEM_REGULAR),

		list("SIDEARM AMMUNITION", 0, null, null, null),
		list("HG 44 Heavy Magazine (.44)", 5, /obj/item/ammo_magazine/pistol/highpower/automag/heavy, null, VENDOR_ITEM_REGULAR),
		list("HG 44 Incendiary Magazine (.44)", 8, /obj/item/ammo_magazine/pistol/highpower/automag/incendiary, null, VENDOR_ITEM_REGULAR),
		list("HG 44 Toxin Magazine (.44)", 10, /obj/item/ammo_magazine/pistol/highpower/automag/toxin, null, VENDOR_ITEM_REGULAR),
		list("HG 44 Wall-Penetrating Magazine (.44)", 12, /obj/item/ammo_magazine/pistol/highpower/automag/penetrating, null, VENDOR_ITEM_REGULAR),

		list("POUCHES (CHOOSE 2)", 0, null, null, null),
		list("Sidearm Holster", 0, /obj/item/storage/pouch/pistol, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR), // SS220 EDIT: source tether holster
		list("Sidearm Carrier", 0, /obj/item/storage/pouch/pistol/mag_carrier, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR), // SS220 EDIT: source magazine carrier
		list("Large Pistol Magazine Pouch", 0, /obj/item/storage/pouch/magazine/pistol/large, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Construction Pouch", 0, /obj/item/storage/pouch/construction, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Electronics Pouch (Full)", 0, /obj/item/storage/pouch/electronics/full, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Tools Pouch (Full)", 0, /obj/item/storage/pouch/tools/full, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Engineer kit Pouch", 0, /obj/item/storage/pouch/engikit, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),

		list("BELT (CHOOSE 1)", 0, null, null, null),
		list("Combat Toolbelt Rig", 0, /obj/item/storage/belt/gun/utility, MARINE_CAN_BUY_BELT, VENDOR_ITEM_RECOMMENDED),
		list("Tactical Toolbelt Rig", 0, /obj/item/storage/belt/utility/tactical, MARINE_CAN_BUY_BELT, VENDOR_ITEM_REGULAR),
		list("Flare Gun Holster Rig", 0, /obj/item/storage/belt/gun/flaregun/full, MARINE_CAN_BUY_BELT, VENDOR_ITEM_REGULAR),
		list("Customized Nailgun Holster", 0, /obj/item/storage/belt/gun/m4a3/nailgun, MARINE_CAN_BUY_BELT, VENDOR_ITEM_REGULAR),

		list("ACCESSORIES (CHOOSE 1)", 0, null, null, null),
		list("Drop Pouch", 0, /obj/item/clothing/accessory/storage/droppouch, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_RECOMMENDED),
		list("Small Pouch", 0, /obj/item/clothing/accessory/storage/smallpouch, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("Waist Holster", 0, /obj/item/clothing/accessory/storage/holster/waist, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
	))

GLOBAL_LIST_INIT(cm_vending_clothing_clf_medic, list(

		list("BELT (CHOOSE 1)", 0, null, null, null),
		list("M276 Lifesaver Bag (Full)", 0, /obj/item/storage/belt/medical/lifesaver/standard/full, MARINE_CAN_BUY_BELT, VENDOR_ITEM_RECOMMENDED),
		list("M276 Medical Storage Rig (Full)", 0, /obj/item/storage/belt/medical/full, MARINE_CAN_BUY_BELT, VENDOR_ITEM_RECOMMENDED),

		list("POUCHES (CHOOSE 2)", 0, null, null, null),
		list("Autoinjector Pouch", 0, /obj/item/storage/pouch/autoinjector, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),
		list("Medical Kit Pouch", 0, /obj/item/storage/pouch/medkit, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),
		list("Pressurized Reagent Canister Pouch (Bicaridine)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/bicaridine, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),
		list("Pressurized Reagent Canister Pouch (Kelotane)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/kelotane, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),
		list("Pressurized Reagent Canister Pouch (Tricordrazine)", 0, /obj/item/storage/pouch/pressurized_reagent_canister/tricordrazine, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_RECOMMENDED),
		list("Vial Pouch (Full)", 0, /obj/item/storage/pouch/vials/full, MARINE_CAN_BUY_POUCH, VENDOR_ITEM_REGULAR),

		list("ACCESSORIES (CHOOSE 1)", 0, null, null, null),
		list("Brown Webbing Vest", 0, /obj/item/clothing/accessory/storage/black_vest/brown_vest, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_RECOMMENDED),
		list("Black Webbing Vest", 0, /obj/item/clothing/accessory/storage/black_vest, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("Shoulder Holster", 0, /obj/item/clothing/accessory/storage/holster, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("Webbing", 0, /obj/item/clothing/accessory/storage/webbing, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
		list("Drop Pouch", 0, /obj/item/clothing/accessory/storage/droppouch, MARINE_CAN_BUY_ACCESSORY, VENDOR_ITEM_REGULAR),
	))

/obj/structure/machinery/defenses/planted_flag/clf
	name = "CLF planted flag"
	desc = "A planted flag with the iconic CLF flag plastered all over it, you feel a burst of energy by its mere sight."
	icon = 'icons/obj/structures/machinery/defenses/clf_defenses.dmi'
	disassemble_time = 5 SECONDS
	health = 300
	health_max = 300
	area_range = 12
	handheld_type = /obj/item/defenses/handheld/planted_flag/clf
	defense_type = "CLF"
	selected_categories = list(
		SENTRY_CATEGORY_IFF = FACTION_CLF,
	)

/obj/structure/machinery/defenses/sentry/clf
	name = "\improper hacked UPPA 30-H sentry gun"
	desc = "A deployable, semi-automated turret with AI targeting capabilities. This is an older, modified model of the UPPA 32-H: its targeting routines and firing cycle are slower than modern sentries, but the reinforced frame and armor plating make it significantly more durable."
	icon = 'icons/obj/structures/machinery/defenses/clf_defenses.dmi'
	health = 350
	health_max = 350
	choice_categories = list(
		SENTRY_CATEGORY_IFF = list(FACTION_CLF, FACTION_COLONIST, SENTRY_FACTION_HUMAN),
	)

	selected_categories = list(
		SENTRY_CATEGORY_IFF = FACTION_CLF,
	)
	handheld_type = /obj/item/defenses/handheld/planted_flag/clf
	fire_delay = 3

/obj/item/ammo_magazine/pistol/highpower/automag/heavy
	name = "\improper HG 44 'Automag' heavy magazine (.44)"
	default_ammo = /datum/ammo/bullet/revolver/marksman
	ammo_band_color = REVOLVER_TIP_COLOR_HEAVY

/obj/item/ammo_magazine/pistol/highpower/automag/incendiary
	name = "\improper HG 44 'Automag' incendiary magazine (.44)"
	default_ammo = /datum/ammo/bullet/revolver/incendiary
	ammo_band_color = REVOLVER_TIP_COLOR_INCENDIARY

/obj/item/ammo_magazine/pistol/highpower/automag/toxin
	name = "\improper HG 44 'Automag' toxin magazine (.44)"
	default_ammo = /datum/ammo/bullet/revolver/marksman/toxin
	ammo_band_color = REVOLVER_TIP_COLOR_AP

/obj/item/ammo_magazine/pistol/highpower/automag/penetrating
	name = "\improper  HG 44 'Automag' wall-penetrating magazine (.44)"
	default_ammo = /datum/ammo/bullet/revolver/penetrating
	ammo_band_color = REVOLVER_TIP_COLOR_PENETRATING

/obj/item/ammo_magazine/rifle/m16/incendiary
	name = "\improper M16 incendiary magazine"
	desc = "An incendiary 5.56x45mm magazine for the M16 assault rifle and its clones. Holds 20 rounds."
	caliber = "5.56x45mm"
	default_ammo = /datum/ammo/bullet/rifle/m16/incendiary
	max_rounds = 40
	gun_type = /obj/item/weapon/gun/rifle/m16
	w_class = SIZE_MEDIUM
	ammo_band_color = AMMO_BAND_COLOR_INCENDIARY

/obj/item/ammo_magazine/rifle/m16/toxin
	name = "\improper M16 toxin magazine"
	desc = "An toxin 5.56x45mm magazine for the M16 assault rifle and its clones. Holds 20 rounds."
	caliber = "5.56x45mm"
	default_ammo = /datum/ammo/bullet/rifle/m16/ap/toxin
	max_rounds = 40
	gun_type = /obj/item/weapon/gun/rifle/m16
	w_class = SIZE_MEDIUM
	ammo_band_color = AMMO_BAND_COLOR_TOXIN

/obj/item/ammo_magazine/rifle/m16/heap
	name = "\improper M16 HEAP magazine"
	desc = "An HEAP 5.56x45mm magazine for the M16 assault rifle and its clones. Holds 20 rounds."
	caliber = "5.56x45mm"
	default_ammo = /datum/ammo/bullet/rifle/m16/heap
	max_rounds = 40
	gun_type = /obj/item/weapon/gun/rifle/m16
	w_class = SIZE_MEDIUM
	ammo_band_color = AMMO_BAND_COLOR_HEAP

/datum/ammo/bullet/rifle/m16/heap
	name = "high-explosive armor-piercing 5.56x45 rifle bullet"
	headshot_state = HEADSHOT_OVERLAY_HEAVY
	damage = 60
	penetration = ARMOR_PENETRATION_TIER_8
	shrapnel_chance = SHRAPNEL_CHANCE_TIER_3

/datum/ammo/bullet/rifle/m16/incendiary
	name = "incendiary 5.56x45 rifle bullet"
	damage_type = BURN
	damage = 35
	shrapnel_chance = 0
	flags_ammo_behavior = AMMO_BALLISTIC
	shell_speed = AMMO_SPEED_TIER_4
	accuracy = -HIT_ACCURACY_TIER_2
	damage_falloff = DAMAGE_FALLOFF_TIER_10

/datum/ammo/bullet/rifle/m16/ap/toxin
	name = "toxic 5.56x45 bullet"
	var/acid_per_hit = 7
	var/organic_damage_mult = 3

/datum/ammo/bullet/rifle/m16/ap/toxin/on_hit_mob(mob/M, obj/projectile/P)
	. = ..()
	M.AddComponent(/datum/component/status_effect/toxic_buildup, acid_per_hit)

/datum/ammo/bullet/rifle/m16/ap/toxin/on_hit_turf(turf/T, obj/projectile/P)
	. = ..()
	if(T.turf_flags & TURF_ORGANIC)
		P.damage *= organic_damage_mult

/datum/ammo/bullet/rifle/m16/ap/toxin/on_hit_obj(obj/O, obj/projectile/P)
	. = ..()
	if(O.flags_obj & OBJ_ORGANIC)
		P.damage *= organic_damage_mult
