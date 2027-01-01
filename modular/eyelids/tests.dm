#ifdef UNIT_TESTS
#define EYELID_ASSERT(condition, message) if(!(condition)) { return Fail(message, __FILE__, __LINE__) }
/datum/unit_test/moving_eyelids
#ifdef EYELID_TESTS
	focus = TRUE
#endif

/datum/unit_test/moving_eyelids/Run()
	var/mob/living/carbon/human/human = allocate(/mob/living/carbon/human)
	human.dir = SOUTH
	human.stop_eyelid_timers()
	human.apply_eyelid_state(EYELID_OPEN)
	EYELID_ASSERT(human.overlays_standing[EYES_LAYER], "Human eyes missing from separate overlay")
	var/icon/human_open = getFlatIcon(human, no_anim = TRUE)
	fcopy(human_open, "output/upstream-ports/human-eyes-open.png")
	human.emote("closeeyes")
	EYELID_ASSERT(human.eyelids_status == EYELID_CLOSED_VOLUNTARILY && !human.overlays_standing[EYES_LAYER], "Closing eyes did not hide eyes")
	human.handle_eyelid_blinking()
	EYELID_ASSERT(human.eyelids_status == EYELID_CLOSED_VOLUNTARILY, "Life blink reopened voluntarily closed eyes")
	var/icon/human_closed = getFlatIcon(human, no_anim = TRUE)
	fcopy(human_closed, "output/upstream-ports/human-eyes-closed.png")
	EYELID_ASSERT(rendered_pixels_differ(human_open, human_closed), "Closed human eyelids did not change visible character pixels")
	human.emote("openeyes")
	EYELID_ASSERT(human.eyelids_status == EYELID_OPEN && !human.eyelid_timer, "Open-eyes emote left stale reminder")
	human.next_blink_at = world.time
	human.Life(1)
	EYELID_ASSERT(human.eyelids_status == EYELID_CLOSED && human.eyelid_timer, "Real human Life did not start native blink")
	var/icon/life_closed = getFlatIcon(human, no_anim = TRUE)
	fcopy(life_closed, "output/upstream-ports/human-life-blink-closed.png")
	EYELID_ASSERT(rendered_pixels_differ(human_open, life_closed), "Natural Life blink did not visibly close the character eyes")
	sleep(1 SECONDS)
	EYELID_ASSERT(human.eyelids_status == EYELID_OPEN && !human.eyelid_timer, "Native blink did not finish")
	fcopy(getFlatIcon(human, no_anim = TRUE), "output/upstream-ports/human-life-blink-open.png")
	human.set_stat(UNCONSCIOUS)
	EYELID_ASSERT(human.eyelids_status == EYELID_CLOSED, "Unconscious human retained open eyes")
	human.set_stat(CONSCIOUS)
	EYELID_ASSERT(human.eyelids_status == EYELID_OPEN, "Recovering human retained closed eyes")
	human.emote("nap")
	EYELID_ASSERT(human.is_napping && human.nap_snore_timer && human.eyelids_status == EYELID_CLOSED_VOLUNTARILY, "Nap did not start sleep animation")
	human.emote("wake")
	EYELID_ASSERT(!human.is_napping && !human.nap_snore_timer && human.eyelids_status == EYELID_OPEN, "Wake did not cancel nap")
	human.move_eyelids(EYELID_CLOSED, 5)
	human.death()
	EYELID_ASSERT(!human.eyelid_timer && !human.nap_snore_timer, "Death left eyelid animation running")
	sleep(1 SECONDS)
	EYELID_ASSERT(human.eyelids_status == EYELID_CLOSED, "Corpse blink reopened frozen eyes")
	human.revive()
	human.set_stat(CONSCIOUS)
	EYELID_ASSERT(human.eyelids_status == EYELID_OPEN, "Revival did not restore blinking")
	var/mob/living/carbon/human/predator = allocate(/mob/living/carbon/human)
	predator.set_species(SPECIES_YAUTJA)
	predator.dir = SOUTH
	predator.apply_eyelid_state(EYELID_OPEN)
	fcopy(getFlatIcon(predator, no_anim = TRUE), "output/upstream-ports/yautja-eyes-open.png")
	predator.move_eyelids(EYELID_CLOSED, 5)
	EYELID_ASSERT(predator.eyelids_status == EYELID_CLOSED && !predator.overlays_standing[EYES_LAYER], "Yautja eyelids did not close")
	fcopy(getFlatIcon(predator, no_anim = TRUE), "output/upstream-ports/yautja-eyes-closed.png")
	predator.stop_eyelid_timers()
	predator.apply_eyelid_state(EYELID_FLAYED)
	predator.move_eyelids(EYELID_CLOSED)
	EYELID_ASSERT(predator.eyelids_status == EYELID_FLAYED && predator.overlays_standing[EYES_LAYER], "Flayed eyelids closed again")
	var/mob/living/carbon/human/synthetic = allocate(/mob/living/carbon/human/synthetic)
	synthetic.next_blink_at = world.time
	synthetic.handle_eyelid_blinking()
	EYELID_ASSERT(synthetic.eyelids_status == EYELID_OPEN && !synthetic.eyelid_timer, "Synthetic acquired organic blinking")
	log_test("Actual human rendered pixels and Life-driven blink, Yautja eye rendering, emotes, nap, unconsciousness, death/revival and synthetic exclusion PASS")

/datum/unit_test/moving_eyelids/proc/rendered_pixels_differ(icon/first_frame, icon/second_frame)
	for(var/x in 1 to first_frame.Width())
		for(var/y in 1 to first_frame.Height())
			if(first_frame.GetPixel(x, y) != second_frame.GetPixel(x, y))
				return TRUE
	return FALSE

#undef EYELID_ASSERT
#endif
