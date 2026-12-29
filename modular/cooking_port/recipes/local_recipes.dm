// Preserve fork recipes in the new step engine; no legacy microwave processor remains.
/datum/cooking/recipe/local_cookie
	container_type = /obj/item/reagent_container/cooking/oven
	product_type = /obj/item/reagent_container/food/snacks/cookie
	catalog_category = COOKBOOK_CATEGORY_DESSERTS
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/doughslice),
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/chocolatebar),
		PCWJ_ADD_REAGENT("milk", 5),
		PCWJ_ADD_REAGENT("sugar", 5),
		PCWJ_USE_OVEN(J_MED, 10 SECONDS),
	)
/datum/cooking/recipe/local_pancakes
	container_type = /obj/item/reagent_container/cooking/pan
	product_type = /obj/item/reagent_container/food/snacks/pancakes
	catalog_category = COOKBOOK_CATEGORY_BREAKFASTS
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/doughslice),
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/doughslice),
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/doughslice),
		PCWJ_ADD_REAGENT("milk", 5),
		PCWJ_USE_STOVE(J_MED, 10 SECONDS),
	)
/datum/cooking/recipe/local_donkpocket
	container_type = /obj/item/reagent_container/cooking/pan
	product_type = /obj/item/reagent_container/food/snacks/microwavable/donkpocket
	catalog_category = COOKBOOK_CATEGORY_SIDES
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/dough),
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/meatball),
		PCWJ_USE_STOVE(J_MED, 10 SECONDS),
	)
/datum/cooking/recipe/local_warm_snack
	catalog_category = COOKBOOK_CATEGORY_SIDES
/datum/cooking/recipe/local_warm_snack/create_product(datum/cooking/recipe_tracker/tracker)
	var/obj/item/reagent_container/cooking/container = tracker.container_parent
	var/obj/item/reagent_container/food/snacks/microwavable/food = locate(product_type) in container
	if(food && !food.warm)
		food.warm = TRUE
		food.reagents.add_reagent("bread", 1)
		food.reagents.add_reagent("meatprotein", 1)
		food.name = "Warm [food.name]"
		food.desc = food.warm_desc
	return food

/datum/cooking/recipe/local_warm_snack/donkpocket
	container_type = /obj/item/reagent_container/cooking/oven
	product_type = /obj/item/reagent_container/food/snacks/microwavable/donkpocket
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/microwavable/donkpocket),
		PCWJ_USE_OVEN(J_LO, 10 SECONDS),
	)

/datum/cooking/recipe/local_warm_snack/packaged_burrito
	container_type = /obj/item/reagent_container/cooking/oven
	product_type = /obj/item/reagent_container/food/snacks/microwavable/packaged_burrito
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/microwavable/packaged_burrito),
		PCWJ_USE_OVEN(J_LO, 10 SECONDS),
	)

/datum/cooking/recipe/local_warm_snack/packaged_burger
	container_type = /obj/item/reagent_container/cooking/oven
	product_type = /obj/item/reagent_container/food/snacks/microwavable/packaged_burger
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/microwavable/packaged_burger),
		PCWJ_USE_OVEN(J_LO, 10 SECONDS),
	)

/datum/cooking/recipe/local_warm_snack/packaged_hdogs
	container_type = /obj/item/reagent_container/cooking/oven
	product_type = /obj/item/reagent_container/food/snacks/microwavable/packaged_hdogs
	steps = list(
		PCWJ_ADD_ITEM(/obj/item/reagent_container/food/snacks/microwavable/packaged_hdogs),
		PCWJ_USE_OVEN(J_LO, 10 SECONDS),
	)
