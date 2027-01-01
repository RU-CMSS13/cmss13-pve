#if defined(UNIT_TESTS) && defined(BLAST_CONCUSSION_TESTS)
/datum/unit_test/blast_concussion
	focus = TRUE

/datum/unit_test/blast_concussion/Run()
	var/turf/destination = run_loc_floor_bottom_left
	var/mob/living/carbon/human/person = allocate(/mob/living/carbon/human, destination)
	apply_nearby_blast_concussion(destination, 60, 20)
	var/datum/status_effect/blast_concussion/concussion = person.blast_concussion
	if(concussion?.grade != BLAST_CONCUSSION_NEARBY || concussion.get_duration_left() != 30 SECONDS || isdeaf(person))
		return Fail("Nearby blast must leave a 30-second effect without making the listener deaf", __FILE__, __LINE__)

	person.ex_act(10, null, create_cause_data("Concussion test"))
	if(concussion.grade != BLAST_CONCUSSION_DIRECT || concussion.get_duration_left() != 4 MINUTES || !isdeaf(person))
		return Fail("Direct blast damage must upgrade the same status to four minutes of deafness", __FILE__, __LINE__)
	person.apply_blast_concussion(FALSE)
	if(concussion.grade != BLAST_CONCUSSION_DIRECT || concussion.get_duration_left() != 4 MINUTES)
		return Fail("A weaker nearby blast must not replace the direct-hit effect", __FILE__, __LINE__)
	person.SetEarDeafness(2)
	qdel(concussion)
	if(person.blast_concussion || person.has_blast_deafness() || person.ear_deaf != 2)
		return Fail("Ending concussion must preserve independent ear injury", __FILE__, __LINE__)

	var/sound/original = sound('sound/effects/explosionfar.ogg')
	original.volume = 70
	var/sound/muffled = filter_blast_sound(original, BLAST_CONCUSSION_NEARBY)
	var/sound/muted = filter_blast_sound(original, BLAST_CONCUSSION_DIRECT)
	if(muffled.volume <= 0 || muffled.volume >= original.volume || muffled.echo[ECHO_DIRECTHF] != MUFFLE_MEDIUM || (muffled.status & SOUND_MUTE))
		return Fail("Mild exposure should reduce volume and high frequencies without muting sound", __FILE__, __LINE__)
	if(!(muted.status & SOUND_MUTE) || (original.status & SOUND_MUTE) || original.volume != 70)
		return Fail("Severe exposure must mute only the affected mix", __FILE__, __LINE__)

	var/sound/mild_ringing = make_blast_ringing(BLAST_CONCUSSION_NEARBY, 1)
	var/sound/severe_ringing = make_blast_ringing(BLAST_CONCUSSION_DIRECT, 1)
	if(mild_ringing.volume != 4 || severe_ringing.volume != 48 || severe_ringing.file == mild_ringing.file)
		return Fail("Severe concussion should select a distinct medium-level tone while mild ringing stays very quiet", __FILE__, __LINE__)
	if(severe_ringing.channel != SOUND_CHANNEL_BLAST_TINNITUS || !severe_ringing.repeat || severe_ringing.wait || (severe_ringing.status & SOUND_MUTE))
		return Fail("Severe ringing must loop unmuted on its own channel", __FILE__, __LINE__)
#endif

#undef BLAST_CONCUSSION_NEARBY
#undef BLAST_CONCUSSION_DIRECT
#undef BLAST_CONCUSSION_MILD_TIME
#undef BLAST_CONCUSSION_SEVERE_TIME
