/obj/item/clothing/accessory/patch/loadout
	icon = 'modular/cm_pve/icons/loadout/ties.dmi'
	accessory_icons = list(WEAR_BODY = 'modular/cm_pve/icons/loadout/ties_onmob.dmi', WEAR_JACKET = 'modular/cm_pve/icons/loadout/ties_onmob.dmi')

/obj/item/clothing/accessory/patch/loadout/Initialize()
	. = ..()
	inv_overlay = image("icon" = 'modular/cm_pve/icons/loadout/ties.dmi', "icon_state" = "[item_state ? item_state : icon_state]")

/obj/item/clothing/accessory/patch/loadout/medic_patch
	name = "Field Medic patch"
	icon_state = "medicpatch"

/obj/item/clothing/accessory/patch/loadout/cec_patch
	name = "CEC patch"
	icon_state = "cecpatch"
	item_state_slots = list(WEAR_AS_GARB = "cecpatch")

/obj/item/clothing/accessory/patch/loadout/conam_patch
	name = "Con-Amalagated Corporation patch"
	icon_state = "conampatch"

/obj/item/clothing/accessory/patch/loadout/hyperdyne_patch
	name = "Hyperdyne Corporation patch"
	icon_state = "hyperdynepatch"
