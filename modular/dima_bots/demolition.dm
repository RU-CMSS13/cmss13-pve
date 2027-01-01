/datum/dima_bot
	var/turf/closed/wall/demolition_target
	var/demolition_generation

/datum/dima_bot/proc/request_demolition(mob/living/carbon/human/player)
	if(role != "technician" || commander != player || !can_take_command(player) || working)
		return FALSE
	var/obj/item/explosive/plastic/charge = locate() in owned_items()
	if(!charge || charge.active)
		bot.say("У меня нет свободного взрывного заряда.")
		return FALSE
	var/datum/component/dima_bot_controls/controls = player.GetComponent(/datum/component/dima_bot_controls)
	controls.pending_demolition = src
	controls.demolition_expires = world.time + 30 SECONDS
	to_chat(player, SPAN_NOTICE("Укажите на стену в течение 30 секунд."))
	return TRUE

/datum/component/dima_bot_controls/proc/demolition_point(atom/target)
	if(!pending_demolition)
		return FALSE
	var/datum/dima_bot/member = pending_demolition
	pending_demolition = null
	if(QDELETED(member) || world.time > demolition_expires || !istype(target, /turf/closed/wall) || member.commander != player || !member.can_take_command(player) || !(target in view(player)) || !(target in view(member.brain.view_distance, member.bot)))
		to_chat(player, SPAN_WARNING("Нужна видимая стена и инженер под вашим командованием."))
		return TRUE
	if(member.issue_order(player, "follow"))
		member.demolition_target = target
		member.demolition_generation = member.order_generation
	return TRUE

/datum/dima_bot/proc/demolition_step()
	var/turf/closed/wall/target = demolition_target
	if(!istype(target) || QDELETED(target) || order_generation != demolition_generation || !can_take_command(commander))
		demolition_target = null
		return
	if(!bot.Adjacent(target))
		for(var/turf/open/approach in orange(1, target))
			if(!approach.density && !fire_at(approach))
				move_for_order(approach)
				return
		order_blocked(null)
		return
	var/obj/item/explosive/plastic/charge = locate() in owned_items()
	demolition_target = null
	if(!charge || charge.active || !charge.can_place(bot, target) || !hold_medical_item(charge))
		bot.say("Не могу установить заряд здесь.")
		return
	working = TRUE
	bot.a_intent_change(INTENT_HELP)
	charge.afterattack(target, bot, TRUE)
	if(!QDELETED(charge) && charge.active && charge.plant_target == target)
		bot.say(pick("Заряд на месте, начинаю взведение!", "Сейчас мы сделаем себе новую дверь! Ставлю заряд!", "Тук-тук, ублюдки! Доставка горячего от саперов USCM!", "Если я перепутаю провода, было приятно с вами служить, парни!", "Время устроить небольшую перепланировку в этой дыре!", "Немного пластида решат любую проблему с запертыми дверями!", "Смотрите не чихните, пока я это креплю!", "Спорим, «Вейланд-Ютани» спишет этот ремонт на несчастный случай?"))
	else
		return_medical_item(charge)
	working = FALSE

/datum/ai_action/dima_demolition
	name = "Dima controlled demolition"
	action_flags = ACTION_USING_HANDS|ACTION_USING_LEGS

/datum/ai_action/dima_demolition/get_weight(datum/human_ai_brain/brain)
	var/datum/dima_bot/member = brain.dima_controller
	return member?.demolition_target && !member.working && !brain.in_combat && !brain.current_target ? 11 : 0

/datum/ai_action/dima_demolition/trigger_action()
	INVOKE_ASYNC(brain.dima_controller, TYPE_PROC_REF(/datum/dima_bot, demolition_step))
	return ONGOING_ACTION_COMPLETED
