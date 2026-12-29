/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees
	name = "Пачка дроже"
	desc = "Компактный картонный тубус коричневого цвета. На потертой упаковке едва различим принт с разноцветными шоколадными драже. Внутри — заветная порция сладкого, способная скрасить даже самую паршивую высадку. Настоящая классика для пайков морпехов."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "chocolate_dragees"
	package = TRUE

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 3)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	name = "Шоколадные драже"
	desc = "Горсть разноцветных шоколадных драже из открытой пачки."
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	icon_state = "smarties4"
	var/obj/item/trash/dessert_wrapper/wrapper = new(get_turf(user))
	wrapper.icon_state = "chocolate_dragees_wrapper"
	to_chat(user, SPAN_NOTICE("Вы открываете пачку. Внутри — разноцветные драже."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees/On_Consume(mob/eater)
	if(reagents.total_volume > 0)
		var/pieces_remaining = clamp(CEILING(reagents.total_volume * 4 / 6, 1), 1, 4)
		icon_state = "smarties[pieces_remaining]"
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — какао и сахар."))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral
	name = "Конфета Тутфирал"
	desc = "Темно-коричневая жевательная конфета с легким привкусом какао в закрученной на концах бумажке. В корпусе морской пехоты шутят, что этими батончиками можно заделывать пробоины в обшивке, но как сладость для MRE они просто незаменимы. Жевать придется долго — зато сахара хватит на весь патруль."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "tutfiral"
	package = TRUE
	bitesize = 2

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 3)
	reagents.add_reagent("sugar", 5)

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	icon_state = "tutfiral_open"
	desc = "Тёмно-коричневая жевательная конфета с лёгким привкусом какао."
	new /obj/item/trash/tutfiral_wrapper(get_turf(user))
	to_chat(user, SPAN_NOTICE("Вы разворачиваете конфету."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/trash/tutfiral_wrapper
	name = "Обёртка от Тутфирала"
	desc = "Смятая бумажка от жевательной конфеты."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "tutfiral_wrapper"
	w_class = SIZE_TINY

/obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE("На вкус — шоколад, какао и сахар."))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate
	name = "Шоколадка Мишутка"
	desc = "Сладкий молочный шоколад в скромной обертке с наивным изображением медведя на голубом фоне. На отдаленных аванпостах СНП такая плитка ценится дороже патронов: ее берегут для особого случая, делят по долькам на весь взвод или оставляют в разгрузке как талисман перед высадкой."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "mishutka"
	package = TRUE
	var/tasting_note = "На вкус — сахар, какао и детство."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/Initialize(mapload)
	. = ..()
	reagents.add_reagent("coco", 4)
	reagents.add_reagent("milk", 2)
	reagents.add_reagent("sugar", 3)

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	var/obj/item/trash/dessert_wrapper/wrapper = new(get_turf(user))
	wrapper.name = "Обёртка от [name]"
	wrapper.icon_state = "[icon_state]_wrapper"
	name = "Плитка шоколада"
	desc = "Плитка шоколада, разделённая на дольки."
	icon_state = "[icon_state]_tile"
	to_chat(user, SPAN_NOTICE("Вы снимаете обёртку с шоколадки."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/trash/dessert_wrapper
	name = "Обёртка от драже"
	desc = "Пустая обёртка от сладостей."
	icon = 'modular/mre_desserts/desserts.dmi'
	icon_state = "chocolate_dragees_wrapper"
	w_class = SIZE_TINY

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/On_Consume(mob/eater)
	if(bitecount == 1)
		to_chat(eater, SPAN_NOTICE(tasting_note))
	return ..()

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka
	name = "Шоколадка Аленка"
	desc = "Знаменитый молочный шоколад с узнаваемым детским портретом на этикетке. Сквозь столетия и световые годы дизайн обертки почти не изменился — разве что платочек стал защитного зеленого цвета. В разгрузке бойца СНП такая плитка служит и главным десертом, и лучшим талисманом на удачу."
	icon_state = "alenka"
	tasting_note = "На вкус — сахар и какао."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda
	name = "Шоколадка Звезда"
	desc = "Плитка сладкого шоколада в строгой красной обертке с золотой звездой и вертикальной надписью. Несмотря на суровый армейский вид, шоколад на удивление сладкий и оставляет приятное, отдаленное медовое послевкусие. Выдается бойцам СНП в составе усиленного рациона для поддержания сил и боевого духа в холодных секторах."
	icon_state = "zvezda"
	tasting_note = "На вкус — какао, сахар и мёд."

/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda/Initialize(mapload)
	. = ..()
	reagents.add_reagent("honey", 2)

/obj/item/storage/box/mre/proc/add_standard_mre_candy()
	if(!istypestrict(src, /obj/item/storage/box/mre))
		return
	new /obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/chocolate_dragees(src)
	new /obj/item/reagent_container/food/snacks/mre_food/uscm/dessert/tutfiral(src)
	storage_slots += 2
