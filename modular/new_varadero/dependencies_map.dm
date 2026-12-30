/obj/effect/landmark/survivor_spawner/clf_coordinator/varadero
	intro_text = list("<h2>You are a survivor of a crash landing!</h2>",\
	"<span class='notice'>You are aware of the xenomorph threat.</span>",\
	"<span class='danger'>Your primary objective is to heal up and survive. If you want to assault the hive - adminhelp.</span>")
	story_text = "You are the coordinator of a squad fighting for the Colonial Liberation Front. Your cell en route to reclaim the old TWE military base on your home's shore which the UA has been operating out of. However your shuttle crashed down and you've found the out base is no longer infested by Americans but rather now beasts from beyond the stars. Your cell has fended off independent attacks from; the American hounds, an invissible monster, and an endless xenobiotic horde and yet; the storm ain't let up yet and you know you must now quickly prepare for another dark tide of those beasts or drown under it's acidic waves..."



/obj/item/ammo_casing/cartridge
	name = "spent cartridge"
	icon_state = "cartridge"



/obj/item/ammo_magazine/rifle/lmg
	name = "\improper M41AE2 ammo box (10x24mm)"
	desc = "A semi-rectangular 10x24mm box magazine for the M41AE2 Heavy Pulse Rifle."
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/ammo_by_faction/USCM/machineguns.dmi'
	icon_state = "m41ae2"
	max_rounds = 300
	gun_type = /obj/item/weapon/gun/rifle/lmg
	flags_magazine = AMMUNITION_CANNOT_REMOVE_BULLETS|AMMUNITION_REFILLABLE|AMMUNITION_SLAP_TRANSFER
	flags_atom = FPRINT|CONDUCT|MAP_COLOR_INDEX
	ammo_band_icon = "+m41ae2_band"
	ammo_band_icon_empty = "+m41ae2_band_e"



/obj/item/ammo_magazine/rifle/lmg/Initialize(...)
	. = ..()
	select_gamemode_skin(type)



/obj/item/ammo_magazine/rifle/lmg/select_gamemode_skin(expected_type, list/override_icon_state, list/override_protection)
	. = ..()
	var/new_base_icon_state
	switch(SSmapping.configs[GROUND_MAP].camouflage_type)
		if("snow")
			base_mag_icon = new_base_icon_state ? new_base_icon_state : "s_" + initial(icon_state)
			. = TRUE
		if("desert")
			base_mag_icon = new_base_icon_state ? new_base_icon_state : "d_" + initial(icon_state)
			. = TRUE
		if("classic")
			base_mag_icon = new_base_icon_state ? new_base_icon_state : "c_" + initial(icon_state)
			. = TRUE
		if("urban")
			base_mag_icon = new_base_icon_state ? new_base_icon_state : "u_" + initial(icon_state)
			. = TRUE
	return .



/obj/item/ammo_magazine/rifle/m4ra
	name = "\improper M4RA magazine (10x24mm)"
	desc = "A magazine of 10x24mm rounds for use in the M4RA battle rifle."
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/ammo_by_faction/USCM/marksman_rifles.dmi'
	icon_state = "m4ra"
	default_ammo = /datum/ammo/bullet/rifle
	max_rounds = 25
	gun_type = /obj/item/weapon/gun/rifle/m4ra
	bonus_overlay_icon = 'modular/new_varadero/icons/obj/items/weapons/guns/guns_by_faction/USCM/marksman_rifles.dmi'
	ammo_band_icon = "+m4ra_band"
	ammo_band_icon_empty = "+m4ra_band_e"



