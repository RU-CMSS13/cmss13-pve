/obj/structure/machinery/vending/dinnerware/Initialize(mapload)
	products = products.Copy()
	products[/obj/item/chef_recipes] = 3
	products[/obj/item/reagent_container/cooking/pan] = 5
	products[/obj/item/reagent_container/cooking/pot] = 5
	products[/obj/item/reagent_container/cooking/oven] = 5
	products[/obj/item/reagent_container/cooking/board] = 5
	products[/obj/item/reagent_container/cooking/bowl] = 5
	products[/obj/item/reagent_container/cooking/icecream_bowl] = 5
	products[/obj/item/reagent_container/cooking/sushimat] = 5
	products[/obj/item/reagent_container/cooking/deep_basket] = 5
	products[/obj/item/reagent_container/cooking/grill_grate] = 5
	return ..()
