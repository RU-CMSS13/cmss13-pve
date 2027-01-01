/proc/ru_emote_name(emote_name)
	var/list/data = emote_translation_data()
	var/list/names = data["emote_names"]
	return names?[lowertext(UNLINT(emote_name))] || emote_name

/proc/ru_emote_message(emote_message)
	var/list/data = emote_translation_data()
	var/list/messages = data["emote_messages"]
	return messages?[emote_message] || emote_message

/datum/emote
	var/name

/// Display metadata only: keys and saved keybindings remain unchanged.
/proc/ru_emote_display_name(datum/emote/emote)
	var/source_name = initial(emote.name) || initial(emote.key)
	var/translated_name = ru_emote_name(source_name)
	if(translated_name == source_name && initial(emote.say_message))
		return ru_emote_message(initial(emote.say_message))
	return translated_name

/datum/emote/proc/update_to_ru()
	name = ru_emote_display_name(src)
	message = ru_emote_message(message)
	message_param = ru_emote_message(message_param)
	say_message = ru_emote_message(say_message)
	alt_message = ru_emote_message(alt_message)
	if((emote_type & EMOTE_AUDIBLE) && !alt_message)
		alt_message = message || "что-то произносит"
