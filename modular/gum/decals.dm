/obj/effect/decal/cleanable/blood/gum
	name = "gum shmear"
	desc = "Its a wad of gum thats, evidently, gotten off worse from an encounter with a boot."
	density = FALSE
	anchored = TRUE
	layer = CATWALK_LAYER
	icon = 'modular/gum/icons/obj/items/food/gum.dmi'
	icon_state = "walked_on_s"
	mouse_opacity = TRUE
	cleaning_reagents_needed = CLEANABLE_BY_CLEANER|CLEANABLE_BY_SOAP
	drying_time = 2 MINUTES
	random_icon_states = list()
	cleanable_type = CLEANABLE_MISC
	amount = 1

/obj/effect/decal/cleanable/blood/gum/cleanup_cleanable(cleaning_reagent, override = FALSE)
	if(!gum_allows_cleanup(cleaning_reagent, override))
		return FALSE
	. = ..()
	if(!QDELING(src))
		qdel(src)
	return TRUE

/obj/effect/decal/cleanable/blood/gum/update_icon()
	// Gum keeps its flavor color, rather than inheriting the red blood tint.
	return
