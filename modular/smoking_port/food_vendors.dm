/obj/structure/machinery/vending/uppcola
	name = "\improper CoolCola brand drinks machine"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon = 'modular/smoking_port/icons/obj/structures/machinery/vending.dmi'
	icon_state = "colavend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor = 30,
		/obj/item/reagent_container/food/drinks/cans/union_cola = 15,
		/obj/item/reagent_container/food/drinks/tea/upp/vending = 12,
		/obj/item/reagent_container/food/drinks/cans/union_orange = 10,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppsoda
	name = "\improper Fresh brand soda drinks machine"
	desc = "An old sweet water vending machine, how did this end up here?"
	icon = 'modular/smoking_port/icons/obj/structures/machinery/vending.dmi'
	icon_state = "sodavend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(/obj/item/reagent_container/food/drinks/water = 30)
	contraband = list()
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppsnack
	name = "\improper RedPrice brand snack vendor"
	desc = "A Union snack machine stocked with crackers, dried fruit and preserved meat."
	icon = 'modular/smoking_port/icons/obj/structures/machinery/vending.dmi'
	icon_state = "upp_snackvend"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/snacks/cracker = 10,
		/obj/item/reagent_container/food/snacks/no_raisin = 10,
		/obj/item/reagent_container/food/snacks/sosjerky = 10,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy = 12,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli = 12,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka = 10,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda = 10,
	)
	contraband = list()
	prices = list(
		/obj/item/reagent_container/food/snacks/cracker = 2,
		/obj/item/reagent_container/food/snacks/no_raisin = 3,
		/obj/item/reagent_container/food/snacks/sosjerky = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/pizzy = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/perli = 4,
		/obj/item/reagent_container/food/snacks/wrapped/imported_snack/hit = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/kissel = 4,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/alenka = 5,
		/obj/item/reagent_container/food/snacks/mre_food/upp/dessert/milk_chocolate/zvezda = 5,
	)
	product_type = VENDOR_PRODUCT_TYPE_FOOD
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.


/obj/structure/machinery/vending/uppcoffee
	name = "\improper RedPrice hot drinks machine"
	desc = "A Union vending machine carrying hot drinks and reusable mugs."
	icon = 'modular/smoking_port/icons/obj/structures/machinery/vending.dmi'
	icon_state = "uppcoffee"
	product_ads = "For Tsar and Country.;Have you fulfilled your nutrition quota today?;Very nice!;We are simple people, for this is all we eat.;If there is a person, there is a problem. If there is no person, then there is no problem."
	products = list(
		/obj/item/reagent_container/food/drinks/tea/upp/vending = 20,
		/obj/item/reagent_container/food/drinks/coffee = 12,
		/obj/item/reagent_container/food/drinks/cans/boda/upp_vendor = 12,
		/obj/item/reagent_container/food/drinks/upp_mug = 6,
		/obj/item/reagent_container/food/drinks/upp_mug/multistar = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/darkstar = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/star = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/red = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/dark = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/grey = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/metal = 4,
		/obj/item/reagent_container/food/drinks/upp_mug/holder = 4,
	)
	contraband = list(/obj/item/reagent_container/food/drinks/cans/bodaplus/upp_vendor = 20)
	idle_power_usage = 211 //refrigerator - believe it or not, this is actually the average power consumption of a refrigerated vending machine according to NRCan.
