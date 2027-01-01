/obj/structure/xenoautopsy/tank/varadero
	name = "cryo tank"
	desc = "It is empty."
	icon_state = "tank_empty"
	density = TRUE
	unacidable = TRUE

	var/obj/occupant

	var/obj/structure/broken_state = /obj/structure/xenoautopsy/tank/varadero/broken


/obj/structure/xenoautopsy/tank/varadero/deconstruct(disassembled = TRUE)
	if(!broken_state)
		return ..()

	new broken_state(loc)
	new /obj/item/shard(loc)
	playsound(src, "shatter", 25, 1)

	if(occupant)
		occupant = new occupant(loc)

	return ..()


/obj/structure/xenoautopsy/tank/varadero/attackby(obj/item/attacking_item, mob/user)
	. = ..()
	playsound(user.loc, 'modular/new_varadero/sound/effects/Glasshit.ogg', 25, 1)
	take_damage(attacking_item.demolition_mod*attacking_item.force)


/obj/structure/xenoautopsy/tank/varadero/proc/take_damage(damage)
	if(!damage)
		return FALSE
	health = max(0, health - damage)

	if(health == 0)
		visible_message(SPAN_DANGER("[src] shatters!"))
		deconstruct(FALSE)
		return TRUE

	return FALSE


/obj/structure/xenoautopsy/tank/varadero/bullet_act(obj/projectile/Proj)
	bullet_ping(Proj)
	if(Proj.ammo.damage)
		take_damage(floor(Proj.ammo.damage / 2))
		if(Proj.ammo.damage_type == BRUTE)
			playsound(loc, 'modular/new_varadero/sound/effects/Glasshit.ogg', 25, 1)
	return TRUE


/obj/structure/xenoautopsy/tank/varadero/attack_alien(mob/living/carbon/xenomorph/user)
	. = ..()
	user.animation_attack_on(src)
	playsound(src, 'modular/new_varadero/sound/effects/Glasshit.ogg', 25, 1)
	take_damage(25)
	return XENO_ATTACK_ACTION


/obj/structure/xenoautopsy/tank/varadero/handle_tail_stab(mob/living/carbon/xenomorph/xeno, blunt_stab)
	if(unslashable || health <= 0)
		return TAILSTAB_COOLDOWN_NONE
	playsound(src, 'modular/new_varadero/sound/effects/Glasshit.ogg', 25, 1)
	if(health <= 0)
		xeno.visible_message(SPAN_DANGER("[xeno] smashes [src] with its tail!"),
		SPAN_DANGER("We smash [src] with our tail!"), null, 5, CHAT_TYPE_XENO_COMBAT)
	else
		xeno.visible_message(SPAN_DANGER("[xeno] strikes [src] with its tail!"),
		SPAN_DANGER("We strike [src] with our tail!"), null, 5, CHAT_TYPE_XENO_COMBAT)
	xeno.animation_attack_on(src)
	xeno.flick_attack_overlay(src, blunt_stab ? "tail_blunt" : "tail")
	take_damage(xeno.melee_damage_upper)
	return TAILSTAB_COOLDOWN_NORMAL


/obj/structure/xenoautopsy/tank/varadero/ex_act(severity)
	switch(severity)
		if(0 to EXPLOSION_THRESHOLD_LOW)
			if (prob(25))
				deconstruct(FALSE)
				return
		if(EXPLOSION_THRESHOLD_LOW to EXPLOSION_THRESHOLD_MEDIUM)
			if (prob(50))
				deconstruct(FALSE)
				return
		if(EXPLOSION_THRESHOLD_MEDIUM to INFINITY)
			deconstruct(FALSE)


/obj/structure/xenoautopsy/tank/varadero/Destroy()
	occupant = null
	return ..()


/obj/structure/xenoautopsy/tank/varadero/broken
	name = "cryo tank"
	desc = "Something broke it..."
	icon_state = "tank_broken"
	broken_state = null


/obj/structure/xenoautopsy/tank/varadero/alien
	name = "cryo tank"
	desc = "There is something big inside..."
	icon_state = "tank_alien"
	occupant = /obj/item/alien_embryo


/obj/structure/xenoautopsy/tank/varadero/hugger
	name = "cryo tank"
	desc = "There is something spider-like inside..."
	icon_state = "tank_hugger"
	occupant = /obj/item/clothing/mask/facehugger


/obj/structure/xenoautopsy/tank/varadero/hugger/yautja
	desc = "There's something floating in the tank, perhaps it's kept for someone's mere amusement..."
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'
	broken_state = /obj/structure/xenoautopsy/tank/varadero/broken/yautja


/obj/structure/xenoautopsy/tank/varadero/broken/yautja
	icon = 'modular/new_varadero/icons/obj/structures/machinery/yautja_machines.dmi'


/obj/structure/xenoautopsy/tank/varadero/larva
	name = "cryo tank"
	desc = "There is something worm-like inside..."
	icon_state = "tank_larva"
	occupant = /obj/item/alien_embryo
	broken_state = /obj/structure/xenoautopsy/tank/varadero/broken


