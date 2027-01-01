/obj/structure/machinery/vending/cigarette/upp
	name = "Rising Sun brand cigarette vendor"
	desc = "A state-owned cigarette vendor. Its drab colour was chosen to discourage purchases, but its existence is an admittance to the necessity for such machines to exist in the first place."
	product_slogans = "Let the Red Star shine to you in the darkness!;We went to space first! Celebrate that with Laika!;A person from a technical junkyard becomes an active builder of socialism, chose Belomorkanal, build your future!"
	product_ads = "Let the Red Star shine to you in the darkness!;We went to space first! Celebrate that with Laika!;A person from a technical junkyard becomes an active builder of socialism, chose Belomorkanal, build your future!"
	icon_state = "chinacigvend"
	icon_deny = "chinacigvend_deny"
	icon_vend = "chinacigvend_vend"
	premium = list(/obj/item/cigar_packet = 5)
	products = list(
		/obj/item/storage/fancy/cigarettes/laika = 10,
		/obj/item/clothing/mask/cigarette/cigar/cohiba = 3,
		/obj/item/storage/fancy/cigarettes/red_star = 20,
		/obj/item/storage/fancy/cigarettes/belomor = 10,

		/obj/item/storage/box/matches = 15,
		/obj/item/tool/lighter/random = 10,
	)
	prices = list(
		/obj/item/storage/fancy/cigarettes/laika = 15,
		/obj/item/clothing/mask/cigarette/cigar/cohiba = 20,
		/obj/item/storage/fancy/cigarettes/red_star = 8,
		/obj/item/storage/fancy/cigarettes/belomor = 10,

		/obj/item/storage/box/matches = 1,
		/obj/item/tool/lighter/random = 3,
	)
	product_type = VENDOR_PRODUCT_TYPE_NICOTINE


/obj/structure/machinery/vending/cigarette/Initialize(mapload, ...)
	if(type == /obj/structure/machinery/vending/cigarette || type == /obj/structure/machinery/vending/cigarette/free || istype(src, /obj/structure/machinery/vending/cigarette/wy))
		products = products.Copy()
		prices = prices.Copy()
		products[/obj/item/storage/fancy/cigarettes/camel] = 20
		products[/obj/item/storage/fancy/cigarettes/air_force_one] = 20
		var/free_vendor = type == /obj/structure/machinery/vending/cigarette/free || istype(src, /obj/structure/machinery/vending/cigarette/wy/free)
		prices[/obj/item/storage/fancy/cigarettes/camel] = free_vendor ? 0 : 30
		prices[/obj/item/storage/fancy/cigarettes/air_force_one] = free_vendor ? 0 : 40
	return ..()
