/datum/skill/cqc/set_skill(new_level, mob/living/owner)
	. = ..()
	var/mob/living/carbon/human/human = owner
	if(istype(human) && human.skills?.get_skill(SKILL_CQC) == src)
		human.update_cqc_actions()

/mob/living/carbon/human/proc/update_cqc_actions()
	var/static/list/skills_required = list(
		/datum/action/human_action/activable/cqc/punch = 1,
		/datum/action/human_action/activable/cqc/kick = 2,
		/datum/action/human_action/activable/cqc/neck_snap = 4,
	)
	var/skill_level = skills?.get_skill_level(SKILL_CQC)
	for(var/action_type in skills_required)
		if(species?.type == /datum/species/human && skill_level >= skills_required[action_type])
			give_action(src, action_type)
		else
			var/datum/action/old_action = remove_action(src, action_type)
			if(old_action)
				qdel(old_action)

/mob/living/carbon/human/proc/try_directional_cqc(atom/target, list/mods)
	if( a_intent != INTENT_HARM || body_position == LYING_DOWN || HAS_TRAIT(src, TRAIT_WOUNDED_DOWN) || is_mob_incapacitated())
		return
	if(species?.type != /datum/species/human || skills?.get_skill_level(SKILL_CQC) < 1)
		return
	if(!client?.prefs || !(client.prefs.toggle_prefs & TOGGLE_DIRECTIONAL_ATTACK))
		return
	var/turf/target_turf = get_step(src, Get_Compass_Dir(src, target))
	if(!target_turf || !target_turf.Adjacent(src))
		return
	var/mob/living/prone
	for(var/mob/living/candidate in target_turf)
		if(candidate == src || candidate.stat == DEAD || get_target_lock(candidate.faction_group))
			continue
		if(candidate.body_position != LYING_DOWN)
			click_adjacent(candidate, null, mods)
			return TRUE
		prone = candidate
	if(prone)
		click_adjacent(prone, null, mods)
		return TRUE
	next_move += 0.25 SECONDS

/datum/action/human_action/activable/cqc
	icon_file = 'modular/combat_skills/icons/cqc_actions.dmi'
	cooldown = 5 SECONDS
	var/minimum_skill = 1
	var/damage_multiplier = 2

/datum/action/human_action/activable/cqc/can_use_action()
	var/mob/living/carbon/human/human = owner
	return !hidden && ..() && human.species?.type == /datum/species/human && human.skills?.get_skill_level(SKILL_CQC) >= minimum_skill && human.body_position != LYING_DOWN && !human.is_mob_restrained()

/datum/action/human_action/activable/cqc/action_activate()
	. = ..()
	var/mob/living/carbon/human/human = owner
	if(human?.selected_ability == src)
		to_chat(human, SPAN_NOTICE("You can also left-click a target in harm intent with an empty active hand."))

/mob/living/carbon/human/proc/try_cqc_click(atom/target, list/mods, ability_bind)
	if(!isliving(target) || target == src || interactee || throw_mode)
		return FALSE
	if(!ability_bind)
		if(a_intent != INTENT_HARM || get_active_hand() || !mods[LEFT_CLICK] || mods[MIDDLE_CLICK] || mods[RIGHT_CLICK] || mods[SHIFT_CLICK] || mods[CTRL_CLICK] || mods[ALT_CLICK])
			return FALSE
	selected_ability.use_ability(target)
	return TRUE

/datum/action/human_action/activable/cqc/use_ability(mob/living/victim)
	var/mob/living/carbon/human/human = owner
	if(!can_use_action() || !istype(victim) || victim == human || victim.stat == DEAD || HAS_TRAIT(human, TRAIT_WOUNDED_DOWN))
		return FALSE
	if(!action_cooldown_check())
		to_chat(human, SPAN_WARNING("[name] is still on cooldown."))
		return FALSE
	if(human.get_active_hand())
		to_chat(human, SPAN_WARNING("Keep your active hand empty to use [name]."))
		return FALSE
	if(!human.Adjacent(victim))
		to_chat(human, SPAN_WARNING("You need to be next to [victim] to use [name]."))
		return FALSE
	if(HAS_TRAIT(victim, TRAIT_NESTED))
		return FALSE
	if(victim.handle_barriers(human) != victim)
		to_chat(human, SPAN_WARNING("Something blocks your reach to [victim]."))
		return FALSE
	if(!strike(human, victim))
		return FALSE
	enter_cooldown()
	return TRUE

