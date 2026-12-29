/obj/item/clothing/mask/cigarette/belomor
	icon_on = "belcigon"
	icon_off = "belcigoff"
	type_butt = /obj/item/trash/cigbutt/ucigbutt
	name = "cigarette"
	desc = "A roll of tobacco, nicotine in a semi transparent paper, has a funny smell to it."
	item_state = "belcigoff"
	icon_state = "belcigoff"


/obj/item/clothing/mask/cigarette/cigar/spanish
	name = "Don Julian cigar"
	desc = "A fancy cigar packaged in Spain, supposedly. Comes in a vacuum sealed aluminum foil package to keep it fresh until the end of times. Has a portrain of man and a slogan 'Tradición desde 1880'."
	desc_lore = "An old brand of Spanish cigars originally based on Canary Islands, nowadays produced under the same brand on the off-world colonies and alike. Originally named after Julián Álvarez Granda, one of the most important figures of the tobacco industry in 19th century."
	icon_state = "cigar2_off"
	icon_on = "cigar2_on"
	icon_off = "cigar2_off"
	smoketime = 120 MINUTES


/obj/item/cigar_packet
	name = "Don Julian cigar"
	desc = "A fancy cigar packaged in Spain, supposedly. Comes in a vacuum sealed aluminum foil package to keep it fresh until the end of times. Has a portrait of man and a slogan 'Tradición desde 1880'."
	desc_lore = "An old brand of Spanish cigars originally based on Canary Islands, nowadays mostly produced under the same brand on the off-world colonies and alike. Originally named after Julián Álvarez Granda, one of the most important figures of the tobacco industry in 19th century."
	icon_state = "spanish_cigar"
	icon = 'modular/smoking_port/icons/obj/items/smoking/cigars.dmi'
	w_class = SIZE_SMALL


/obj/item/cigar_packet/attack_self(mob/smoker)
	..()
	var/obj/item/cigar = new /obj/item/clothing/mask/cigarette/cigar/spanish(smoker)
	smoker.temp_drop_inv_item(src)
	smoker.put_in_hands(cigar)
	smoker.put_in_hands(new /obj/item/trash/spanish_cigar)
	cigar.add_fingerprint(smoker)
	to_chat(smoker, SPAN_NOTICE("You open the cigar wrapper!"))
	playsound(src, 'sound/effects/pageturn2.ogg', 15, 1)
	qdel(src)
	return