/obj/item/book/manual/paperwork
	name = "Bureaucracy and paperworking: Everything You Need to Know"
	desc = "A book containing all kinds of knowledge and pre-made formularies for the writing of important documents. You need it? This book has it."
	icon_state = "book"
	item_state = "book"
	author = "Colonial Marines High Command"
	title = "Bureaucracy and paperworking: Everything You Need to Know"

	dat = {"

		<html><head>
		</head><body class='Paper'

		<body>
		<iframe style="width:100%; height:85vh;" src="https://cm-ss13.com/wiki/Guide_to_Paperwork" frameborder="0" id="main_frame"></iframe>
		</body>

		</html>

		"}



/obj/item/paper/varadero/clf
	name = "Radio communications transcript"
	info = "Securite! Securite! Securite! \n All stations! All stations! All stations! \n This is the New Varadero Republican Army! This is the New Varadero Republican Army! This is the New Varadero Republican Army! \n Securite broadcast from the New Varadero Republican Army ship, HMCSS Lockmart M-499L Class-3 Light Atmospheric Cargo Vessel! \n Registration; 6141127(07) Current coordinates; Loc: NEVA 29.056 South! 167.961 East! \n Ship has crashed in old TWE Naval base. UA has retreated from outpost! \n Base now overun by unknown hostile lifeform! Beasts on island can not swim far, infestation contained to island! \n Collapse tunnel to outpost ASAP to prevent further spread of infestation! \n <b> AVOID OUTPOST AT ALL COSTS, DO NOT ATTEMPT RESCUING US WE WILL BUY AS MUCH TIME AS POSSIBLE! </b> \n Out!"



/obj/item/tool/kitchen/utensil/fork/plastic
	name = "plastic fork"
	desc = "Yay, no washing up to do."
	icon_state = "pfork"
	item_state = "pfork"



/obj/structure/curtain/leather/alt
	name = "leather curtain"
	icon_state = "leather_curtain_2"



/obj/structure/shuttle/part/ert/front_left_upp
	icon_state = "upp20"



/obj/structure/shuttle/part/ert/front_right_upp
	icon_state = "upp25"



/obj/structure/surface/table/woodentable/fancy/black
	name = "fancy wooden table"
	desc = "A nicely crafted dark stained mahogany wood surface resting on four legs. Useful to put stuff on. It's too heavy to flip over."
	icon_state = "fbwoodtable"
	parts = /obj/item/frame/table/wood/fancy
	table_prefix = "fbwood"



/obj/item/weapon/gun/rifle/m4ra
	name = "\improper M4RA battle rifle"
	desc = "The Armat Battlefield Systems M4RA battle rifle is a designated marksman rifle in service with the USCM. Sporting a bullpup configuration, the M4RA battle rifle is perfect for reconnaissance and fire support teams.\nTakes *only* non-high-velocity M4RA magazines."
	icon_state = "m4ra"
	item_state = "m4ra"
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/guns_by_faction/USCM/marksman_rifles.dmi'
	item_icons = list(
		WEAR_BACK = 'modular/new_varadero/icons/mob/humans/onmob/clothing/back/guns_by_type/marksman_rifles.dmi',
		WEAR_J_STORE = 'modular/new_varadero/icons/mob/humans/onmob/clothing/suit_storage/guns_by_type/marksman_rifles.dmi',
		WEAR_L_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/weapons/guns/marksman_rifles_lefthand.dmi',
		WEAR_R_HAND = 'modular/new_varadero/icons/mob/humans/onmob/inhands/weapons/guns/marksman_rifles_righthand.dmi'
	)
	mouse_pointer = 'modular/new_varadero/icons/effects/mouse_pointer/sniper_mouse.dmi'

	fire_sound = 'modular/new_varadero/sound/weapons/gun_m4ra.ogg'
	reload_sound = 'modular/new_varadero/sound/weapons/handling/l42_reload.ogg'
	unload_sound = 'modular/new_varadero/sound/weapons/handling/l42_unload.ogg'

	current_mag = /obj/item/ammo_magazine/rifle/m4ra
	attachable_allowed = list(
		/obj/item/attachable/suppressor,
		/obj/item/attachable/bayonet,
		/obj/item/attachable/bayonet/upp,
		/obj/item/attachable/bayonet/co2,
		/obj/item/attachable/bayonet/antique,
		/obj/item/attachable/bayonet/wy,
		/obj/item/attachable/bayonet/custom,
		/obj/item/attachable/bayonet/custom/red,
		/obj/item/attachable/bayonet/custom/blue,
		/obj/item/attachable/bayonet/custom/black,
		/obj/item/attachable/bayonet/tanto,
		/obj/item/attachable/bayonet/tanto/blue,
		/obj/item/attachable/bayonet/rmc_replica,
		/obj/item/attachable/bayonet/rmc,
		/obj/item/attachable/bayonet/co2,
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/flashlight/under_barrel,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/extended_barrel/vented,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/bipod,
		/obj/item/attachable/verticalgrip,
		/obj/item/attachable/angledgrip,
		/obj/item/attachable/lasersight,
		/obj/item/attachable/scope,
		/obj/item/attachable/scope/mini,
		/obj/item/attachable/alt_iff_scope,
		/obj/item/attachable/flashlight/grip,
		/obj/item/attachable/attached_gun/extinguisher,
		/obj/item/attachable/attached_gun/flare_launcher,
	)

	starting_attachment_types = list(/obj/item/attachable/attached_gun/flare_launcher)

	flags_gun_features = GUN_AUTO_EJECTOR|GUN_CAN_POINTBLANK|GUN_AMMO_COUNTER
	wield_delay = WEAPON_DELAY_VERY_FAST
	aim_slowdown = SLOWDOWN_ADS_QUICK
	map_specific_decoration = TRUE
	pixel_x = -5
	hud_offset = -5



/obj/item/weapon/gun/rifle/m4ra/Initialize()
	. = ..()
	AddElement(/datum/element/corp_label/armat)



/obj/item/weapon/gun/rifle/m4ra/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 43, "muzzle_y" = 17,"rail_x" = 22, "rail_y" = 21, "under_x" = 30, "under_y" = 13, "stock_x" = 24, "stock_y" = 13, "special_x" = 37, "special_y" = 16)



