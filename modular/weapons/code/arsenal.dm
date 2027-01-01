/obj/item/weapon/gun/rifle/harrier
	name = "\improper L92A3 Harrier"
	desc = "Тяжёлая штурмовая винтовка IASF под патрон 12,7×55 мм. Складной приклад на массивном шарнире и стальной магазин на двадцать патронов. На прикладе выбита памятка инструктора — «Короткими. Казна не резиновая»."
	icon = 'modular/weapons/icons/arsenal/harrier.dmi'
	icon_state = "harrier"
	item_state = "harrier"
	item_icons = list(
		WEAR_L_HAND = 'modular/weapons/icons/arsenal/items_lefthand_1.dmi',
		WEAR_R_HAND = 'modular/weapons/icons/arsenal/items_righthand_1.dmi',
		WEAR_BACK = 'modular/weapons/icons/arsenal/back.dmi',
		WEAR_J_STORE = 'modular/weapons/icons/arsenal/suit_slot.dmi',
	)
	hud_offset = -5
	pixel_x = -5
	current_mag = /obj/item/ammo_magazine/harrier
	start_automatic = TRUE
	fire_sound = "gun_pulse"
	attachable_allowed = list(
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/sling,
	)

/obj/item/weapon/gun/rifle/harrier/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 42, "muzzle_y" = 19, "rail_x" = 19, "rail_y" = 22, "under_x" = 32, "under_y" = 15, "stock_x" = 22, "stock_y" = 10, "side_rail_x" = 32, "side_rail_y" = 18)

/obj/item/weapon/gun/rifle/lmg/churchill
	name = "\improper L118A2 Churchill"
	desc = "Ручной пулемёт ТВЕ под патрон 10×24 мм. Утяжелённый ствол и лента на триста патронов позволяют прикрыть всё отделение. Вместо сошек под цевьём оставили широкую опору для ладони стрелка."
	icon = 'modular/weapons/icons/arsenal/churchill.dmi'
	icon_state = "churchill"
	item_state = "churchill"
	item_icons = list(
		WEAR_L_HAND = 'modular/weapons/icons/arsenal/items_lefthand_1.dmi',
		WEAR_R_HAND = 'modular/weapons/icons/arsenal/items_righthand_1.dmi',
		WEAR_BACK = 'modular/weapons/icons/arsenal/back.dmi',
		WEAR_J_STORE = 'modular/weapons/icons/arsenal/suit_slot.dmi',
	)
	hud_offset = -8
	pixel_x = -8
	current_mag = /obj/item/ammo_magazine/churchill
	accepted_ammo = list()
	starting_attachment_types = list()
	attachable_allowed = list(
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/sling,
	)

/obj/item/weapon/gun/rifle/lmg/churchill/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 48, "muzzle_y" = 19, "rail_x" = 23, "rail_y" = 22, "under_x" = 38, "under_y" = 15, "stock_x" = 22, "stock_y" = 10, "side_rail_x" = 38, "side_rail_y" = 18)

/obj/item/weapon/gun/smg/spectre
	name = "\improper WY-AR9 Spectre"
	desc = "Компактный пистолет-пулемёт Вейланд-Ютани под патрон 9×39 мм. Со сложенным прикладом K2 занимает в сумке столько же места, сколько аптечка. Корпоративная охрана ценит его за то, что до последнего можно выглядеть безоружным."
	icon = 'modular/weapons/icons/arsenal/spectre.dmi'
	icon_state = "spectre"
	item_state = "spectre"
	item_icons = list(
		WEAR_L_HAND = 'modular/weapons/icons/arsenal/items_lefthand_1.dmi',
		WEAR_R_HAND = 'modular/weapons/icons/arsenal/items_righthand_1.dmi',
		WEAR_BACK = 'modular/weapons/icons/arsenal/back.dmi',
		WEAR_J_STORE = 'modular/weapons/icons/arsenal/suit_slot.dmi',
	)
	current_mag = /obj/item/ammo_magazine/spectre
	flags_equip_slot = SLOT_BACK
	w_class = SIZE_LARGE
	attachable_allowed = list(
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/sling,
		/obj/item/attachable/stock/smg/collapsible,
		/obj/item/attachable/suppressor,
	)

/obj/item/weapon/gun/smg/spectre/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 32, "muzzle_y" = 19, "rail_x" = 14, "rail_y" = 22, "under_x" = 22, "under_y" = 15, "stock_x" = 22, "stock_y" = 10, "side_rail_x" = 22, "side_rail_y" = 18)

