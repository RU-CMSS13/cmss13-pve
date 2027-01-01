/obj/item/weapon/gun
	var/lineart_gun_icon

/obj/item/ammo_box/magazine
	var/deployed_object = /obj/structure/magazine_box

/obj/item/ammo_magazine/rifle/m41aMK1/training // SS220 EDIT: CM-PVE PR #169 — new training magazine subtype
	name = "\improper M41A training magazine"
	desc = "A long rectangular box magazine for the M41A. Holds 99 caseless 10x24mm training rounds."
	default_ammo = /datum/ammo/bullet/rifle/rubber
	ammo_band_color = AMMO_BAND_COLOR_TRAINING
