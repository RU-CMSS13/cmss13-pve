// PR12387 progressive burning, scaled to each cigarette/cigar lifetime.
/obj/item/clothing/mask/cigarette
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigarettes.dmi'
	item_icons = list(
		WEAR_FACE = 'modular/smoking_port/icons/mob/humans/onmob/clothing/masks/smoking.dmi',
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
		WEAR_AS_GARB = 'modular/smoking_port/icons/mob/humans/onmob/clothing/helmet_garb/smoking.dmi',
	)
	var/smoking_port_lifetime

/obj/item/clothing/mask/cigarette/proc/smoking_port_light()
	smoking_port_lifetime = smoketime
	item_state_slots = item_state_slots ? item_state_slots.Copy() : list()
	item_state_slots[WEAR_FACE] = icon_on
	set_light_color(light_color)
	playsound(src, 'modular/smoking_port/sound/effects/cig_light.ogg', 50, TRUE)
	update_icon()

/obj/item/clothing/mask/cigarette/proc/smoking_port_tick(delta_time)
	smoketime -= delta_time SECONDS
	if(smoketime <= 0)
		smoketime = 0
		go_out()
		return TRUE
	update_icon()
	return FALSE

/obj/item/clothing/mask/cigarette/update_icon()
	if(!heat_source)
		icon_state = icon_off
		return
	var/stage = clamp(1 + floor(5 * (1 - smoketime / max(1, smoking_port_lifetime))), 1, 5)
	var/staged_state = "[icon_on]_[stage]"
	var/static/list/source_states_by_icon = list()
	var/icon_key = "[icon]"
	if(!source_states_by_icon[icon_key])
		source_states_by_icon[icon_key] = icon_states(icon)
	icon_state = (staged_state in source_states_by_icon[icon_key]) ? staged_state : icon_on

/obj/item/clothing/mask/cigarette/proc/smoking_port_snuff()
	playsound(src, 'modular/smoking_port/sound/effects/cig_snuff.ogg', 50, TRUE)
	if(item_state_slots)
		item_state_slots[WEAR_FACE] = icon_off

/obj/item/clothing/mask/cigarette/ucigarette
	item_state = "ucigoff"
/obj/item/clothing/mask/cigarette/bcigarette
	light_color = LIGHT_COLOR_BLUE
/obj/item/clothing/mask/cigarette/weed
	icon_on = "weedon"
	icon_off = "weedoff"
	item_state = "weedoff"
	icon_state = "weedoff"
	type_butt = /obj/item/trash/cigbutt/ucigbutt
/obj/item/clothing/mask/cigarette/cigar
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigars.dmi'

/obj/item/trash/cigbutt/cigarbutt
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigars.dmi'
	should_rotate = FALSE

/obj/item/tool/match
	icon = 'modular/smoking_port/icons/obj/items/smoking/matches.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/smoking_righthand.dmi',
	)
/obj/item/tool/match/paper
	item_state = "papermatch"
/obj/item/storage/fancy/cigar
	can_hold = list(/obj/item/clothing/mask/cigarette/cigar, /obj/item/cigar_packet)
