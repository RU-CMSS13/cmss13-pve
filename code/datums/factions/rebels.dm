/datum/faction/rebels
	name = "Generic Rebel Faction" //Shouldn't ever see this
	faction_tag = FACTION_MARINE

/datum/faction/rebels/ua
	name = "Patriotic Front of America"
	faction_tag = FACTION_UA_REBEL

/datum/faction/rebels/twe
	name = "Japanese Socialist Coalition"
	faction_tag = FACTION_TWE_REBEL

/datum/faction/rebels/canc
	name = "Chinese Asian Nation Cooperative Loyalists"
	faction_tag = FACTION_CANC

// CANC platoon

/datum/faction/rebels/canc/modify_hud_holder(image/holder, mob/living/carbon/human/H)
	var/icon/override_icon_file
	var/hud_icon_state
	var/obj/item/card/id/ID = H.get_idcard()
	var/_role
	if(H.mind)
		_role = H.job
	else if(ID)
		_role = ID.rank
	switch(_role)
		if(JOB_SQUAD_SMARTGUN_CANC)
			hud_icon_state = "gun"
		if(JOB_SQUAD_RTO_CANC)
			hud_icon_state = "rto"
		if(JOB_SQUAD_MEDIC_CANC)
			hud_icon_state = "med"
		if(JOB_SQUAD_TEAM_LEADER_CANC)
			hud_icon_state = "tl"
		if(JOB_SQUAD_LEADER_CANC)
			hud_icon_state = "leader_a"
	if(hud_icon_state)
		holder.overlays += image('icons/mob/hud/marine_hud.dmi', H, "upp_[hud_icon_state]")

	var/datum/squad/squad = H.assigned_squad
	if(istype(squad, /datum/squad/marine/canc))
		var/squad_clr = H.assigned_squad.equipment_color || "#427435"
		switch(GET_DEFAULT_ROLE(_role))
			if(JOB_SQUAD_MEDIC_CANC) hud_icon_state = "med"
			if(JOB_SQUAD_SMARTGUN_CANC) hud_icon_state = "gun"
			if(JOB_SQUAD_RTO_CANC) hud_icon_state = "rto"
			if(JOB_SQUAD_TEAM_LEADER_CANC) hud_icon_state = "tl"
			if(JOB_SQUAD_LEADER_CANC) hud_icon_state = "leader_a"
		if(squad.fireteam_leaders["SQ1"] == H || squad.fireteam_leaders["SQ2"] == H)
			H.langchat_styles = "langchat_smaller_bolded"
		else
			H.langchat_styles = initial(H.langchat_styles)
		H.langchat_color = H.assigned_squad.chat_color

		if(!hud_icon_state) hud_icon_state = H.rank_fallback
		if(hud_icon_state)
			var/image/IMG = image('icons/mob/hud/marine_hud.dmi', H, "hudsquad")

			holder.overlays += IMG
			holder.overlays += image('icons/mob/hud/marine_hud.dmi', H, "hudsquad_[hud_icon_state]")
		if(H.assigned_squad && H.assigned_fireteam)
			var/image/IMG2 = image('icons/mob/hud/marine_hud.dmi', H, "hudsquad_[H.assigned_fireteam]")
			IMG2.color = squad_clr
			holder.overlays += IMG2
			if(H.assigned_squad.fireteam_leaders[H.assigned_fireteam] == H)
				var/image/IMG3 = image('icons/mob/hud/marine_hud.dmi', H, "hudsquad_ftl")
				IMG3.color = squad_clr
				holder.overlays += IMG3
