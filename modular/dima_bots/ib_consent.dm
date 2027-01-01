/datum/component/dima_ib_consent
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/datum/dima_bot/medic
	var/answer
	var/support_given = FALSE
	var/expires
	var/list/buttons = list()

/datum/component/dima_ib_consent/proc/offer(datum/dima_bot/source)
	if(medic == source && answer != "done" && (answer || world.time < expires))
		return
	medic = source
	answer = null
	support_given = FALSE
	expires = world.time + 2 MINUTES
	addtimer(CALLBACK(src, PROC_REF(expire_offer)), 2 MINUTES)
	var/mob/living/carbon/human/patient = parent
	if(patient.client)
		winset(patient.client, "dima-bot-orders-u", "parent=default;name=U;command=Dima-Bot-Orders")
	var/offer_text = pick("Обнаружено внутреннее кровотечение! Простыми бинтами тут не обойтись. Будем оперировать на месте?", "У тебя внутреннее кровотечение, боец. Нужно вскрывать и зашивать. Готов к полевой операции?", "Хорошие новости: снаружи ты почти целый. Плохие: вся твоя кровь теперь внутри не там, где надо. Будем резать?", "Похоже, эта тварь отбила тебе ливер, приятель. У меня есть скальпель, пила и нитки. Устроим полевую хирургию?", "Стимуляторы тут как мертвому припарка, у тебя внутреннее кровотечение. Готов немного потерпеть, пока я в тебе покопаюсь?", "Бинтами это не заклеить, боец. Либо я тебя сейчас вскрываю и зашиваю, либо заказываем гроб. Режем?", "Слушай, у тебя внутри открылся фонтан. Наркоза у меня почти нет, но руки золотые. Проводим операцию?", "Не хочу пугать, но ты протекаешь изнутри. Ложись, сейчас быстренько заштопаем, как новенький будешь!")
	medic.bot.say(offer_text)
	medic.bot.langchat_speech(offer_text, get_mobs_in_view(7, medic.bot), GLOB.all_languages, "#55dd66", skip_language_check = TRUE)
	to_chat(patient, SPAN_NOTICE("U — Починить ИБ: Да / Нет."))

/datum/component/dima_ib_consent/proc/show_prompt()
	var/mob/patient = parent
	if(!medic || QDELETED(medic) || answer || world.time > expires || !patient.client)
		return FALSE
	clear_buttons()
	for(var/choice in list("title", "yes", "no"))
		var/atom/movable/screen/dima_ib_button/button = new
		button.consent = src
		button.choice = choice
		button.screen_loc = choice == "title" ? "CENTER-2,CENTER+1" : choice == "yes" ? "CENTER-1,CENTER" : "CENTER+1,CENTER"
		button.maptext = "<span style='background:#0b1c0b;color:#b1cc91;font-size:12px'>[choice == "title" ? "ПОЧИНИТЬ ИБ?" : choice == "yes" ? "ДА" : "НЕТ"]</span>"
		buttons += button
		patient.client.screen += button
	return TRUE

/datum/component/dima_ib_consent/proc/clear_buttons()
	var/mob/patient = parent
	for(var/atom/movable/screen/button in buttons)
		patient?.client?.screen -= button
		qdel(button)
	buttons.Cut()

/datum/component/dima_ib_consent/Destroy()
	clear_buttons()
	medic = null
	return ..()

/datum/component/dima_ib_consent/proc/respond(mob/user, choice)
	if(user != parent || answer || world.time > expires || !(choice in list("yes", "no")) || !medic || QDELETED(medic) || !medic.bot || QDELETED(medic.bot) || medic.bot.stat != CONSCIOUS || user.z != medic.bot.z || !(user in view(medic.brain.view_distance, medic.bot)))
		return FALSE
	answer = choice
	clear_buttons()
	medic.bot.say(choice == "yes" ? pick("Принято, начинаю операцию! Лежи смирно и не дергайся!", "Вас понял. Ввожу обезболивающее, готовлю скальпель. Отряд, прикройте нас!", "Вот и славно! Надеюсь, я еще помню, с какой стороны у людей печень.", "Ложись! Только не смотри вниз, а то еще в обморок хлопнешься раньше времени.", "Поехали! Если найду внутри что-то лишнее — оставлю себе на сувенир.", "Зубы сцепи покрепче, парень. Сейчас будет немного щекотно... и очень кроваво.", "Отлично, а то я уже заскучал без практики! Лежи смирно, пациент.", "Хороший выбор! Умереть ты всегда успеешь, а вот поваляться под скальпелем — редкая удача!") : pick("Как скажешь, солдат. Я предупредил: без хирургии ты долго не протянешь. Иди в тыл!", "Не говори, что я не предлагал!", "Отлично, сэкономлю нитки и обезболивающее для кого-нибудь более сговорчивого!", "Хозяин — барин. Только застрахуй жизнь, прежде чем снова полезешь в вентиляцию.", "Ладно, крутой парень, ходи с фонтаном внутри. Как надоест — позовешь, если еще сможешь говорить."))
	return TRUE

