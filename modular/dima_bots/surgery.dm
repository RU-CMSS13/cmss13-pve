/datum/dima_bot
	var/datum/surgery/medic_operation

/datum/dima_bot/proc/internal_wound(obj/limb/limb)
	for(var/datum/wound/wound in limb.wounds)
		if(wound.internal)
			return TRUE
	return FALSE

/// Advance one native surgery step; never directly delete wounds or change incision depth.
/datum/dima_bot/proc/operate_internal(mob/living/carbon/human/patient, generation)
	var/datum/component/dima_ib_consent/consent = patient.GetComponent(/datum/component/dima_ib_consent)
	if(consent?.medic != src || consent.answer != "yes")
		return FALSE
	if(role != "medic" || !treatment_valid(patient, generation) || brain.current_target || brain.in_combat)
		return FALSE
	var/turf/open/floor = get_turf(patient)
	if(!istype(floor) || !floor.supports_surgery || patient.body_position != LYING_DOWN || (patient.pain?.feels_pain && patient.pain.reduction_pain < PAIN_REDUCTION_HEAVY))
		return FALSE
	for(var/obj/limb/limb as anything in patient.limbs)
		if((limb.status & LIMB_DESTROYED) || patient.get_sharp_obj_blocker(limb))
			continue
		var/zone = limb.name
		var/datum/surgery/operation = patient.active_surgeries[zone]
		if(operation && operation != medic_operation)
			continue
		if(!operation)
			var/type
			if(internal_wound(limb))
				type = patient.incision_depths[zone] == SURGERY_DEPTH_SURFACE ? /datum/surgery/open_incision : /datum/surgery/internal_bleeding
			else if(medic_operation?.affected_limb == limb && patient.incision_depths[zone] != SURGERY_DEPTH_SURFACE)
				type = /datum/surgery/close_incision
			else
				continue
			// Confirm every required tool before opening a surgical site.
			var/datum/surgery/template = new type
			var/complete_kit = TRUE
			for(var/step_type in template.steps)
				var/datum/surgery_step/required_step = GLOB.surgery_step_list[step_type]
				var/found = FALSE
				for(var/obj/item/tool in owned_items())
					if(required_step.tool_check(bot, tool, template))
						found = TRUE
						break
				if(!found)
					complete_kit = FALSE
			qdel(template)
			if(!complete_kit)
				wait_reason = "Не хватает хирургических инструментов."
				return FALSE
			operation = new type(patient, zone, limb)
			medic_operation = operation
		var/datum/surgery_step/step = GLOB.surgery_step_list[operation.steps[operation.status]]
		for(var/obj/item/tool in owned_items())
			if(!step.tool_check(bot, tool, operation))
				continue
			if(!hold_medical_item(tool))
				return FALSE
			bot.zone_selected = zone
			bot.a_intent_change(INTENT_HELP)
			operation.attempt_next_step(bot, tool)
			return_medical_item(tool)
			if(!has_internal_wounds(patient) && patient.incision_depths[zone] == SURGERY_DEPTH_SURFACE)
				ib_completed(patient)
			return TRUE
	return FALSE

/datum/dima_bot/proc/has_internal_wounds(mob/living/carbon/human/patient)
	for(var/obj/limb/limb as anything in patient.limbs)
		if(internal_wound(limb))
			return TRUE
	return FALSE
