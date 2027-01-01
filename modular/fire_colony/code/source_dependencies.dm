/datum/ammo/bullet/rifle/w_ek_17
	name = "7.6mm rifle bullet"

	damage = 35
	penetration = ARMOR_PENETRATION_TIER_1
	accurate_range = 14
	effective_range_max = 6
	max_range = 22
	accuracy = HIT_ACCURACY_TIER_3
	scatter = SCATTER_AMOUNT_TIER_10
	shell_speed = AMMO_SPEED_TIER_6
	damage_falloff = DAMAGE_FALLOFF_TIER_5

/datum/ammo/bullet/smg/a_m36
	name = "armor-piercing laserbolt"
	icon_state = "redtrac"
	damage = 30
	accurate_range = 5
	effective_range_max = 6
	penetration = ARMOR_PENETRATION_TIER_1
	shell_speed = AMMO_SPEED_TIER_4
	scatter = SCATTER_AMOUNT_TIER_3
	accuracy = HIT_ACCURACY_TIER_2
	damage_type = BURN
	shrapnel_chance = 0
	flags_ammo_behavior = AMMO_LASER
	hit_effect_color = "#ff0000"
	var/laser_stacks = 12


/datum/ammo/bullet/smg/a_m36/on_hit_mob(mob/target, obj/projectile/bullet)
	..()
	target.AddComponent(/datum/component/bonus_fire_stack, laser_stacks, world.time)

/obj/item/device/flashlight/lantern/alt
	name = "lantern"
	icon_state = "tactical_lantern"
	item_state = "tactical_lantern"
	desc = "An expensive looking lantern."
	light_range = 7 // luminosity when on
	light_color = "#71cfff"

/obj/item/device/encryptionkey/lasalle_bionational
	name = "\improper Lasalle Bionational encryption key"
	icon_state = "ce_key"
	channels = list(RADIO_CHANNEL_LASALLE_BIONATIONAL = TRUE)
	tracking_options = list("Corporate Liaison" = TRACKER_CL)


/obj/item/storage/pill_bottle/packet/kelo_oxy_mix
	name = "Kelotane/Oxycodone mix pill packet"
	desc = "This packet contains a Kelotane-Oxycodone (2:1) mix of pills. Heals burn damage, while also providing effective pain relief. Once you take them out, they don't go back in. Don't take more than 2 pills in a short period."
	pill_type_to_fill = /obj/item/reagent_container/pill/kelo_oxy_mix

/obj/item/attachable/bayonet/lb
	AUTOWIKI_SKIP(TRUE)

	name = "\improper SA120 L7-B bayonet"
	desc = "A modified SA120-pattern bayonet issued to various Lasalle Bionational security forces. It features a redesigned composite grip and a gold-tinted, high corrosion-resistant blade intended for use in extreme environments."
	icon_state = "lb_bayonet"
	item_state = "lb_bayonet"
	item_icons = list(
		WEAR_FACE = 'icons/mob/humans/onmob/mask.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/items_lefthand_0.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/items_righthand_0.dmi'
	)
	attach_icon = "lb_bayonet_a"
	unacidable = TRUE


/obj/item/attachable/stock/rifle/w_ek_17
	name = "\improper W/EK 17 Carbine skeletal stock"
	desc = "A stock."
	slot = "stock"
	melee_mod = 10
	size_mod = 1
	icon_state = "w_ek_17"
	attach_icon = "w_ek_17_a"
	pixel_shift_x = 40
	pixel_shift_y = 10
	wield_delay_mod = WIELD_DELAY_FAST
	hud_offset_mod = 3


/obj/item/attachable/stock/rifle/w_ek_17/New()
	..()
	accuracy_mod = HIT_ACCURACY_MULT_TIER_5
	recoil_mod = -RECOIL_AMOUNT_TIER_3
	scatter_mod = -SCATTER_AMOUNT_TIER_7
	movement_onehanded_acc_penalty_mod = -MOVEMENT_ACCURACY_PENALTY_MULT_TIER_4
	accuracy_unwielded_mod = -HIT_ACCURACY_MULT_TIER_3
	recoil_unwielded_mod = RECOIL_AMOUNT_TIER_4
	scatter_unwielded_mod = SCATTER_AMOUNT_TIER_8
	aim_speed_mod = CONFIG_GET(number/slowdown_med)


/obj/item/weapon/gun/pistol/b92fs/suppressed
	starting_attachment_types = list(/obj/item/attachable/suppressor/sleek)
	attachable_allowed = list(
		/obj/item/attachable/suppressor,
		/obj/item/attachable/suppressor/sleek,
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/compensator,
		/obj/item/attachable/lasersight,
		/obj/item/attachable/extended_barrel,
		/obj/item/attachable/heavy_barrel,
		/obj/item/attachable/burstfire_assembly,
	)
