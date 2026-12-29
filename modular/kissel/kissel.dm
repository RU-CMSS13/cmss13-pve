/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel
	name = "Кисель"
	desc = "Прессованный брикет сухого киселя в скромной бумажной обертке с красными узорами и рисунком ягод. Стандартный углеводный концентрат из боевого рациона Союзных Вооруженных Сил. По инструкции его полагается разводить в кипятке, но в окопах и десантных капсулах бойцы предпочитают грызть его всухомятку — отличный сладкий перекус."
	icon = 'modular/kissel/kissel.dmi'
	icon_state = "kissel_briquette"
	package = TRUE

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/Initialize(mapload)
	. = ..()
	reagents.add_reagent("kissel_concentrate", 6)

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	name = "Розовый кубик киселя"
	desc = "Сухой кубик ягодного концентрата. Его можно съесть или развести в воде."
	icon_state = "kissel_cube"
	new /obj/item/trash/kissel_wrapper(get_turf(user))
	to_chat(user, SPAN_NOTICE("Вы снимаете бумажную обёртку с киселя."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)
	user.update_inv_l_hand()
	user.update_inv_r_hand()

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/get_examine_text(mob/user)
	. = ..()
	if(package)
		. += SPAN_NOTICE("Распакуйте брикет в руке.")
	else
		. += SPAN_NOTICE("Съешьте кубик или используйте его на открытой ёмкости с чистой водой.")

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel/afterattack(obj/target, mob/user, proximity)
	if(!proximity || QDELETED(src))
		return ..()

	var/obj/item/reagent_container/container = target
	if(!istype(container) || !container.reagents || istype(container, /obj/item/reagent_container/food/snacks))
		return ..()
	if(package)
		to_chat(user, SPAN_WARNING("Сначала снимите обёртку с киселя."))
		return TRUE
	if(!container.is_open_container())
		to_chat(user, SPAN_WARNING("Сначала откройте ёмкость."))
		return TRUE

	var/datum/reagents/liquid = container.reagents
	var/water_amount = liquid.get_reagent_amount("water")
	if(water_amount < 10 || water_amount < liquid.total_volume)
		to_chat(user, SPAN_WARNING("Чтобы развести кисель, нужно хотя бы 10 единиц чистой воды."))
		return TRUE

	var/concentrate_amount = reagents.get_reagent_amount("kissel_concentrate")
	if(concentrate_amount <= 0)
		return TRUE

	var/portion = min(water_amount, concentrate_amount * 5)
	liquid.remove_reagent("water", portion, safety = TRUE)
	liquid.add_reagent("berry_kissel", portion)
	to_chat(user, SPAN_NOTICE("Вы разводите кисель в воде."))
	qdel(src)
	return TRUE

/obj/item/trash/kissel_wrapper
	name = "Обёртка от киселя"
	desc = "Смятая бумажная обёртка с красным узором."
	icon = 'modular/kissel/kissel.dmi'
	icon_state = "kissel_wrapper"
	w_class = SIZE_TINY

/obj/item/reagent_container/food/drinks/drinkingglass/proc/show_berry_kissel()
	var/kissel_amount = reagents.get_reagent_amount("berry_kissel")
	if(kissel_amount && kissel_amount + reagents.get_reagent_amount("water") >= reagents.total_volume)
		icon = 'modular/kissel/kissel.dmi'
		icon_state = "kissel_glass"
		name = "Стакан ягодного киселя"
		desc = "Прозрачный стакан с розовым ягодным киселём."
		center_of_mass = "x=16;y=10"
		return TRUE
	if(icon == 'modular/kissel/kissel.dmi')
		icon = initial(icon)
	return FALSE

/datum/reagent/nutriment/kissel_concentrate
	name = "Концентрат киселя"
	id = "kissel_concentrate"
	description = "Прессованный ягодно-сахарный концентрат."
	color = "#eb87ac"
	properties = list(PROPERTY_NUTRITIOUS = 1)
	flags = REAGENT_SCANNABLE|REAGENT_NO_GENERATION

/datum/reagent/drink/berry_kissel
	name = "Ягодный кисель"
	id = "berry_kissel"
	description = "Сухой ягодный концентрат, разведённый водой."
	color = "#f465a2"
	nutriment_factor = 1.5 * REAGENTS_METABOLISM
	flags = REAGENT_SCANNABLE|REAGENT_NO_GENERATION

/datum/reagent/nutriment/kissel_concentrate/reaction_mob(mob/M, method = TOUCH, volume, permeable)
	. = ..()
	if(method == INGEST)
		to_chat(M, SPAN_NOTICE("На вкус — сахар и ягоды."))

/datum/reagent/drink/berry_kissel/reaction_mob(mob/M, method = TOUCH, volume, permeable)
	. = ..()
	if(method == INGEST)
		to_chat(M, SPAN_NOTICE("На вкус — сладкая вода и ягоды."))