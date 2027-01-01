#ifdef UNIT_TESTS
/datum/unit_test/new_varadero_map
#ifdef VARADERO_MAP_TESTS
	focus = TRUE
#endif

/datum/unit_test/new_varadero_map/Run()
	var/list/files = list(
		"maps/map_files/New_Varadero_Remap/New_Varadero.dmm",
		"maps/map_files/New_Varadero_Remap/standalone/clfraid.dmm",
		"maps/map_files/New_Varadero_Remap/standalone/landingzone_varadero_upp_lz1.dmm",
		"maps/map_files/New_Varadero_Remap/standalone/landingzone_varadero_uscm_lz1.dmm",
		"maps/map_files/New_Varadero_Remap/standalone/landingzone_varadero_uscm_lz2.dmm",
		"maps/map_files/New_Varadero_Remap/sprinkles/33.EngineeringHoldout.dmm",
		"maps/map_files/New_Varadero_Remap/sprinkles/33.LibraryIntoRestaraunt.dmm",
		"maps/map_files/New_Varadero_Remap/sprinkles/40.barback.dmm",
		"maps/map_files/New_Varadero_Remap/sprinkles/50.HospitalAlternate.dmm",
	)
	var/list/checked_types = list()
	for(var/path in files)
		var/text = file2text(path)
		if(!length(text))
			Fail("Missing map file: [path]", __FILE__, __LINE__)
			continue
		var/regex/types = regex(@"^(/(?:obj|turf|area|mob)/[a-zA-Z0-9_/]+)", "gm")
		while(types.Find(text))
			var/type_text = types.group[1]
			if(checked_types[type_text])
				continue
			checked_types[type_text] = TRUE
			if(!ispath(text2path(type_text), /atom))
				Fail("Missing original map type [type_text] in [path]", __FILE__, __LINE__)
		CHECK_TICK
	log_world("VARADERO MAP PREFLIGHT: [length(checked_types)] unique types in [length(files)] original files")
	if(!succeeded)
		return
	var/datum/map_config/config = allocate(/datum/map_config)
	if(!config.LoadConfig("maps/new_varadero_remap.json", TRUE, GROUND_MAP))
		Fail("Remap config failed to load", __FILE__, __LINE__)
		return
	if(config.map_name != "New Varadero Remap" || config.player_map_name() != "New Varadero")
		Fail("Internal map identity and player title must remain separate", __FILE__, __LINE__)
	var/first_z = length(SSmapping.z_list) + 1
	var/list/errors = list()
	var/list/parsed = SSmapping.LoadGroup(errors, config.map_name, config.map_path, config.map_file, config.traits, ZTRAITS_GROUND)
	if(length(errors) || length(SSmapping.z_list) != first_z + 2)
		Fail("Expected complete three-level map load; errors=[json_encode(errors)]", __FILE__, __LINE__)
		return
	var/datum/map_template/initializer = allocate(/datum/map_template)
	for(var/datum/parsed_map/map as anything in parsed)
		var/list/bounds = map.bounds.Copy()
		bounds[MAP_MINZ] = first_z
		bounds[MAP_MAXZ] = first_z + 2
		initializer.initTemplateBounds(bounds)
	sleep(1 SECONDS) // Allow queued smoothing and light updates to settle.
	var/list/checked_art = list()
	var/turf_count = 0
	var/object_count = 0
	var/hunter_wall_count = 0
	for(var/z in first_z to first_z + 2)
		for(var/turf/turf as anything in Z_TURFS(z))
			turf_count++
			if(turf.type == /turf/closed/wall/huntership/destructible)
				var/turf/closed/wall/hunter_wall = turf
				hunter_wall_count++
				if(hunter_wall.icon != 'modular/new_varadero/icons/turf/walls/hunter.dmi' || hunter_wall.walltype != "hunter")
					Fail("New Varadero hunter wall has wrong smoothing art at [turf.x],[turf.y],[turf.z]", __FILE__, __LINE__)
			var/list/atoms = list(turf) + turf.contents
			for(var/atom/atom as anything in atoms)
				object_count++
				if(!atom.icon || !atom.icon_state || atom.invisibility >= INVISIBILITY_ABSTRACT)
					continue
				var/art_key = "[atom.icon]|[atom.icon_state]"
				if(checked_art[art_key])
					continue
				checked_art[art_key] = TRUE
				if(!(atom.icon_state in icon_states(atom.icon)))
					Fail("Missing map artwork [atom.type]: [art_key] at [atom.x],[atom.y],[atom.z]", __FILE__, __LINE__)
			CHECK_TICK
	log_world("VARADERO MAP LOAD: [turf_count] turfs, [object_count] atoms, [length(checked_art)] distinct visible art states across three levels")
	if(!hunter_wall_count)
		Fail("New Varadero Remap has no huntership destructible walls", __FILE__, __LINE__)
#endif
