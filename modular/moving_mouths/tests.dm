#ifdef UNIT_TESTS
/datum/unit_test/moving_mouths_port
#ifdef MOVING_MOUTH_TESTS
	focus = TRUE
#endif

/datum/unit_test/moving_mouths_port/Run()
	var/mob/living/carbon/human/human = allocate(/mob/living/carbon/human)
	var/obj/limb/mouth/mouth = human.get_mouth()
	if(!mouth)
		return Fail("Human did not receive a moving mouth", __FILE__, __LINE__)
	human.move_mouth(1, 1)
	if(mouth.icon_state != "toothy" || !(mouth in human.vis_contents))
		return Fail("Talking mouth did not render source state", __FILE__, __LINE__)
	var/obj/item/clothing/mask/mask = allocate(/obj/item/clothing/mask)
	human.wear_mask = mask
	human.update_mouth()
	if(mouth.icon_state != "none")
		return Fail("Mask did not hide the mouth", __FILE__, __LINE__)
	human.wear_mask = null
	human.m_style = "gap_left"
	human.move_mouth(1, 1)
	if(mouth.icon_state != "gap_left")
		return Fail("Configured mouth style was not applied", __FILE__, __LINE__)
	var/obj/limb/mouth/old_mouth = mouth
	human.set_species(SPECIES_YAUTJA)
	if(human.get_mouth() == old_mouth || old_mouth in human.contents)
		return Fail("Species change retained an obsolete moving mouth", __FILE__, __LINE__)
	var/datum/emote/living/carbon/human/laugh/laugh_emote = new
	if(laugh_emote.move_mouth != -3)
		return Fail("Source emote mouth timing was not installed", __FILE__, __LINE__)
	qdel(laugh_emote)
	var/mob/living/carbon/human/yautja/hunter = allocate(/mob/living/carbon/human/yautja)
	hunter.set_species(SPECIES_YAUTJA)
	var/obj/limb/mouth/mandibles = hunter.get_mouth()
	if(!mandibles)
		return Fail("Yautja did not receive mandibles", __FILE__, __LINE__)
	hunter.move_mouth(1, 2)
	if(!findtext(mandibles.icon_state, "_scream"))
		return Fail("Yautja roar did not choose the source mouth frame", __FILE__, __LINE__)
	log_world("Moving Mouths port: human style, mask, emote timing, yautja mandibles PASS")
#endif
