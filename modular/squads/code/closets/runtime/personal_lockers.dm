/datum/equipment_preset/proc/find_personal_locker_for_player(mob/living/carbon/human/new_human)
	for(var/obj/structure/closet/secure_closet/marine_personal/closet in GLOB.personal_closets)
		if(closet.owner)
			continue
		if(closet.linked_spawn_turf)
			if(new_human.loc != closet.linked_spawn_turf)
				continue
		else if(new_human.job != closet.job)
			continue

		return closet
