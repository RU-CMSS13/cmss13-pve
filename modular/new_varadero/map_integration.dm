/datum/map_config
	var/player_display_name
	var/list/colony_joe_types
	var/list/co_briefing
	var/list/CO_insert_survivor_types

/datum/map_config/proc/player_map_name()
	return player_display_name || map_name

/datum/map_config/proc/varadero_read_metadata(list/json)
	player_display_name = json["player_display_name"]
	co_briefing = json["co_briefing"]
	colony_joe_types = list()
	for(var/entry in json["colony_joe_types"])
		var/job_type = text2path(entry)
		if(ispath(job_type, /datum/job))
			colony_joe_types += job_type
	CO_insert_survivor_types = list()
	for(var/entry in json["CO_insert_survivor_types"])
		var/preset_type = text2path(entry)
		if(ispath(preset_type, /datum/equipment_preset))
			CO_insert_survivor_types += preset_type

/datum/controller/subsystem/vote/proc/varadero_choice_labels()
	var/list/labels = list()
	if(mode != "groundmap")
		return labels
	for(var/choice in choices)
		var/datum/map_config/map = config.maplist[GROUND_MAP][choice]
		labels[choice] = map?.player_map_name() || choice
	return labels

/datum/controller/subsystem/vote/proc/varadero_display_vote_result(text)
	if(mode != "groundmap")
		return text
	for(var/map_key in config.maplist[GROUND_MAP])
		var/datum/map_config/map = config.maplist[GROUND_MAP][map_key]
		if(map.player_display_name)
			text = replacetext(text, map.map_name, map.player_display_name)
	return text
