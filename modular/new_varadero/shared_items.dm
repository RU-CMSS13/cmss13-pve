/obj/item/tool/pen/multicolor/fountain
	desc = "A lavish testament to the ingenuity of Armat's craftsmanship, this fountain pen is a paragon of design and functionality. Detailed with golden accents and intricate mechanics, the pen allows for a swift change between a myriad of ink colors with a simple twist. A product of precision engineering, each mechanism inside the pen is designed to provide a seamless, effortless transition from one color to the next, creating an instrument of luxurious versatility."
	desc_lore = "More than just a tool for writing, Armat's fountain pen is a symbol of distinction and authority within the ranks of the United States Colonial Marine Corps (USCM). It is a legacy item, exclusively handed out to the top-tier command personnel, each pen a tribute to the recipient's leadership and dedication.\n \nArmat, renowned for their weapons technology, took a different approach in crafting this piece. The fountain pen, though seemingly a departure from their usual field, is deeply ingrained with the company's engineering philosophy, embodying precision, functionality, and robustness.\n \nThe golden accents are not mere embellishments; they're an identifier, setting apart these pens and their owners from the rest. The gold is meticulously alloyed with a durable metallic substance, granting it resilience to daily wear and tear. Such resilience is symbolic of the tenacity and perseverance required of USCM command personnel.\n \nEach pen is equipped with an intricate color changing mechanism, allowing the user to switch between various ink colors. This feature, inspired by the advanced targeting systems of Armat's weaponry, uses miniaturized actuators and precision-ground components to smoothly transition the ink flow. A simple twist of the pen's body activates the change, rotating the internal ink cartridges into place with mechanical grace, ready for the user's command.\n \nThe ink colors are not chosen arbitrarily. Each represents a different echelon within the USCM, allowing the pen's owner to write in the hue that corresponds with their rank or the rank of the recipient of their written orders. This acts as a silent testament to the authority of their words, as if each stroke of the pen echoes through the halls of USCM authority.\n \nDespite its ornate appearance, the pen is as robust as any Armat weapon, reflecting the company's commitment to reliability and durability. The metal components are corrosion-resistant, ensuring the pen's longevity, even under the challenging conditions often faced by USCM high command.\n \nThe fusion of luxury and utility, the blend of gold and metal, is an embodiment of the hard-won elegance of command, of the fusion between power and grace. It's more than a writing instrument - it's an emblem of leadership, an accolade to the dedication and strength of those who bear it. Armat's fountain pen stands as a monument to the precision, integrity, and courage embodied by the USCM's highest-ranking officers."
	name = "fountain pen"
	icon_state = "fountain_pen"
	item_state = "fountain_pen"
	item_state_slots = list(WEAR_AS_GARB = "fountain_pen")
	matter = list("metal" = 20, "gold" = 10)
	colour_list = list("red", "blue", "green", "yellow", "purple", "pink", "brown", "black", "orange") // Can add more colors as required

/obj/item/attachable/bayonet/antique
	AUTOWIKI_SKIP(TRUE)

	name = "\improper antique bayonet"
	desc = "An antique-style bayonet, has a long blade, wooden handle with brass fittings, reflecting historical craftsmanship."
	icon_state = "antique_bayonet"
	item_state = "antique_bayonet"
	attach_icon = "antique_bayonet_a"

/obj/item/attachable/bayonet/rmc_replica
	AUTOWIKI_SKIP(TRUE)

	name = "\improper L5 bayonet"
	desc = "The standard-issue bayonet of the RMC, it's dulled from heavy use."
	icon_state = "twe_bayonet"
	item_state = "twe_bayonet"
	attach_icon = "twe_bayonet_a"

/obj/item/attachable/bayonet/custom
	AUTOWIKI_SKIP(TRUE)

	name = "\improper M5 'Raven's Claw' tactical bayonet"
	desc = "A prototype bayonet-combat knife hybrid, engineered for close-quarters engagements and urban operations. Its rugged construction, quick-detach mechanism and deadly versatility make it a formidable tool."
	icon_state = "bayonet_custom"
	item_state = "bayonet_custom"
	attach_icon = "bayonet_custom_a"

/obj/item/attachable/bayonet/custom/red
	AUTOWIKI_SKIP(TRUE)

	desc = "A prototype bayonet-combat knife hybrid, engineered for close-quarters engagements and urban operations. Its rugged construction, quick-detach mechanism and deadly versatility make it a formidable tool. This version has been customized with a red grip and gold detailing, giving it a unique and distinctive appearance."
	icon_state = "bayonet_custom_red"
	item_state = "bayonet_custom_red"
	attach_icon = "bayonet_custom_red_a"

