/obj/structure/magazine_box/arsenal
	icon = 'modular/weapons/icons/arsenal/boxes.dmi'
	icon_state = "harrier_reg_empty"

/obj/structure/magazine_box/arsenal/update_icon()
	if(!item_box)
		return
	var/amount = length(item_box.contents)
	var/capacity = item_box.num_of_magazines
	var/fill = "empty"
	if(amount >= capacity)
		fill = "full"
	else if(amount > capacity / 2)
		fill = "3"
	else if(amount > capacity / 4)
		fill = "2"
	else if(amount)
		fill = "1"
	icon_state = "[item_box.overlay_content]_[fill]"

/datum/ammo/bullet/rifle/harrier
	name = "12.7x55mm Standard bullet"
	damage = 55

/obj/item/ammo_magazine/harrier
	name = "\improper L92A3 Harrier Standard (12.7x55mm)"
	icon_state = "harrier_reg"
	default_ammo = /datum/ammo/bullet/rifle/harrier
	desc = "Боеприпасы для L92A3 Harrier. Вместимость — 20 патронов."
	icon = 'modular/weapons/icons/arsenal/magazines.dmi'
	caliber = "12.7x55mm"
	max_rounds = 20
	gun_type = /obj/item/weapon/gun/rifle/harrier
	flags_magazine = AMMUNITION_REFILLABLE|AMMUNITION_SLAP_TRANSFER

/obj/item/ammo_box/magazine/harrier
	name = "\improper L92A3 Harrier Standard x10"
	icon_state = "harrier_reg_closed"
	overlay_content = "harrier_reg"
	magazine_type = /obj/item/ammo_magazine/harrier
	desc = "Коробка с боеприпасами для L92A3 Harrier. Разверните её на полу, чтобы брать и возвращать магазины."
	icon = 'modular/weapons/icons/arsenal/boxes.dmi'
	icon_state_deployed = "harrier_reg_empty"
	overlay_gun_type = null
	overlay_ammo_type = null
	deployed_object = /obj/structure/magazine_box/arsenal
	num_of_magazines = 10
	flags_equip_slot = SLOT_BACK

/datum/ammo/bullet/rifle/ap/harrier
	name = "12.7x55mm AP bullet"
	damage = 45

/obj/item/ammo_magazine/harrier/ap
	name = "\improper L92A3 Harrier AP (12.7x55mm)"
	icon_state = "harrier_ap"
	default_ammo = /datum/ammo/bullet/rifle/ap/harrier

/obj/item/ammo_box/magazine/harrier/ap
	name = "\improper L92A3 Harrier AP x10"
	icon_state = "harrier_ap_closed"
	overlay_content = "harrier_ap"
	magazine_type = /obj/item/ammo_magazine/harrier/ap

/datum/ammo/bullet/rifle/incendiary/harrier
	name = "12.7x55mm Incendiary bullet"
	damage = 40

/obj/item/ammo_magazine/harrier/incen
	name = "\improper L92A3 Harrier Incendiary (12.7x55mm)"
	icon_state = "harrier_incen"
	default_ammo = /datum/ammo/bullet/rifle/incendiary/harrier

/obj/item/ammo_box/magazine/harrier/incen
	name = "\improper L92A3 Harrier Incendiary x10"
	icon_state = "harrier_incen_closed"
	overlay_content = "harrier_incen"
	magazine_type = /obj/item/ammo_magazine/harrier/incen

/datum/ammo/bullet/rifle/heap/harrier
	name = "12.7x55mm HEAP bullet"
	damage = 60

/obj/item/ammo_magazine/harrier/heap
	name = "\improper L92A3 Harrier HEAP (12.7x55mm)"
	icon_state = "harrier_heap"
	default_ammo = /datum/ammo/bullet/rifle/heap/harrier

/obj/item/ammo_box/magazine/harrier/heap
	name = "\improper L92A3 Harrier HEAP x10"
	icon_state = "harrier_heap_closed"
	overlay_content = "harrier_heap"
	magazine_type = /obj/item/ammo_magazine/harrier/heap

/obj/item/ammo_magazine/churchill
	name = "\improper L118A2 Churchill Standard (10x24mm)"
	icon_state = "churchill_reg"
	default_ammo = /datum/ammo/bullet/rifle
	desc = "Боеприпасы для L118A2 Churchill. Вместимость — 300 патронов."
	icon = 'modular/weapons/icons/arsenal/magazines.dmi'
	caliber = "10x24mm"
	max_rounds = 300
	gun_type = /obj/item/weapon/gun/rifle/lmg/churchill
	flags_magazine = AMMUNITION_REFILLABLE|AMMUNITION_SLAP_TRANSFER
	w_class = SIZE_MEDIUM
	reload_delay = 5

/obj/item/ammo_box/magazine/churchill
	name = "\improper L118A2 Churchill Standard x4"
	icon_state = "churchill_reg_closed"
	overlay_content = "churchill_reg"
	magazine_type = /obj/item/ammo_magazine/churchill
	desc = "Коробка с боеприпасами для L118A2 Churchill. Разверните её на полу, чтобы брать и возвращать магазины."
	icon = 'modular/weapons/icons/arsenal/boxes.dmi'
	icon_state_deployed = "churchill_reg_empty"
	overlay_gun_type = null
	overlay_ammo_type = null
	deployed_object = /obj/structure/magazine_box/arsenal
	num_of_magazines = 4
	flags_equip_slot = SLOT_BACK

