/mob/living/carbon/human/proc/update_eyes()
	remove_overlay(EYES_LAYER)

	var/obj/limb/head/head = get_limb("head")

	if(!head || (head.status & LIMB_DESTROYED))
		return

	if(!(species.flags & HAS_EYELIDS) || eyelids_status == EYELID_OPEN || eyelids_status == EYELID_FLAYED)
		var/eye_icon = species.eyes == "eyes_yautja" ? 'modular/eyelids/icons/human_face.dmi' : 'icons/mob/humans/onmob/human_face.dmi'
		var/image/eyes = image(eye_icon, species.eyes, layer = -EYES_LAYER)
		eyes.color = list(null, null, null, null, rgb(r_eyes, g_eyes, b_eyes))
		overlays_standing[EYES_LAYER] = eyes
		apply_overlay(EYES_LAYER)
