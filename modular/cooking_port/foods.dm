
/obj/item/reagent_container/food/snacks/tortilla
	name = "tortilla"
	desc = "A baked flatbread, perfect for tacos."
	icon = 'modular/cooking_port/icons/obj/items/food/food_ingredients.dmi'
	icon_state = "tortilla"
	bitesize = 3

/obj/item/reagent_container/food/snacks/tortilla/Initialize(mapload, ...)
	. = ..()
	reagents.add_reagent("nutriment", 7)


/obj/item/reagent_container/food/snacks/raw_bacon
	name = "raw bacon"
	desc = "God's gift to man in uncooked form."
	icon = 'modular/cooking_port/icons/obj/items/food/meat.dmi'
	icon_state = "raw_bacon"

/obj/item/reagent_container/food/snacks/raw_bacon/Initialize()
	. = ..()
	reagents.add_reagent("meatprotein", 1)

/obj/item/reagent_container/food/snacks/bacon
	name = "bacon"
	desc = "It looks crispy and tastes amazing! Mmm... Bacon."
	icon = 'modular/cooking_port/icons/obj/items/food/meat.dmi'
	icon_state = "bacon"

/obj/item/reagent_container/food/snacks/bacon/Initialize()
	. = ..()
	reagents.add_reagent("meatprotein", 4)


/obj/item/reagent_container/food/snacks/rawmeatball/get_examine_text(mob/user)
	. = ..()
	. += SPAN_NOTICE("Use self-use to flatten it into a patty.")

/obj/item/reagent_container/food/snacks/rawmeatball/attack_self(mob/user)
	user.visible_message(
		SPAN_NOTICE("[user] flattens [src] into a patty."),
		SPAN_NOTICE("You flatten [src] into a raw patty.")
	)
	playsound(user, 'sound/effects/blobattack.ogg', 50, TRUE)
	var/obj/item/reagent_container/food/snacks/meat/patty_raw/M = new(get_turf(user))
	user.drop_held_item(src)
	qdel(src)
	user.put_in_hands(M)
	return TRUE


/obj/item/reagent_container/food/snacks/meat/patty
	name = "patty"
	desc = "A juicy cooked patty, ready to be slapped between two buns."
	icon = 'modular/cooking_port/icons/obj/items/food/food_ingredients.dmi'
	icon_state = "patty"

/obj/item/reagent_container/food/snacks/meat/patty_raw
	name = "raw patty"
	desc = "A raw patty ready to be grilled into a juicy and delicious burger."
	icon = 'modular/cooking_port/icons/obj/items/food/food_ingredients.dmi'
	icon_state = "patty_raw"

/obj/item/reagent_container/food/snacks/meat/patty_raw/get_examine_text(mob/user)
	. = ..()
	. += SPAN_NOTICE("Use self-use to shape it into a raw meatball.")

/obj/item/reagent_container/food/snacks/meat/patty_raw/attack_self(mob/user)
	user.visible_message(
		SPAN_NOTICE("[user] shapes [src] into a raw meatball."),
		SPAN_NOTICE("You shape [src] into a raw meatball.")
	)
	playsound(user, 'sound/effects/blobattack.ogg', 50, 1)
	var/obj/item/reagent_container/food/snacks/rawmeatball/M = new(get_turf(user))
	user.drop_held_item(src)
	qdel(src)
	user.put_in_hands(M)

/obj/item/reagent_container/food/snacks/meat/ground_meat
	name = "ground meat"
	desc = "Some meat that has been minced with a processor."
	icon = 'modular/cooking_port/icons/obj/items/food/food_ingredients.dmi'
	icon_state = "groundbeef"
	filling_color = "#DB0000"

/obj/item/reagent_container/food/snacks/meat/ground_meat/get_examine_text(mob/user)
	. = ..()
	. += SPAN_NOTICE("Use self-use to shape it into a raw meatball.")

/obj/item/reagent_container/food/snacks/meat/ground_meat/attack_self(mob/living/user)
	user.visible_message(
		SPAN_NOTICE("[user] shapes [src] into a ball."),
		SPAN_NOTICE("You shape [src] into a ball of raw ground meat.")
	)
	playsound(user, 'sound/effects/blobattack.ogg', 50, TRUE)
	var/obj/item/reagent_container/food/snacks/rawmeatball/M = new(get_turf(user))
	user.drop_held_item(src)
	qdel(src)
	user.put_in_hands(M)
	return TRUE
