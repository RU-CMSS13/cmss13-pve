/obj/item/reagent_container/food/snacks/wrapped/imported_snack
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_righthand.dmi',
	)
	var/list/snack_reagents
	var/show_remaining_pieces = FALSE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/Initialize(mapload)
	. = ..()
	for(var/reagent_id in snack_reagents)
		reagents.add_reagent(reagent_id, snack_reagents[reagent_id])

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/attack_self(mob/user)
	if(!package)
		return ..()

	package = FALSE
	icon_state = "[initial(icon_state)]_open"
	to_chat(user, SPAN_NOTICE("Вы открываете упаковку."))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, TRUE)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/On_Consume(mob/eater)
	if(show_remaining_pieces && reagents.total_volume > 0)
		var/pieces_remaining = clamp(CEILING(reagents.total_volume / bitesize, 1), 1, 4)
		icon_state = "[initial(icon_state)][pieces_remaining]"
	return ..()

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/kinder
	name = "Kinder"
	desc = "Плитка молочного шоколада с нежной молочной начинкой."
	icon_state = "kinder"
	item_state = "kinder"
	snack_reagents = list("coco" = 4, "milk" = 3, "sugar" = 2)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/smarties
	name = "Драже Smarties"
	desc = "Хрустящие разноцветные драже с шоколадной сердцевиной."
	icon_state = "smarties"
	item_state = "smarties"
	snack_reagents = list("coco" = 6, "sugar" = 6)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/chocolong
	name = "Chocolong"
	desc = "Длинный шоколадный батончик в зелёной обёртке из автоматов Weyland-Yutani."
	icon_state = "chocolong"
	item_state = "chocolong"
	snack_reagents = list("coco" = 6, "milk" = 2, "sugar" = 3)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy
	name = "Pizzy"
	desc = "Союзные хрустящие крекеры со вкусом томатов, сыра и пряностей."
	icon_state = "pizzy"
	item_state = "pizzy"
	snack_reagents = list("bread" = 8, "tomatojuice" = 2, "cheese" = 1, "sodiumchloride" = 1)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli
	name = "Perli"
	desc = "Пачка солёных кукурузных шариков из колониального автомата ЮПП."
	icon_state = "perli"
	item_state = "perli"
	snack_reagents = list("bread" = 7, "sodiumchloride" = 2)

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/waffeletten
	name = "Waffeletten"
	desc = "Тонкие вафельные трубочки в шоколаде, популярные в столовых ТВЕ."
	icon_state = "waffeletten"
	item_state = "waffeletten"
	snack_reagents = list("bread" = 6, "coco" = 3, "sugar" = 3)
	show_remaining_pieces = TRUE

/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit
	name = "HIT"
	desc = "Печенье Союзных Вооружённых Сил с густой шоколадной начинкой. Красную пачку продают в автоматах RedPrice на аванпостах ЮПП."
	icon_state = "hit"
	item_state = "hit"
	snack_reagents = list("bread" = 6, "coco" = 3, "sugar" = 3)
	show_remaining_pieces = TRUE

/obj/item/storage/gum/wridleys/spearmint/wrigleys
	name = "Wrigley's Spearmint"
	desc = "Три пластинки сладкой мятной жвачки в бумажной упаковке."
	icon = 'modular/smoking_port/icons/obj/items/food/junkfood.dmi'
	icon_state = "wrigleys"
	item_state = "wrigleys"
	storage_slots = 3
	item_icons = list(
		WEAR_L_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_lefthand.dmi',
		WEAR_R_HAND = 'modular/smoking_port/icons/mob/humans/onmob/inhands/items/food_righthand.dmi',
	)

/obj/item/storage/gum/wridleys/spearmint/wrigleys/update_icon()
	. = ..()
	if(!packaging_opened)
		return

	var/sticks = 0
	for(var/obj/item/reagent_container/food/gum/stick in contents)
		sticks++
	icon_state = sticks ? "wrigleys[sticks]" : "wrigleys_open"

/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_sodawater"
	crushed_icon = "upp_sodawater_crushed"
	item_state = "boda"

/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_darkcola"
	crushed_icon = "upp_darkcola_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_cola
	name = "Кола ЮПП"
	desc = "Красная банка сладкой газировки «Кул-Кола», которую выпускает Союз."
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_cola"
	crushed_icon = "upp_cola_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_cola/Initialize(mapload)
	. = ..()
	reagents.add_reagent("cola", 30)

/obj/item/reagent_container/food/drinks/cans/union_orange
	name = "Союзная апельсиновая газировка"
	desc = "Апельсиновая газировка в красно-золотой банке с одного из союзных заводов."
	icon = 'modular/smoking_port/icons/obj/items/food/drinkcans.dmi'
	icon_state = "upp_chinadrink"
	crushed_icon = "upp_chinadrink_crushed"
	item_state = "cola"

/obj/item/reagent_container/food/drinks/cans/union_orange/Initialize(mapload)
	. = ..()
	reagents.add_reagent("sodawater", 20)
	reagents.add_reagent("orangejuice", 10)

/obj/item/reagent_container/food/drinks/tea/upp/vending
	parent_type = /obj/item/reagent_container/food/drinks/cup
	name = "Чай ЮПП"
	desc = "Горячий чай в одноразовом пластиковом стакане."

/obj/item/reagent_container/food/drinks/tea/upp/vending/Initialize(mapload)
	. = ..()
	reagents.add_reagent("tea", 30)

/obj/item/reagent_container/food/drinks/upp_mug
	name = "Кружка ЮПП"
	desc = "Многоразовая кружка из столовой ЮПП."
	icon = 'modular/smoking_port/icons/obj/items/food/drinks.dmi'
	icon_state = "uppcup"
	item_state = "coffee"
	volume = 30
	center_of_mass = "x=16;y=8"

/obj/item/reagent_container/food/drinks/upp_mug/multistar
	name = "Кружка с орнаментом"
	icon_state = "multistarcup"

/obj/item/reagent_container/food/drinks/upp_mug/darkstar
	name = "Тёмная кружка со звездой"
	icon_state = "darkstarcup"

/obj/item/reagent_container/food/drinks/upp_mug/star
	name = "Красная кружка со звездой"
	icon_state = "starcup"

/obj/item/reagent_container/food/drinks/upp_mug/red
	name = "Красная кружка"
	icon_state = "redcup"

/obj/item/reagent_container/food/drinks/upp_mug/dark
	name = "Тёмная кружка"
	icon_state = "darkcup"

/obj/item/reagent_container/food/drinks/upp_mug/grey
	name = "Серая кружка"
	icon_state = "greycup"

/obj/item/reagent_container/food/drinks/upp_mug/metal
	name = "Металлическая кружка"
	icon_state = "metalcup"

/obj/item/reagent_container/food/drinks/upp_mug/holder
	name = "Стакан в подстаканнике"
	icon_state = "premiummugs"
	desc = "Чайный стакан в фигурном золотистом подстаканнике."
