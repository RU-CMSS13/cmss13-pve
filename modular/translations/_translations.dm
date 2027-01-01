/proc/emote_translation_data()
	var/static/list/data
	if(!data)
		data = rustg_read_toml_file("modular/translations/code/translation_data/ru_emotes.toml") || list()
	return data
