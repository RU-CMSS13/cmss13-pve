/obj/item/book/manual/upphistory
	name = "The Raise And Steadying of the Union of Progressive Peoples, By Robert Mendes"
	desc = "A large, supposedly unbiased history book containing what's supposed to be the history of the so-called UPP."
	icon_state = "book_upp"
	item_state = "book_upp"
	author = "Historian Robert Mendes, United Americas"
	title = "The Raise And Steadying of the Union of Progressive Peoples, By Robert Mendes"

	dat = {"

		<html><head>
		</head><body class='Paper'

		<body>
		<iframe style="width:100%; height:85vh;" src="https://cm-ss13.com/wiki/UPP" frameborder="0" id="main_frame"></iframe>
		</body>

		</html>

		"}

/obj/item/ammo_box/proc/smoking_port_carried_box(slot)
	var/image/carried = image(icon, icon_state = icon_state)
	carried.overlays += overlays
	carried.color = color
	carried.transform = matrix().Scale(slot == WEAR_BACK ? 0.7 : 0.4)
	if(slot != WEAR_BACK)
		carried.pixel_x = slot == WEAR_L_HAND ? 6 : -6
		carried.pixel_y = -5
	return carried

/obj/item/ammo_box/magazine/misc/cigarettes/get_mob_overlay(mob/user_mob, slot)
	if(slot == WEAR_L_HAND || slot == WEAR_R_HAND)
		return smoking_port_carried_box(slot)
	return ..()