/obj/item/attachable/bayonet/custom/blue
	AUTOWIKI_SKIP(TRUE)

	desc = "A prototype bayonet-combat knife hybrid, engineered for close-quarters engagements and urban operations. Its rugged construction, quick-detach mechanism and deadly versatility make it a formidable tool. This version has been customized with a blue grip and gold detailing, giving it a unique and distinctive appearance."
	icon_state = "bayonet_custom_blue"
	item_state = "bayonet_custom_blue"
	attach_icon = "bayonet_custom_blue_a"

/obj/item/attachable/bayonet/custom/black
	AUTOWIKI_SKIP(TRUE)

	desc = "A prototype bayonet-combat knife hybrid, engineered for close-quarters engagements and urban operations. Its rugged construction, quick-detach mechanism and deadly versatility make it a formidable tool. This version has been customized with a black grip and gold detailing, giving it a unique and distinctive appearance."
	icon_state = "bayonet_custom_black"
	item_state = "bayonet_custom_black"
	attach_icon = "bayonet_custom_black_a"

/obj/item/attachable/bayonet/tanto
	AUTOWIKI_SKIP(TRUE)

	name = "\improper T9 tactical bayonet"
	desc = "Preferred by TWE colonial military forces in the Neroid Sector, the T9 is designed for urban combat with a durable tanto blade and quick-attach system, reflecting traditional Japanese blade influences. Occasionally seen in the hands of Colonial Liberation Front (CLF) forces, often stolen from TWE detachments and outposts across the sector."
	icon_state = "bayonet_tanto"
	item_state = "bayonet_tanto"
	attach_icon = "bayonet_tanto_a"

/obj/item/attachable/bayonet/tanto/blue
	AUTOWIKI_SKIP(TRUE)

	icon_state = "bayonet_tanto_alt"
	item_state = "bayonet_tanto_alt"
	attach_icon = "bayonet_tanto_alt_a"

/obj/item/attachable/extended_barrel/vented
	name = "AB-RVX extended compensator"
	desc = "A precision-engineered vented barrel extension used by various UA forces. Greatly improves accuracy, muzzle control, and projectile velocity, but reduces terminal damage due to pressure venting."
	desc_lore = "Designed by Armat Battlefield Systems under contract for the United Americas Colonial Marine Corps, the AB-RVX compensator is a general-purpose muzzle device intended primarily for rifles such as the M41A, though it has also been adapted for smaller-caliber weapons like the M39 submachine gun and the M10 auto pistol. Its extended ported design effectively reduces recoil and muzzle rise, enhancing shot stability and control during sustained fire. While the aggressive gas redirection slightly decreases impact force, the compensator improves overall accuracy. Due to its specialized application and manufacturing complexity."
	slot = "muzzle"
	icon = 'icons/obj/items/weapons/guns/attachments/barrel.dmi'
	icon_state = "ebarrel_vented"
	attach_icon = "ebarrel_vented_a"
	pixel_shift_y = 15
	hud_offset_mod = -3
	wield_delay_mod = WIELD_DELAY_FAST

/obj/item/attachable/extended_barrel/vented/Initialize(mapload, ...)
	. = ..()
	select_gamemode_skin(type)

/obj/item/attachable/extended_barrel/vented/select_gamemode_skin(expected_type, list/override_icon_state, list/override_protection)
	. = ..()
	var/new_attach_icon
	switch(SSmapping.configs[GROUND_MAP].camouflage_type)
		if("snow")
			attach_icon = new_attach_icon ? new_attach_icon : "s_" + attach_icon
			. = TRUE
		if("desert")
			attach_icon = new_attach_icon ? new_attach_icon : "d_" + attach_icon
			. = TRUE
		if("classic")
			attach_icon = new_attach_icon ? new_attach_icon : "c_" + attach_icon
			. = TRUE
		if("urban")
			attach_icon = new_attach_icon ? new_attach_icon : "u_" + attach_icon
			. = TRUE
	return .

/obj/item/attachable/extended_barrel/vented/New()
	..()
	accuracy_mod = HIT_ACCURACY_MULT_TIER_6
	damage_mod = -BULLET_DAMAGE_MULT_TIER_2
	recoil_mod = -RECOIL_AMOUNT_TIER_5

	damage_falloff_mod = -0.1
	accuracy_unwielded_mod = HIT_ACCURACY_MULT_TIER_6
	recoil_unwielded_mod = -RECOIL_AMOUNT_TIER_5
	velocity_mod = AMMO_SPEED_TIER_1

/obj/item/attachable/flashlight/under_barrel
	desc = "A flashlight, for rails, on guns. Can be toggled on and off. A better light source than standard M3 pattern armor lights. This one is set to be mounted to the underbarrel, press unique-action to switch its mount."
	slot = "under"
	pixel_shift_x = 15
	pixel_shift_y = 18

