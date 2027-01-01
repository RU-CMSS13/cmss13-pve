#ifdef UNIT_TESTS
#define PORT_ASSERT(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/storage_pr_ports
#ifdef STORAGE_PORT_TESTS
	focus = TRUE
#endif

/datum/unit_test/storage_pr_ports/Run()
	var/turf/home = run_loc_floor_bottom_left
	var/mob/living/carbon/human/human = allocate(/mob/living/carbon/human)
	var/obj/item/storage/pouch/pistol/holster = allocate(/obj/item/storage/pouch/pistol)
	var/obj/item/weapon/gun/pistol/m4a3/pistol = allocate(/obj/item/weapon/gun/pistol/m4a3)
	holster.forceMove(human)
	PORT_ASSERT(holster.attempt_item_insertion(pistol, TRUE, human), "Tether holster rejected pistol")
	PORT_ASSERT(holster.slung_item == pistol, "Holster failed to attach source retrieval element")
	holster.remove_from_storage(pistol, home)
	PORT_ASSERT(human.put_in_hands(pistol), "Holster did not allow drawing nearby pistol")
	human.drop_inv_item_on_ground(pistol)
	sleep(1 SECONDS)
	PORT_ASSERT(pistol.loc == home && holster.slung_item == pistol, "Dropped pistol lost its physical cord association")
	PORT_ASSERT(holster.sling_return(human) && pistol.loc == holster, "Cord failed manual retrieval of dropped pistol")
	holster.unsling()
	PORT_ASSERT(!holster.slung_item, "Manual detachment retained tether association")

	var/obj/item/storage/belt/gun/combat_rig/rig = allocate(/obj/item/storage/belt/gun/combat_rig)
	for(var/i in 1 to 3)
		var/obj/item/ammo_magazine/rifle/mag = allocate(/obj/item/ammo_magazine/rifle)
		PORT_ASSERT(rig.attempt_item_insertion(mag, TRUE, human), "Combat rig rejected one of three rifle magazines")
	var/obj/item/ammo_magazine/rifle/extra_rifle = allocate(/obj/item/ammo_magazine/rifle)
	PORT_ASSERT(!rig.can_be_inserted(extra_rifle, human, TRUE), "Combat rig exceeded three rifle magazines")
	for(var/i in 1 to 2)
		var/obj/item/ammo_magazine/pistol/mag = allocate(/obj/item/ammo_magazine/pistol)
		PORT_ASSERT(rig.attempt_item_insertion(mag, TRUE, human), "Combat rig rejected one of two pistol magazines")
	var/obj/item/ammo_magazine/pistol/extra_pistol = allocate(/obj/item/ammo_magazine/pistol)
	PORT_ASSERT(!rig.can_be_inserted(extra_pistol, human, TRUE), "Combat rig exceeded two pistol magazines")
	PORT_ASSERT(rig.attempt_item_insertion(pistol, TRUE, human), "Combat rig failed one gun plus five magazines capacity")
	PORT_ASSERT(rig.icon_state in icon_states(rig.icon), "Loaded combat rig has no inventory frame")
	PORT_ASSERT(rig.item_state in icon_states(rig.item_icons[WEAR_WAIST]), "Loaded combat rig has no worn frame")
	qdel(extra_pistol)
	var/obj/item/ammo_magazine/removed = locate(/obj/item/ammo_magazine/pistol) in rig
	rig.remove_from_storage(removed, home)
	PORT_ASSERT(rig.pistol_mags == 1, "Removing a magazine left the combat rig full")
	qdel(removed)

	var/obj/item/clothing/suit/marine/smartgunner/harness = allocate(/obj/item/clothing/suit/marine/smartgunner)
	var/obj/item/weapon/gun/smartgun/smartgun = allocate(/obj/item/weapon/gun/smartgun)
	human.wear_suit = harness
	harness.forceMove(human)
	smartgun.equipped(human, WEAR_J_STORE)
	PORT_ASSERT(smartgun.connected_harness == harness && harness.connected_gun == smartgun, "Native non-storage harness did not connect")
	smartgun.detach_harness()
	PORT_ASSERT(!smartgun.connected_harness && !harness.connected_gun, "Harness disconnect left dangling association")
	human.wear_suit = null

	var/obj/item/storage/gum/wridleys/spearmint/pack = allocate(/obj/item/storage/gum/wridleys/spearmint)
	PORT_ASSERT(length(pack.contents) == 7, "Gum pack did not fill original seven sticks")
	pack.attack_self(human)
	PORT_ASSERT(pack.packaging_opened && length(pack.contents) == 7, "Opening gum pack discarded its contents")
	pack.attack_self(human)
	var/obj/item/reagent_container/food/gum/gum = human.get_inactive_hand()
	PORT_ASSERT(istype(gum) && length(pack.contents) == 6, "Opened pack failed to dispense one gum stick")
	gum.unwrap(human)
	PORT_ASSERT(!gum.wrapped && locate(/obj/item/gum_wrapper) in home, "Unwrapping gum failed to create wrapper")
	human.drop_inv_item_on_ground(gum)
	PORT_ASSERT(human.equip_to_slot_if_possible(gum, WEAR_FACE), "Gum failed to equip to mouth")
	PORT_ASSERT(gum.chewed && gum.bubble_blower == human && gum.bubble in human.vis_contents, "Equipped gum failed chewing/visible bubble setup")
	gum.blow_bubble(human)
	PORT_ASSERT(gum.action_timer, "Blowing a bubble did not schedule its animation")
	human.drop_inv_item_on_ground(gum)
	PORT_ASSERT(!gum.can_be_inserted_into_storage(), "Sticky chewed gum can be put in a bag")
	gum.clean_blood("water")
	PORT_ASSERT(!QDELETED(gum), "Water incorrectly dissolved sticky gum")
	gum.clean_blood("soap")
	PORT_ASSERT(QDELETED(gum), "Soap failed to dissolve sticky gum")
	var/obj/bubblegum_bubble/mess = allocate(/obj/bubblegum_bubble)
	mess.popped = TRUE
	human.vis_contents += mess
	human.clean_blood(FALSE, "water")
	PORT_ASSERT(mess in human.vis_contents, "Water incorrectly removed burst gum")
	human.clean_blood(FALSE, "cleaner")
	PORT_ASSERT(!(mess in human.vis_contents), "Space cleaner failed to remove burst gum")
	log_test("Storage PR ports: tether draw/drop/retrieve/detach, combat capacities and art, native harness, gum packaging/chewing/bubbles/cleaning PASS")

#undef PORT_ASSERT
#endif