/obj/structure/machinery/landinglight/varadero
	name = "landing light"
	icon = 'modular/new_varadero/icons/obj/structures/props/landinglights.dmi'
	icon_state = "landingstripe0"
	desc = "A landing light, if it's flashing stay clear!"
	anchored = TRUE
	density = FALSE
	layer = BELOW_TABLE_LAYER
	needs_power = FALSE
	use_power = USE_POWER_ACTIVE
	idle_power_usage = 2
	active_power_usage = 20
	power_channel = POWER_CHANNEL_LIGHT
	unslashable = TRUE
	unacidable = TRUE
	light_color = LIGHT_COLOR_FLARE
	explo_proof = TRUE
	emp_proof = TRUE
	var/icon_on = "landingstripe0_on"
	var/icon_off = "landingstripe_off"
	var/light_strength = 2



/obj/structure/machinery/landinglight/varadero/ex_act(severity)
	return


/obj/structure/machinery/landinglight/varadero/Initialize(mapload, ...)
	. = ..()
	turn_off()


/obj/structure/machinery/landinglight/varadero/Destroy()
	. = ..()
	if(linked_port)
		linked_port.landing_lights -= src
		linked_port = null


/obj/structure/machinery/landinglight/varadero/turn_off()
	icon_state = icon_off
	set_light(0)


/obj/structure/machinery/landinglight/varadero/turn_on()
	icon_state = icon_on
	set_light(light_strength)


/obj/structure/machinery/landinglight/varadero/delayone
	icon_state = "landingstripe1"
	icon_on = "landingstripe1_on"


/obj/structure/machinery/landinglight/varadero/delaytwo
	icon_state = "landingstripe2"
	icon_on = "landingstripe2_on"


/obj/structure/machinery/landinglight/varadero/delaythree
	icon_state = "landingstripe3"
	icon_on = "landingstripe3_on"


/obj/structure/machinery/landinglight/varadero/spoke
	icon_state = "lz_spoke_light_off"
	icon_on = "lz_spoke_light_on"
	icon_off = "lz_spoke_light_off"
	light_strength = 3


/obj/structure/machinery/landinglight/varadero/yautja
	name = "alien landing light"
	icon_state = "yautja_landing_off"
	icon_on = "yautja_landing_on"
	icon_off = "yautja_landing_off"
	light_strength = 5
	mouse_opacity = FALSE
	plane = FLOOR_PLANE
	layer = ABOVE_TURF_LAYER

/datum/ammo/bullet/pistol/heavy/highimpact
	name = "high-impact pistol bullet"
	debilitate = list(0,1,0,0,0,1,0,0)


/datum/ammo/bullet/pistol/heavy/highimpact/ap
	name = "high-impact armor-piercing pistol bullet"
	penetration = ARMOR_PENETRATION_TIER_10
	damage = 40


/datum/ammo/bullet/pistol/heavy/highimpact/on_hit_mob(mob/M, obj/projectile/P)
	knockback(M, P, 4)


/datum/component/gun_hush
	var/hush_enabled = TRUE


/datum/component/gun_hush/Initialize()
	. = ..()
	hush_enabled = TRUE
	var/datum/action/item_action/gun_hush/hush_action = new(parent)
	hush_action.update_button_icon()


/datum/component/gun_hush/proc/toggle_hush(mob/user)
	if(!skillcheck(user, SKILL_LEADERSHIP, SKILL_LEAD_TRAINED))
		to_chat(user, SPAN_WARNING("You do not have the authority required to hush your peers."))
		return

	hush_enabled = !hush_enabled
	to_chat(user, SPAN_NOTICE("You toggle the hush function [hush_enabled ? "on" : "off"]."))
	playsound(parent, 'modular/new_varadero/sound/weapons/handling/safety_toggle.ogg', 25, 1, 6)

	var/datum/action/item_action/gun_hush/action = locate() in parent:actions
	if(action)
		action.update_button_icon()


/datum/action/item_action/gun_hush
	action_icon_state = "hush_on"


/datum/action/item_action/gun_hush/New(Target, obj/item/holder)
	..()
	name = "Toggle Gun Hushing"
	button.name = name


/datum/action/item_action/gun_hush/action_activate()
	. = ..()
	var/obj/item/weapon/gun/authoritative_gun = holder_item
	if(!istype(authoritative_gun))
		return

	var/datum/component/gun_hush/hush_comp = authoritative_gun.GetComponent(/datum/component/gun_hush)
	if(hush_comp)
		hush_comp.toggle_hush(owner)


/datum/action/item_action/gun_hush/update_button_icon()
	var/obj/item/weapon/gun/authoritative_gun = holder_item
	var/datum/component/gun_hush/hush_comp = authoritative_gun.GetComponent(/datum/component/gun_hush)

	if(hush_comp)
		if(hush_comp?.hush_enabled)
			action_icon_state = "hush_on"
		else
			action_icon_state = "hush_off"
	else
		action_icon_state = "hush_on"

	button.overlays.Cut()
	button.overlays += image('modular/new_varadero/icons/mob/hud/actions.dmi', button, action_icon_state)