/obj/item/attachable/flashlight/under_barrel/unique_action(mob/user)
	to_chat(user, SPAN_NOTICE("You reconfigure [src] for a rail mount."))
	playsound(user, 'sound/machines/click.ogg', 25, 1)
	user.put_in_hands(new /obj/item/attachable/flashlight(user))
	qdel(src)

/obj/item/attachable/suppressor/sleek
	name = "compact suppressor"
	desc = "A lightweight, low-profile suppressor designed specifically for SMGs and sidearms. It dampens sound and muzzle flash while marginally improving stability and accuracy, though it slightly reduces projectile velocity and terminal damage."
	icon_state = "suppressor_sleek"
	slot = "muzzle"
	pixel_shift_y = 15
	attach_icon = "suppressor_sleek_a"
	hud_offset_mod = -3
	gun_traits = list(TRAIT_GUN_SILENCED)

/obj/item/attachable/suppressor/sleek/New()
	..()
	damage_falloff_mod = 0.1

/obj/item/clothing/gloves/marine/insulated
	name = "marine insulated gloves"
	desc = "These gloves will protect the wearer from electric shock."
	icon_state = "insulated"
	item_state = "insulated"
	siemens_coefficient = 0

/obj/item/weapon/gun/pistol/mod88
	name = "\improper 88 Mod 4 combat pistol"
	desc = "Standard issue USCM firearm. Also found in the hands of Weyland-Yutani PMC teams. Fires 9mm armor shredding rounds and is capable of 3-round burst."
	icon = 'icons/obj/items/weapons/guns/guns_by_faction/WY/pistols.dmi'
	icon_state = "_88m4" // to comply with css standards
	item_state = "_88m4"
	lineart_gun_icon = "type88"
	fire_sound = "88m4"
	firesound_volume = 20
	reload_sound = 'sound/weapons/gun_88m4_reload.ogg'
	unload_sound = 'sound/weapons/gun_88m4_unload.ogg'
	current_mag = /obj/item/ammo_magazine/pistol/mod88
	force = 8
	flags_gun_features = GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_ONE_HAND_WIELDED|GUN_AMMO_COUNTER
	attachable_allowed = list(
		/obj/item/attachable/suppressor,
		/obj/item/attachable/suppressor/sleek,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/heavy_barrel,
		/obj/item/attachable/compensator,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/flashlight/under_barrel,
		/obj/item/attachable/reflex,
		/obj/item/attachable/reddot,
		/obj/item/attachable/reddot/small,
		/obj/item/attachable/burstfire_assembly,
		/obj/item/attachable/lasersight,
		/obj/item/attachable/flashlight/grip,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/stock/mod88,
	)

/obj/item/weapon/gun/pistol/mod88/Initialize()
	. = ..()

/obj/item/weapon/gun/pistol/mod88/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 27, "muzzle_y" = 21,"rail_x" = 8, "rail_y" = 22, "under_x" = 21, "under_y" = 18, "stock_x" = 18, "stock_y" = 15)

/obj/item/weapon/gun/pistol/mod88/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_11)
	set_burst_amount(BURST_AMOUNT_TIER_3)
	set_burst_delay(FIRE_DELAY_TIER_11)
	accuracy_mult = BASE_ACCURACY_MULT
	accuracy_mult_unwielded = BASE_ACCURACY_MULT
	scatter = SCATTER_AMOUNT_TIER_7
	burst_scatter_mult = SCATTER_AMOUNT_TIER_7
	scatter_unwielded = SCATTER_AMOUNT_TIER_7
	damage_mult = BASE_BULLET_DAMAGE_MULT + BULLET_DAMAGE_MULT_TIER_4

/obj/item/ammo_magazine/pistol/mod88/penetrating
	name = "\improper 88M4 wall-penetrating magazine (9mm)"
	desc = "A wall-penetrating 9mm pistol magazine for the Mod88."
	default_ammo = /datum/ammo/bullet/pistol/ap/penetrating
	ammo_band_color = AMMO_BAND_COLOR_PENETRATING