/datum/action/human_action/activable/cqc/proc/strike(mob/living/carbon/human/human, mob/living/victim)
	var/datum/unarmed_attack/attack = human.species.unarmed
	if(!attack?.is_usable(human))
		return FALSE
	var/skill_level = human.skills.get_skill_level(SKILL_CQC)
	var/damage = (attack.damage + skill_level) * damage_multiplier
	if(skill_level >= SKILL_CQC_EXPERT)
		damage *= 1.25
	var/zone = check_zone(human.zone_selected)
	var/obj/limb/struck_limb
	if(ishuman(victim))
		var/mob/living/carbon/human/human_victim = victim
		struck_limb = human_victim.get_limb(zone)
		if(!struck_limb || (struck_limb.status & LIMB_DESTROYED))
			zone = "chest"
			struck_limb = human_victim.get_limb(zone)
		if(istype(src, /datum/action/human_action/activable/cqc/punch) && struck_limb && (struck_limb.status & LIMB_SPLINTED) && !(struck_limb.status & LIMB_SPLINTED_INDESTRUCTIBLE))
			struck_limb.status &= ~LIMB_SPLINTED
			human_victim.pain.apply_pain(PAIN_BONE_BREAK_SPLINTED)
			playsound(human_victim, 'sound/items/splintbreaks.ogg', 20)
	human.face_atom(victim)
	human.animation_attack_on(victim)
	human.flick_attack_overlay(victim, "punch")
	human.visible_message(SPAN_DANGER("[human] hits [victim] with [lowertext(name)]!"))
	playsound(victim, attack.attack_sound, 50, TRUE)
	victim.last_damage_data = create_cause_data(lowertext(name), human)
	log_attack("[key_name(human)] used [name] on [key_name(victim)] at [AREACOORD(victim)].")
	victim.apply_armoured_damage(damage, ARMOR_MELEE, BRUTE, zone)
	return TRUE

/datum/action/human_action/activable/cqc/punch
	name = "Power Punch"
	action_icon_state = "power_punch"

/datum/action/human_action/activable/cqc/punch/strike(mob/living/carbon/human/human, mob/living/victim)
	. = ..()
	if(.)
		victim.apply_effect(1, SLOW)
		shake_camera(victim, 2, 1)
		step_away(victim, human, 2)

/datum/action/human_action/activable/cqc/kick
	name = "Heavy Kick"
	action_icon_state = "heavy_kick"
	minimum_skill = 2
	damage_multiplier = 3

/datum/action/human_action/activable/cqc/kick/strike(mob/living/carbon/human/human, mob/living/victim)
	. = ..()
	if(.)
		victim.Stun(1)
		victim.KnockDown(2)

/datum/action/human_action/activable/cqc/neck_snap
	name = "Neck Snap"
	action_icon_state = "neck_snap"
	minimum_skill = 4

/datum/action/human_action/activable/cqc/neck_snap/strike(mob/living/carbon/human/human, mob/living/carbon/human/victim)
	if(!ishuman(victim) || human.action_busy)
		return FALSE
	if(human.get_target_lock(victim.faction_group))
		to_chat(human, SPAN_WARNING("You cannot use [name] on an ally."))
		return FALSE
	if(victim.pulledby != human)
		to_chat(human, SPAN_WARNING("Grab [victim] before using [name]."))
		return FALSE
	if(!(victim.dir == human.dir && victim.loc == get_step(human, human.dir)) && victim.body_position != LYING_DOWN && !victim.handcuffed)
		to_chat(human, SPAN_WARNING("You need to be behind [victim] unless they are down or restrained."))
		return FALSE
	if(HAS_TRAIT_FROM(victim, TRAIT_IMMOBILIZED, THROATSLIT_TRAIT))
		return FALSE
	human.visible_message(SPAN_DANGER("[human] pins [victim] and prepares to snap their neck!"))
	ADD_TRAIT(victim, TRAIT_IMMOBILIZED, THROATSLIT_TRAIT)
	var/duration = human.skills.get_skill_level(SKILL_CQC) >= SKILL_CQC_MAX ? 2 SECONDS : 4 SECONDS
	var/completed = do_after(human, duration, INTERRUPT_ALL|BEHAVIOR_IMMOBILE, BUSY_ICON_HOSTILE, victim, INTERRUPT_OUT_OF_RANGE, BUSY_ICON_HOSTILE)
	if(QDELETED(victim))
		return FALSE
	REMOVE_TRAIT(victim, TRAIT_IMMOBILIZED, THROATSLIT_TRAIT)
	if(!completed || victim.pulledby != human || victim.stat == DEAD || !can_use_action() || human.get_active_hand() || human.get_target_lock(victim.faction_group))
		return FALSE
	human.visible_message(SPAN_DANGER("[human] snaps [victim]'s neck!"))
	// Trimmed and converted to mono from "crunch neck snap.wav" by sodaderz (CC0).
	// https://freesound.org/people/sodaderz/sounds/570179/
	playsound(victim, 'modular/combat_skills/sound/neck_snap.ogg', 65, FALSE)
	victim.death(create_cause_data("neck snap", human))
	return TRUE
