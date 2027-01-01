/obj/item/weapon/gun/pistol/m1911/custom
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/guns_by_faction/USCM/pistols.dmi'

/obj/item/weapon/gun/revolver/cmb/custom
	icon = 'modular/new_varadero/icons/obj/items/weapons/guns/guns_by_faction/colony/revolvers.dmi'

/obj/item/pamphlet/upgradeable/science
	icon = 'modular/new_varadero/icons/obj/items/pamphlets.dmi'

/obj/item/device/defibrillator/low_charge/Initialize(mapload, ...)
	. = ..()
	dcell.charge = 100
	update_icon()

/datum/asset/spritesheet/gun_lineart/proc/varadero_register_original_lineart()
	for(var/state in list("m1911c", "black_spearhead", "m4ra"))
		if(!sprites[state])
			Insert(state, icon('modular/new_varadero/icons/obj/items/weapons/guns/lineart.dmi', state))

/obj/item/ammo_magazine
	var/bonus_overlay_icon

/obj/item/weapon/gun/proc/storage_underlay_icon(default_icon)
	return default_icon

/obj/item/weapon/gun/pistol/m1911/custom/storage_underlay_icon(default_icon)
	return 'modular/new_varadero/icons/obj/items/clothing/belts/holstered_guns.dmi'
