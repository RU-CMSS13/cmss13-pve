/obj/item/chef_recipes //this one isn't actually a book its just pretending
	name = "Pans and Dishes: Your Way Around the Marine Kitchens"
	desc = "A huge book containing lots and lots of cooking recipes, perfect for those who wish to actually cook and not only stand in front of the microwave, staring at it."
	icon = 'icons/obj/items/books.dmi'
	icon_state = "cooked_book"
	item_state = "cooked_book"

	var/current_category
	var/list/recipe_list = list()
	var/search_text = ""

/obj/item/chef_recipes/attack_self(mob/user)
	. = ..()
	tgui_interact(user)

/obj/item/chef_recipes/tgui_interact(mob/user, datum/tgui/ui)
	. = ..()
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "cookbook", name)
		ui.open()

/obj/item/chef_recipes/ui_data()
	var/categories = list()
	for(var/category in GLOB.pcwj_cookbook_lookup)
		categories += category
	var/data = list(
		"categories" = categories,
		"recipes" = recipe_list,
		"current_category" = current_category,
		"search_text" = search_text,
	)

	. = data

/obj/item/chef_recipes/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return

	switch(action)
		if("set_category")
			current_category = params["name"]
			search_text = params["search_text"]
			recipe_list = isnull(current_category) ? list() : GLOB.pcwj_cookbook_lookup[current_category]