/obj/item/ammo_magazine/churchill/ap
	name = "\improper L118A2 Churchill AP (10x24mm)"
	icon_state = "churchill_ap"
	default_ammo = /datum/ammo/bullet/rifle/ap

/obj/item/ammo_box/magazine/churchill/ap
	name = "\improper L118A2 Churchill AP x4"
	icon_state = "churchill_ap_closed"
	overlay_content = "churchill_ap"
	magazine_type = /obj/item/ammo_magazine/churchill/ap

/obj/item/ammo_magazine/churchill/incen
	name = "\improper L118A2 Churchill Incendiary (10x24mm)"
	icon_state = "churchill_incen"
	default_ammo = /datum/ammo/bullet/rifle/incendiary

/obj/item/ammo_box/magazine/churchill/incen
	name = "\improper L118A2 Churchill Incendiary x4"
	icon_state = "churchill_incen_closed"
	overlay_content = "churchill_incen"
	magazine_type = /obj/item/ammo_magazine/churchill/incen

/obj/item/ammo_magazine/churchill/heap
	name = "\improper L118A2 Churchill HEAP (10x24mm)"
	icon_state = "churchill_heap"
	default_ammo = /datum/ammo/bullet/rifle/heap

/obj/item/ammo_box/magazine/churchill/heap
	name = "\improper L118A2 Churchill HEAP x4"
	icon_state = "churchill_heap_closed"
	overlay_content = "churchill_heap"
	magazine_type = /obj/item/ammo_magazine/churchill/heap

/obj/item/ammo_magazine/spectre
	name = "\improper WY-AR9 Spectre Standard (9x39mm)"
	icon_state = "spectre_reg"
	default_ammo = /datum/ammo/bullet/smg
	desc = "Боеприпасы для WY-AR9 Spectre. Вместимость — 30 патронов."
	icon = 'modular/weapons/icons/arsenal/magazines.dmi'
	caliber = "9x39mm"
	max_rounds = 30
	gun_type = /obj/item/weapon/gun/smg/spectre
	flags_magazine = AMMUNITION_REFILLABLE|AMMUNITION_SLAP_TRANSFER

/obj/item/ammo_box/magazine/spectre
	name = "\improper WY-AR9 Spectre Standard x10"
	icon_state = "spectre_reg_closed"
	overlay_content = "spectre_reg"
	magazine_type = /obj/item/ammo_magazine/spectre
	desc = "Коробка с боеприпасами для WY-AR9 Spectre. Разверните её на полу, чтобы брать и возвращать магазины."
	icon = 'modular/weapons/icons/arsenal/boxes.dmi'
	icon_state_deployed = "spectre_reg_empty"
	overlay_gun_type = null
	overlay_ammo_type = null
	deployed_object = /obj/structure/magazine_box/arsenal
	num_of_magazines = 10
	flags_equip_slot = SLOT_BACK

/obj/item/ammo_magazine/spectre/ap
	name = "\improper WY-AR9 Spectre AP (9x39mm)"
	icon_state = "spectre_ap"
	default_ammo = /datum/ammo/bullet/smg/ap

/obj/item/ammo_box/magazine/spectre/ap
	name = "\improper WY-AR9 Spectre AP x10"
	icon_state = "spectre_ap_closed"
	overlay_content = "spectre_ap"
	magazine_type = /obj/item/ammo_magazine/spectre/ap

/obj/item/ammo_magazine/spectre/incen
	name = "\improper WY-AR9 Spectre Incendiary (9x39mm)"
	icon_state = "spectre_incen"
	default_ammo = /datum/ammo/bullet/smg/incendiary

/obj/item/ammo_box/magazine/spectre/incen
	name = "\improper WY-AR9 Spectre Incendiary x10"
	icon_state = "spectre_incen_closed"
	overlay_content = "spectre_incen"
	magazine_type = /obj/item/ammo_magazine/spectre/incen

/obj/item/ammo_magazine/spectre/heap
	name = "\improper WY-AR9 Spectre HEAP (9x39mm)"
	icon_state = "spectre_heap"
	default_ammo = /datum/ammo/bullet/smg/heap

/obj/item/ammo_box/magazine/spectre/heap
	name = "\improper WY-AR9 Spectre HEAP x10"
	icon_state = "spectre_heap_closed"
	overlay_content = "spectre_heap"
	magazine_type = /obj/item/ammo_magazine/spectre/heap

/obj/item/ammo_magazine/spectre/duplex
	name = "\improper WY-AR9 Spectre Duplex (9x39mm)"
	icon_state = "spectre_duplex"
	default_ammo = /datum/ammo/bullet/smg/pve

/obj/item/ammo_box/magazine/spectre/duplex
	name = "\improper WY-AR9 Spectre Duplex x10"
	icon_state = "spectre_duplex_closed"
	overlay_content = "spectre_duplex"
	magazine_type = /obj/item/ammo_magazine/spectre/duplex