/obj/item/weapon/gun/rifle/m4ra/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_9)
	set_burst_amount(0)
	accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_5
	if(SSticker.mode && MODE_HAS_FLAG(MODE_FACTION_CLASH))
		accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_8
	accuracy_mult_unwielded = BASE_ACCURACY_MULT - HIT_ACCURACY_MULT_TIER_4
	damage_mult = BASE_BULLET_DAMAGE_MULT + BULLET_DAMAGE_MULT_TIER_8
	recoil_unwielded = RECOIL_AMOUNT_TIER_4
	damage_falloff_mult = 0
	scatter = SCATTER_AMOUNT_TIER_8



/obj/item/attachable/alt_iff_scope
	name = "B8 Smart-Scope"
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/attachments/rail.dmi'
	icon_state = "iffbarrel"
	attach_icon = "iffbarrel_a"
	desc = "An experimental B8 Smart-Scope. Based on the technologies used in the Smart Gun by Armat, this sight has integrated IFF systems. It can only attach to the M4RA Battle Rifle, the M44 Combat Revolver, and the M41A MK2 Pulse Rifle."
	desc_lore = "An experimental fire-control optic capable of linking into compatible IFF systems on certain weapons, designated the XAN/PVG-110 Smart Scope. Experimental technology developed by Armat, who have assured that all previously reported issues with false-negative IFF recognitions have been solved. Make sure to check the sight after every deployment, just in case."
	slot = "rail"
	pixel_shift_y = 15



/obj/item/attachable/alt_iff_scope/New()
	..()
	damage_mod = -BULLET_DAMAGE_MULT_TIER_2
	damage_falloff_mod = 0.2



/obj/item/attachable/alt_iff_scope/set_bullet_traits()
	LAZYADD(traits_to_give, list(
		BULLET_TRAIT_ENTRY(/datum/element/bullet_trait_iff)
	))



