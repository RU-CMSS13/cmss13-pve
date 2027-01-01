#define HARDCORE_RESCUE_WINDOW (2 MINUTES)
#define HARDCORE_RESCUE_DAMAGE_LIMIT 200
#define HARDCORE_CPR_COMPRESSIONS 80
#define HARDCORE_CPR_INTERVAL (1 SECONDS)
#define HARDCORE_CPR_HEAL 2.5
#define HARDCORE_CPR_OXY_HEAL 25

/mob/living/carbon/human/proc/uses_hardcore_rescue()
	return hardcore && !issynth(src)

/mob/living/carbon/human/proc/hardcore_rescue_expired()
	return uses_hardcore_rescue() && stat == DEAD && world.time >= timeofdeath + HARDCORE_RESCUE_WINDOW

/mob/living/carbon/human/proc/can_receive_hardcore_rescue()
	return uses_hardcore_rescue() && stat == DEAD && !spawned_corpse && !isyautja(src) && check_tod() && is_revivable()

/mob/living/carbon/human/proc/hardcore_rescue_damage_without_oxygen()
	return getBruteLoss() + getFireLoss() + getToxLoss() + getCloneLoss()

/mob/living/carbon/human/proc/finish_hardcore_rescue(mob/living/carbon/human/rescuer)
	if(!can_receive_hardcore_rescue())
		return FALSE

	if(isobserver(mind?.current) && get_ghost())
		mind.transfer_to(src, TRUE)
	handle_revive()
	if(rescuer)
		rescuer.track_life_saved(rescuer.job)
		rescuer.life_revives_total++
	return TRUE

/mob/living/carbon/human/proc/try_hardcore_adrenaline_rescue()
	if(!can_receive_hardcore_rescue() || !reagents)
		return FALSE
	if(!reagents.get_reagent_amount("adrenaline") && !reagents.get_reagent_amount("adrenaline_concentrated"))
		return FALSE
	if(hardcore_rescue_damage_without_oxygen() >= HARDCORE_RESCUE_DAMAGE_LIMIT)
		return FALSE

	adjustOxyLoss(-getOxyLoss())
	return finish_hardcore_rescue()

/mob/living/carbon/human/proc/perform_hardcore_cpr(mob/living/carbon/human/rescuer)
	if(!can_receive_hardcore_rescue())
		to_chat(rescuer, SPAN_WARNING("CPR cannot restart [src]'s heart."))
		return

	rescuer.visible_message(SPAN_NOTICE("[rescuer] starts chest compressions on [src]."), SPAN_HELPFUL("You start chest compressions on [src]."))
	for(var/compression in 1 to HARDCORE_CPR_COMPRESSIONS)
		cpr_attempt_timer = world.time + HARDCORE_CPR_INTERVAL
		if(!do_after(rescuer, HARDCORE_CPR_INTERVAL, INTERRUPT_ALL, BUSY_ICON_GENERIC, src, INTERRUPT_MOVED, BUSY_ICON_MEDICAL))
			break
		if(!can_receive_hardcore_rescue())
			break

		var/obj/limb/chest = get_limb("chest")
		if(!skillcheck(rescuer, SKILL_MEDICAL, SKILL_MEDICAL_TRAINED) && prob(5))
			chest?.fracture(100)

		adjustOxyLoss(-HARDCORE_CPR_OXY_HEAL)
		var/healing = HARDCORE_CPR_HEAL
		if(reagents?.get_reagent_amount("adrenaline") || reagents?.get_reagent_amount("adrenaline_concentrated"))
			healing *= 2

		// Spend one shared healing budget, so mixed injury types do not multiply each compression.
		var/brute_healing = min(healing, getBruteLoss())
		healing -= brute_healing
		var/burn_healing = min(healing, getFireLoss())
		heal_overall_damage(brute_healing, burn_healing)
		healing -= burn_healing
		var/toxin_healing = min(healing, getToxLoss())
		apply_damage(-toxin_healing, TOX)
		apply_damage(-(healing - toxin_healing), CLONE)
		updatehealth()

		if(hardcore_rescue_damage_without_oxygen() + getOxyLoss() <= HARDCORE_RESCUE_DAMAGE_LIMIT && finish_hardcore_rescue(rescuer))
			rescuer.visible_message(SPAN_NOTICE("[src] draws a ragged breath after [rescuer]'s chest compressions."))
			break
	cpr_attempt_timer = 0

#undef HARDCORE_RESCUE_WINDOW
#undef HARDCORE_RESCUE_DAMAGE_LIMIT
#undef HARDCORE_CPR_COMPRESSIONS
#undef HARDCORE_CPR_INTERVAL
#undef HARDCORE_CPR_HEAL
#undef HARDCORE_CPR_OXY_HEAL
