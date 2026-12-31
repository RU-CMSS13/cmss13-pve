/datum/keybinding/emote
	category = CATEGORY_EMOTE
	weight = WEIGHT_EMOTE
	keybind_signal = COMSIG_KB_EMOTE
	var/emote_key

/datum/keybinding/emote/var/datum/emote/faketype

/datum/keybinding/emote/proc/link_to_emote(datum/emote/faketype)
	src.faketype = faketype
	hotkey_keys = list("Unbound")
	classic_keys = list("Unbound")

	emote_key = initial(faketype.key)
	name = initial(faketype.key)
	full_name = capitalize(ru_emote_display_name(faketype))
	description = "Выполнить эмоцию «[full_name]» (*[emote_key])."
	category = initial(faketype.keybind_category)

/datum/keybinding/emote/down(client/user)
	. = ..()
	if(.)
		return
	return user.mob.emote(emote_key, intentional = TRUE)
