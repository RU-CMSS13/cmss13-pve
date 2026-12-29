/obj/item/storage/pouch/sling
	name = "sling pouch"
	desc = "Keeps a single item tethered to a strap, allowing for easy retrieval."
	storage_slots = 1
	max_w_class = SIZE_MEDIUM
	icon_state = "sling"
	can_hold = list(/obj/item/device, /obj/item/tool)
	bypass_w_limit = list(/obj/item/tool/shovel/etool)
	storage_flags = STORAGE_FLAGS_POUCH|STORAGE_USING_DRAWING_METHOD
	allow_drop_retrieval = TRUE
	sling_range = 2
	retrieval_name = "sling"
	tether_icon = "rope"
