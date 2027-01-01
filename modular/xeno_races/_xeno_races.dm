/datum/hive_status/proc/register_pathogen_radials()
	var/list/states = icon_states('modular/xeno_races/icons/mob/xenos/pathogen_pr207_radial.dmi')
	for(var/caste_name in ALL_PATHOGEN_CREATURES)
		var/state = (caste_name in states) ? caste_name : "template"
		evolution_menu_images[caste_name] = image('modular/xeno_races/icons/mob/xenos/pathogen_pr207_radial.dmi', state)