/obj/item/attachable/alt_iff_scope/Attach(obj/item/weapon/gun/attaching_gun)
	. = ..()
	if(!attaching_gun.GetComponent(/datum/component/iff_fire_prevention))
		attaching_gun.AddComponent(/datum/component/iff_fire_prevention, 5)
	SEND_SIGNAL(attaching_gun, COMSIG_GUN_ALT_IFF_TOGGLED, TRUE)



/obj/item/attachable/alt_iff_scope/Detach(mob/user, obj/item/weapon/gun/detaching_gun)
	. = ..()
	SEND_SIGNAL(detaching_gun, COMSIG_GUN_ALT_IFF_TOGGLED, FALSE)
	detaching_gun.GetExactComponent(/datum/component/iff_fire_prevention).RemoveComponent()



/obj/item/attachable/attached_gun/flare_launcher
	name = "U2 flare launcher"
	desc = "A weapon-mounted reloadable flare launcher."
	icon_state = "flare"
	attach_icon = "flare_a"
	w_class = SIZE_MEDIUM
	current_rounds = 3
	max_rounds = 3
	max_range = 21
	attachment_action_type = /datum/action/item_action/toggle/flare_launcher
	slot = "under"
	fire_sound = 'modular/new_varadero/sound/weapons/gun_flare.ogg'
	ammo = /datum/ammo/flare/no_ignite
	flags_attach_features = ATTACH_REMOVABLE|ATTACH_ACTIVATION|ATTACH_PROJECTILE|ATTACH_RELOADABLE|ATTACH_WEAPON



/obj/item/attachable/attached_gun/flare_launcher/New()
	..()
	attachment_firing_delay = FIRE_DELAY_TIER_4 * 3



/obj/item/attachable/attached_gun/flare_launcher/reload_attachment(obj/item/attacking_item, mob/user)
	if(istype(attacking_item, /obj/item/device/flashlight/flare))
		var/obj/item/device/flashlight/flare/attacking_flare = attacking_item
		if(attacking_flare.on)
			to_chat(user, SPAN_WARNING("You can't put a lit flare in [src]!"))
			return
		if(!attacking_flare.fuel)
			to_chat(user, SPAN_WARNING("You can't put a burnt out flare in [src]!"))
			return
		if(istype(attacking_flare,/obj/item/device/flashlight/flare/signal))
			to_chat(user, SPAN_WARNING("You can not load signal flare into the launcher."))
			return
		if(current_rounds < max_rounds)
			playsound(user, 'modular/new_varadero/sound/weapons/gun_shotgun_shell_insert.ogg', 25, 1)
			to_chat(user, SPAN_NOTICE("You load [attacking_flare] into [src]."))
			current_rounds++
			qdel(attacking_flare)
			update_icon()
		else
			to_chat(user, SPAN_WARNING("You can not load more flares in."))
	else
		to_chat(user, SPAN_WARNING("That's not a flare!"))




/datum/ammo/flare/no_ignite
	max_range = 21



/datum/ammo/flare/no_ignite/set_bullet_traits()
	return




/datum/action/item_action/toggle/flare_launcher/New()
	. = ..()
	update_button_icon()



/datum/action/item_action/toggle/flare_launcher/update_button_icon()
	var/obj/item/weapon/gun/firearm = holder_item
	var/obj/item/attachable/attached_gun/flare_launcher/launcher = firearm.attachments["under"]
	if(firearm.active_attachable == launcher)
		action_icon_state = "flarelauncher_off"
	else
		action_icon_state = "flarelauncher"
	button.overlays.Cut()
	button.overlays += image('modular/new_varadero/icons/mob/hud/actions.dmi', button, action_icon_state)



/datum/element/corp_label/armat
	manufacturer = "armat"
	full_name = "<span class='corp_label_green'>Armat Battlefield Systems</span>"