/datum/equipment_preset/proc/add_survivor_rare_item(mob/living/carbon/human/new_human)
	var/random_rare_item = rand(1,444)
	switch(random_rare_item)
		if(1 to 4) // 2%
			new_human.equip_to_slot_or_del(new /obj/item/device/motiondetector/m717(new_human), WEAR_IN_BACK)
		if(5 to 8) // 2%
			new_human.equip_to_slot_or_del(new /obj/item/device/defibrillator/compact(new_human), WEAR_IN_BACK)
		if(9 to 16) // 4%
			new_human.equip_to_slot_or_del(new /obj/item/ammo_magazine/flamer_tank/survivor(new_human), WEAR_IN_BACK)
		if(17 to 26) // 5%
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/packet/high_explosive(new_human), WEAR_IN_BACK)
		if(27 to 38) // 6%
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/advanced/bruise_pack/upgraded(new_human), WEAR_IN_BACK)
		if(39 to 54) // 8%
			new_human.equip_to_slot_or_del(new /obj/item/stack/medical/advanced/ointment/upgraded(new_human), WEAR_IN_BACK)
		if(55 to 74) // 10%
			new_human.equip_to_slot_or_del(new /obj/item/storage/box/attachments(new_human), WEAR_IN_BACK)
		if(75 to 104) // 15%
			new_human.equip_to_slot_or_del(new /obj/item/storage/pouch/firstaid/ert(new_human), WEAR_R_STORE)
		if(105 to 144) // 20%
			new_human.equip_to_slot_or_del(new /obj/item/explosive/grenade/high_explosive/m15(new_human), WEAR_IN_BACK)
		if(145 to 194) // 25%
			new_human.equip_to_slot_or_del(new /obj/item/cell/hyper(new_human), WEAR_IN_BACK)
		if(195 to 254) // 30%
			new_human.equip_to_slot_or_del(new /obj/item/attachable/flashlight/grip(new_human), WEAR_IN_BACK)
		if(255 to 324) // 35%
			new_human.equip_to_slot_or_del(new /obj/item/stack/sheet/metal/medium_stack (new_human), WEAR_IN_BACK)
		if(325 to 444) // 45%
			new_human.equip_to_slot_or_del(new /obj/item/device/binoculars/civ(new_human), WEAR_IN_BACK)
/obj/item/tool/pen/multicolor
	name = "multicolor pen"
	desc = "A color switching pen!"
	var/list/colour_list = list("red", "blue", "black")
	var/current_colour_index = 1

/obj/item/tool/pen/multicolor/attack_self(mob/living/carbon/human/user)
	if(!on)
		return ..()

	current_colour_index = (current_colour_index % length(colour_list)) + 1
	pen_color = colour_list[current_colour_index]
	balloon_alert(user, "changed to [pen_color]")
	to_chat(user, SPAN_NOTICE("you twist the pen and change the ink color to [pen_color]."))
	if(clicky)
		playsound(user.loc, 'sound/items/pen_click_on.ogg', 100, 1, 5)
	update_pen_state()

/obj/item/attachable/stock/mod88
	AUTOWIKI_SKIP(TRUE)

	name = "\improper Mod 88 burst stock"
	desc = "Increases the fire rate and burst amount on the Mod 88. Some versions act as a holster for the weapon when un-attached. This is a test item and should not be used in normal gameplay (yet)."
	icon_state = "mod88_stock"
	attach_icon = "mod88_stock_a"
	wield_delay_mod = WIELD_DELAY_FAST
	flags_attach_features = NO_FLAGS
	hud_offset_mod = 4
	size_mod = 2
	melee_mod = 5

/obj/item/attachable/stock/mod88/New()
	..()
	accuracy_mod = HIT_ACCURACY_MULT_TIER_3
	recoil_mod = -RECOIL_AMOUNT_TIER_2
	scatter_mod = -SCATTER_AMOUNT_TIER_7
	burst_scatter_mod = -1
	burst_mod = BURST_AMOUNT_TIER_2
	delay_mod = -FIRE_DELAY_TIER_11
	movement_onehanded_acc_penalty_mod = -MOVEMENT_ACCURACY_PENALTY_MULT_TIER_4
	accuracy_unwielded_mod = HIT_ACCURACY_MULT_TIER_1
	recoil_unwielded_mod = -RECOIL_AMOUNT_TIER_5
	scatter_unwielded_mod = -SCATTER_AMOUNT_TIER_10
/obj/structure/machinery/power/apc/fully_broken/no_cell/north
	pixel_y = 32
	dir = 1

/obj/structure/machinery/landinglight/spoke
	icon_state = "lz_spoke_light_off"

/obj/structure/machinery/landinglight/spoke/turn_on()
	icon_state = "lz_spoke_light_on"
	set_light(3)

/obj/item/clothing/gloves/black_leather
	name = "stylish leather gloves"
	desc = "Supple, black leather gloves crafted from the finest leather. Stylish, durable, and ready for work or play."
	icon_state = "black_leather"
	item_state = "black"

/obj/effect/landmark/objective_landmark/close
	name = "close objective landmark"

/obj/effect/landmark/objective_landmark/medium
	name = "medium objective landmark"

/obj/effect/landmark/objective_landmark/science
	name = "science objective landmark"

/obj/effect/landmark/objective_landmark/far
	name = "far objective landmark"
