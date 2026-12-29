/datum/component/dima_bot_controls
	var/panel_open = FALSE
	var/panel_window
	var/datum/dima_bot/pending_demolition
	var/demolition_expires

/datum/component/dima_bot_controls/proc/squad_members()
	var/list/result = list()
	for(var/datum/dima_bot/member as anything in GLOB.dima_bots)
		if(!QDELETED(member) && member.bot && !QDELETED(member.bot) && member.commander == player && member.bot.stat != DEAD)
			result += member
	return result

/datum/component/dima_bot_controls/ui_state(mob/user)
	return GLOB.always_state

/datum/component/dima_bot_controls/ui_status(mob/user, datum/ui_state/state)
	return user == player && player?.client && length(squad_members()) ? UI_INTERACTIVE : UI_CLOSE

/datum/component/dima_bot_controls/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DimaBotOrders", "Состав отряда")
		ui.open()
		panel_window = ui.window.id
		winset(user.client, panel_window, "pos=10,100;alpha=185")

/datum/component/dima_bot_controls/ui_close(mob/user)
	if(user?.client && panel_window)
		winset(user.client, panel_window, "alpha=255")
	panel_window = null
	panel_open = FALSE

/datum/component/dima_bot_controls/ui_data(mob/user)
	var/list/members = squad_members()
	if(!(selected in members))
		selected = null
	var/list/roster = list()
	for(var/datum/dima_bot/member as anything in members)
		roster += list(list("id" = REF(member), "name" = member.bot.real_name, "role" = member.role == "technician" ? "Инженер" : member.role == "medic" ? "Медик" : "Стрелок", "selected" = member == selected, "available" = member.can_take_command(player)))
	return list("roster" = roster, "bot_name" = selected?.bot.real_name || "Состав отряда", "commands" = selected ? selected.order_menu_entries() : list(list("id" = "hold", "label" = "Стоять тут"), list("id" = "follow", "label" = "За мной"), list("id" = "guard", "label" = "Охранять территорию")))

/datum/component/dima_bot_controls/proc/dispatch_order(command)
	var/list/members = squad_members()
	if(selected && !(selected in members))
		selected = null
	if(!selected && !(command in list("hold", "follow", "guard")))
		return FALSE
	var/success = FALSE
	for(var/datum/dima_bot/member as anything in members)
		if(selected && selected != member)
			continue
		if(member.can_take_command(player) && member.issue_order(player, command))
			success = TRUE
	return success

/datum/component/dima_bot_controls/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(ui.user != player)
		return FALSE
	if(action == "close")
		SStgui.close_uis(src)
		panel_open = FALSE
		return TRUE
	if(action == "select")
		for(var/datum/dima_bot/member as anything in squad_members())
			if(REF(member) == params["id"])
				selected = selected == member ? null : member
				return TRUE
	if(action == "clear")
		selected = null
		return TRUE
	if(action == "order")
		return dispatch_order(params["order"])
	return FALSE