/obj/item/weapon/gun/shotgun/combat/reaper
	name = "\improper WY-SG6 Reaper"
	desc = "Полуавтоматический дробовик Вейланд-Ютани под патрон 12×76 мм. Под стволом две трубки по четыре патрона. В коридорах станции охрана держит в одной картечь, в другой — пули. Переключатель меняет подачу, но не патрон в патроннике."
	icon = 'modular/weapons/icons/arsenal/reaper.dmi'
	icon_state = "reaper"
	item_state = "reaper"
	item_icons = list(
		WEAR_L_HAND = 'modular/weapons/icons/arsenal/items_lefthand_1.dmi',
		WEAR_R_HAND = 'modular/weapons/icons/arsenal/items_righthand_1.dmi',
		WEAR_BACK = 'modular/weapons/icons/arsenal/back.dmi',
		WEAR_J_STORE = 'modular/weapons/icons/arsenal/suit_slot.dmi',
	)
	hud_offset = -5
	pixel_x = -5
	current_mag = /obj/item/ammo_magazine/internal/shotgun
	var/obj/item/ammo_magazine/internal/shotgun/reserve_tube
	var/second_selected = FALSE
	attachable_allowed = list(
		/obj/item/attachable/reddot,
		/obj/item/attachable/reflex,
		/obj/item/attachable/flashlight,
		/obj/item/attachable/magnetic_harness,
		/obj/item/attachable/sling,
	)

/obj/item/weapon/gun/shotgun/combat/reaper/set_gun_attachment_offsets()
	attachable_offset = list("muzzle_x" = 42, "muzzle_y" = 19, "rail_x" = 20, "rail_y" = 22, "under_x" = 32, "under_y" = 15, "stock_x" = 22, "stock_y" = 10, "side_rail_x" = 32, "side_rail_y" = 18)

// Between F903 and NSG23 in aimed accuracy, spread and falloff.
/obj/item/weapon/gun/rifle/harrier/set_gun_config_values()
	..()
	set_fire_delay((FIRE_DELAY_TIER_10 + FIRE_DELAY_TIER_11) / 2)
	accuracy_mult = BASE_ACCURACY_MULT + HIT_ACCURACY_MULT_TIER_8
	scatter = SCATTER_AMOUNT_TIER_9
	burst_scatter_mult = SCATTER_AMOUNT_TIER_10
	damage_falloff_mult = 0.5
	recoil = RECOIL_AMOUNT_TIER_2

/obj/item/weapon/gun/smg/spectre/set_gun_config_values()
	..()
	set_fire_delay(FIRE_DELAY_TIER_SMG)
	set_burst_delay(FIRE_DELAY_TIER_SMG)
	set_burst_amount(BURST_AMOUNT_TIER_3)
	accuracy_mult = BASE_ACCURACY_MULT - HIT_ACCURACY_MULT_TIER_7
	accuracy_mult_unwielded = BASE_ACCURACY_MULT - HIT_ACCURACY_MULT_TIER_5
	scatter = SCATTER_AMOUNT_TIER_4
	scatter_unwielded = SCATTER_AMOUNT_TIER_4
	burst_scatter_mult = SCATTER_AMOUNT_TIER_8
	damage_mult = BASE_BULLET_DAMAGE_MULT - BULLET_DAMAGE_MULT_TIER_1
	recoil_unwielded = RECOIL_AMOUNT_TIER_5
	fa_max_scatter = SCATTER_AMOUNT_TIER_10 + 0.5

/obj/item/weapon/gun/shotgun/combat/reaper/set_gun_config_values()
	..()
	// The M120's launcher and stock are not part of the Reaper.
	starting_attachment_types = list()

/obj/item/weapon/gun/shotgun/combat/reaper/Initialize(mapload, spawn_empty)
	. = ..()
	var/obj/item/ammo_magazine/internal/shotgun/first_tube = current_mag
	current_mag = new /obj/item/ammo_magazine/internal/shotgun/slug(src, spawn_empty)
	replace_tube(current_mag.current_rounds)
	reserve_tube = current_mag
	current_mag = first_tube

/obj/item/weapon/gun/shotgun/combat/reaper/Destroy()
	QDEL_NULL(reserve_tube)
	return ..()

/obj/item/weapon/gun/shotgun/combat/reaper/unique_action(mob/user)
	if(!ishuman(user) || user.is_mob_incapacitated() || user.get_active_hand() != src || !reserve_tube || !current_mag)
		return FALSE
	var/obj/item/ammo_magazine/internal/shotgun/previous = current_mag
	current_mag = reserve_tube
	reserve_tube = previous
	second_selected = !second_selected
	if(!in_chamber && current_mag.current_rounds)
		ready_in_chamber()
	playsound(src, 'sound/machines/switch.ogg', 15, TRUE)
	to_chat(user, SPAN_NOTICE("Выбрана трубка №[second_selected ? 2 : 1]. В трубке [current_mag.current_rounds] из 4."))
	return TRUE

/obj/item/weapon/gun/shotgun/combat/reaper/get_examine_text(mob/user)
	. = ..()
	if(current_mag && reserve_tube)
		. += "Подача из трубки №[second_selected ? 2 : 1]. В ней [current_mag.current_rounds]/4, в запасной [reserve_tube.current_rounds]/4. Для переключения используйте уникальное действие оружия."