/atom/movable/screen/dima_ib_button
	icon = 'modular/dima_bots/icons/ib_button.png'
	mouse_opacity = MOUSE_OPACITY_OPAQUE
	maptext_width = 160
	maptext_height = 30
	var/datum/component/dima_ib_consent/consent
	var/choice

/atom/movable/screen/dima_ib_button/clicked(mob/user, list/mods, location, control, params)
	if(choice == "title")
		return TRUE
	if(!consent?.respond(user, choice))
		to_chat(user, SPAN_WARNING("Ответ недоступен: вопрос истёк или медик больше не видит вас."))
	return TRUE

/datum/dima_bot/proc/prepare_ib_patient(mob/living/carbon/human/patient, generation)
	if(!treatment_valid(patient, generation) || brain.current_target || brain.in_combat)
		return FALSE
	if(!istype(patient.buckled, /obj/structure/bed/roller))
		var/obj/structure/bed/roller/bed = locate() in get_turf(patient)
		if(!bed)
			var/obj/item/roller/folded = locate() in owned_items()
			if(!folded || !hold_medical_item(folded))
				wait_reason = "Нужна каталка."
				return FALSE
			folded.deploy_roller(bot, get_turf(patient))
			bed = locate() in get_turf(patient)
		if(bed && !bed.buckled_mob)
			bed.buckle_mob(patient, bot)
		return FALSE
	for(var/obj/limb/limb as anything in patient.limbs)
		if(!internal_wound(limb))
			continue
		var/obj/item/blocker = patient.get_sharp_obj_blocker(limb)
		if(blocker)
			if(blocker != patient.wear_suit && blocker != patient.head)
				wait_reason = "Одежда мешает доступу к ране."
				return FALSE
			if(do_after(bot, 2 SECONDS, INTERRUPT_ALL, BUSY_ICON_MEDICAL, patient) && treatment_valid(patient, generation))
				patient.drop_inv_item_on_ground(blocker)
			return FALSE
	return TRUE

/datum/dima_bot/proc/ib_completed(mob/living/carbon/human/patient)
	var/datum/component/dima_ib_consent/consent = patient.GetComponent(/datum/component/dima_ib_consent)
	if(consent?.medic != src || consent.answer != "yes")
		return
	consent.answer = "done"
	bot.say(pick("Операция завершена, внутреннее кровотечение остановлено. Можешь возвращаться в строй, боец.", "Готово, зашил! Показатели в норме, но первые пару минут не делай резких движений.", "Полевая хирургия прошла успешно. Швы наложены, сосуды целы, свободен, солдат!", "Закончил! Кровь больше не идет, броню можешь надевать обратно.", "Докладываю: боец прооперирован и возвращен в строй!", "Ну вот, заштопал лучше, чем твоя мама носки! Можешь снова лезть под пули.", "Готово! Правда, у меня вроде пара лишних деталей осталась... да шучу я, вставай!", "Всё, приятель, теперь ты снова герметичный! С тебя стакан", "Закончил! Шрам будет на всю грудь — девчонкам на орбите точно понравится!", "Ювелирная работа, даже в условиях этой дыры! Поднимайся, герой.", "Считай, что заново родился, морпех. А теперь марш отрабатывать мою анестезию!"))

/datum/component/dima_ib_consent/proc/expire_offer()
	if(!answer && world.time >= expires)
		clear_buttons()
