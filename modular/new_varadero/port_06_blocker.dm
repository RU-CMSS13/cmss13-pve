/obj/structure/blocker/cloudblocker
	name = "storm clouds" // same as fog blocker just lacks procs to prevent processing strain
	desc = "A dense clumping of storm clouds, too thick to get a clear glimps through or traverse."
	icon = 'modular/new_varadero/icons/effects/effects.dmi'
	icon_state = "smoke"
	opacity = TRUE


/obj/structure/blocker/cloudblocker/attack_hand(mob/M) // needed for fog to render????
	to_chat(M, SPAN_NOTICE("You peer through the storm clouds, but it's impossible to tell what's hidden within..."))


/obj/structure/blocker/cloudblocker/attack_alien(M)
	attack_hand(M)
	return XENO_NONCOMBAT_ACTION
