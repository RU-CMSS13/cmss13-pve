#define BLAST_CONCUSSION_NEARBY 1
#define BLAST_CONCUSSION_DIRECT 2
#define BLAST_CONCUSSION_MILD_TIME (30 SECONDS)
#define BLAST_CONCUSSION_SEVERE_TIME (4 MINUTES)
#define BLAST_CONCUSSION_RECOVERY_TIME (30 SECONDS)

/proc/apply_nearby_blast_concussion(turf/epicenter, power, falloff)
	if(!epicenter || power <= 0)
		return
	var/radius = clamp(ceil(power / max(falloff, 1)) + 2, 3, 12)
	for(var/mob/living/carbon/human/person in range(radius, epicenter))
		person.apply_blast_concussion(FALSE)

/mob/living/carbon/human
	var/datum/status_effect/blast_concussion/blast_concussion

/mob/proc/has_blast_deafness()
	return FALSE

/mob/living/carbon/human/has_blast_deafness()
	return blast_concussion?.grade == BLAST_CONCUSSION_DIRECT

/mob/living/carbon/human/proc/apply_blast_concussion(direct)
	if(stat == DEAD || (species?.flags & IS_SYNTHETIC))
		return
	var/grade = direct ? BLAST_CONCUSSION_DIRECT : BLAST_CONCUSSION_NEARBY
	if(blast_concussion)
		blast_concussion.update_grade(grade)
		return
	apply_status_effect(/datum/status_effect/blast_concussion, grade)

/datum/status_effect/blast_concussion
	id = "blast_concussion"
	alert_type = null
	tick_interval = 1 SECONDS
	remove_on_fullheal = TRUE
	var/grade

/datum/status_effect/blast_concussion/on_creation(mob/living/carbon/human/person, new_grade)
	grade = new_grade
	duration = grade == BLAST_CONCUSSION_DIRECT ? BLAST_CONCUSSION_SEVERE_TIME : BLAST_CONCUSSION_MILD_TIME
	return ..()

/datum/status_effect/blast_concussion/on_apply()
	var/mob/living/carbon/human/person = owner
	person.blast_concussion = src
	RegisterSignal(owner, COMSIG_MOB_DEATH, PROC_REF(on_owner_death))
	refresh_presentation()
	return TRUE

/datum/status_effect/blast_concussion/on_remove()
	UnregisterSignal(owner, COMSIG_MOB_DEATH)
	var/mob/living/carbon/human/person = owner
	if(person.blast_concussion == src)
		person.blast_concussion = null
		refresh_presentation()

/datum/status_effect/blast_concussion/proc/on_owner_death()
	SIGNAL_HANDLER
	qdel(src)

/datum/status_effect/blast_concussion/proc/update_grade(new_grade)
	if(new_grade < grade)
		return
	var/restart_presentation = new_grade > grade || recovery_intensity() < 1
	grade = new_grade
	update_duration(grade == BLAST_CONCUSSION_DIRECT ? BLAST_CONCUSSION_SEVERE_TIME : BLAST_CONCUSSION_MILD_TIME)
	if(restart_presentation)
		refresh_presentation()

/datum/status_effect/blast_concussion/proc/recovery_intensity()
	if(grade != BLAST_CONCUSSION_DIRECT)
		return 1
	var/remaining = get_duration_left()
	if(remaining < 0)
		return 1 // Initial application happens before the status timer is set.
	var/intensity = clamp(remaining / BLAST_CONCUSSION_RECOVERY_TIME, 0, 1)
	return intensity * intensity * (3 - 2 * intensity)

/datum/status_effect/blast_concussion/tick(seconds_between_ticks)
	if(owner.client && grade == BLAST_CONCUSSION_DIRECT)
		var/intensity = recovery_intensity()
		if(intensity < 1)
			owner.client.update_blast_recovery(intensity)

/datum/status_effect/blast_concussion/proc/refresh_presentation()
	if(owner.client)
		owner.client.sync_blast_concussion()

/client/proc/sync_blast_concussion()
	var/mob/living/carbon/human/person = mob
	var/grade = istype(person) ? person.blast_concussion?.grade : null
	var/ringing_already_started = blast_concussion_audio == BLAST_CONCUSSION_DIRECT && grade == BLAST_CONCUSSION_DIRECT
	set_blast_concussion_audio(grade || 0)
	update_blast_recovery(grade == BLAST_CONCUSSION_DIRECT ? person.blast_concussion.recovery_intensity() : 0, update_ringing = ringing_already_started)

/client/proc/update_blast_recovery(intensity, update_ringing = TRUE)
	var/atom/movable/plane_master_controller/game_plane = mob?.hud_used?.plane_master_controllers?[PLANE_MASTERS_GAME]
	if(blast_concussion_audio == BLAST_CONCUSSION_DIRECT)
		if(intensity > 0)
			if(intensity < 1 && game_plane?.get_filter("blast_concussion"))
				game_plane.transition_filter("blast_concussion", list("size" = 2 * intensity), 1 SECONDS)
			else
				game_plane?.add_filter("blast_concussion", 2, gauss_blur_filter(2 * intensity))
		else
			game_plane?.remove_filter("blast_concussion")
		if(update_ringing)
			update_blast_ringing()
	else
		game_plane?.remove_filter("blast_concussion")
