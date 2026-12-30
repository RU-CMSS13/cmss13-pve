/obj/item/ammo_box/magazine/mk1/large/m20
	name = "magazine box (M20A x 32)"
	magazine_type = /obj/item/ammo_magazine/rifle/m20a

/obj/item/weapon/gun/rifle/l42a/old
	name = "\improper XM24A pulse rifle"
	desc = "XM24A was developed by Lindenthal-Ehrenfeld Militärindustrie under the designation of L42. It is currently undergoing field-testing in the USCMC as a marskman rifle replacement."
	current_mag = /obj/item/ammo_magazine/rifle/l42a/heap
	fire_sound = 'sound/weapons/gun_carbine.ogg'
	starting_attachment_types = list(/obj/item/attachable/stock/carbine, /obj/item/attachable/scope/mini)
	map_specific_decoration = FALSE

/obj/item/clothing/accessory/patch/france
	name = "french insignia patch"
	desc = "A fire-resistant shoulder patch with the flag of France, an independant nation found on Earth and their minor interstellar colonies."
	icon_state = "french"

/turf/open/floor/wood/color_a39898
	color = "#A39898"

/obj/item/explosive/mine/fzd91/strong
	explosive_power = 210
	explosive_falloff = 100

/obj/structure/ore_box/alt/alt_2
	icon_state = "orebox_alt_3"

/obj/structure/ore_box/alt/metal_container_colorable
	name = "metal container"
	desc = "A heavy metal container used for storing various materials."
	icon_state = "metal_box"

/obj/structure/machinery/chem_dispenser/corpsman
	name = "pressurized chemical dispenser"
	desc = "A more basic chemical dispenser, designed for use with pressurized reagent canisters. A Wey-Yu product."
	icon_state = "mixer0"
	ui_title = "Chem Dispenser 4000"
	req_skill_level = SKILL_MEDICAL_MEDIC
	accept_beaker_only = FALSE
	dispensable_reagents = list(
		"bicaridine",
		"kelotane",
		"anti_toxin",
		"dexalin",
		"dexalinp",
		"inaprovaline",
		"adrenaline",
		"peridaxon",
		"tramadol",
		"oxycodone",
		"tricordrazine",
	)

	var/base_state = "mixer"

/obj/item/storage/backpack/marine/satchel/rto/merc
	name = "Mercenary Radio Telephone Pack"
	networks_receive = list(FACTION_FREELANCER)
	networks_transmit = list(FACTION_FREELANCER)
	max_storage_space = 10
