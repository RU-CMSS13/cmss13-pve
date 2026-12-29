/obj/item/ammo_box/magazine
	var/is_cigarettes = FALSE
	var/contents_name = "magazine"

/obj/item/ammo_box/magazine/misc/cigarettes
	limit_per_tile = 2
	num_of_magazines = 8
	is_cigarettes = TRUE
	contents_name = "cigarette pack"


/obj/item/ammo_box/magazine/misc/cigarettes/update_icon()
	if(overlays)
		overlays.Cut()
	overlays += image(icon, icon_state = "[icon_state]_lid") //adding lid


/obj/item/ammo_box/magazine/misc/cigarettes/red_star_block
	name = "\improper block of Red Star cigarette packets"
	desc = "A box of rather patriotic cigarettes!"
	magazine_type = /obj/item/storage/fancy/cigarettes/red_star
	icon_state = "rspaket_block"
	overlay_content = "_rspaket_block"


/obj/item/ammo_box/magazine/misc/cigarettes/red_star_block/empty
	empty = TRUE

/obj/item/ammo_box/magazine/misc/cigarettes
	icon = 'modular/smoking_port/icons/obj/items/weapons/guns/ammo_boxes/boxes_and_lids.dmi'

/obj/item/ammo_box/magazine/misc/mre
	contents_name = "ration"
/obj/item/ammo_box/magazine/misc/flares
	contents_name = "flare pack"
/obj/item/ammo_box/magazine/misc/flashlight
	contents_name = "flashlight"
/obj/item/ammo_box/magazine/misc/power_cell
	contents_name = "battery"

/obj/structure/magazine_box/proc/smoking_port_carton_icon()
	if(!item_box?.is_cigarettes)
		return FALSE
	icon = item_box.icon
	overlays.Cut()
	var/remaining = min(8, length(item_box.contents))
	if(remaining)
		overlays += image('modular/smoking_port/icons/obj/items/weapons/guns/ammo_boxes/magazines.dmi', "cig[item_box.overlay_content]_[remaining]")
	return TRUE
