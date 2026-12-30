/datum/equipment_preset/uscm/canc_player
	name = "CANC Commando Squad"
	languages = list(LANGUAGE_CHINESE)
	ethnicity = CHINESE_ETHNICITY
	flags = EQUIPMENT_PRESET_START_OF_ROUND|EQUIPMENT_PRESET_MARINE
	faction = FACTION_CANC
	faction_group = list(FACTION_CANC)
	skills = /datum/skills/pfc
	paygrades = list(PAY_SHORT_CA1 = JOB_PLAYTIME_TIER_0)
	idtype = /obj/item/card/id/dogtag
	origin_override = ORIGIN_CANC
	uses_special_name = TRUE

/datum/equipment_preset/uscm/canc_player/load_name(mob/living/carbon/human/new_human, randomise, client/mob_client)
    var/first_name
    var/last_name
    var/random_name
    if(new_human.gender == MALE)
        first_name = pick(GLOB.first_names_male_chinese)
    else
        first_name = pick(GLOB.first_names_female_chinese)
    last_name = pick(GLOB.last_names_chinese)
    random_name = "[last_name] [first_name]"
    new_human.change_real_name(new_human, random_name)

/datum/equipment_preset/uscm/canc_player/pfc
	name = "CANC Commando Operative"
	assignment = JOB_SQUAD_MARINE_CANC
	paygrades = list(PAY_SHORT_CA2 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/pfc/recon
	role_comm_title = "Commando"
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING)

/datum/equipment_preset/uscm/canc_player/sg
	name = "CANC Commando Heavy Weapon Operator"
	assignment = JOB_SQUAD_SMARTGUN_CANC
	paygrades = list(PAY_SHORT_CA3 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/smartgunner/recon
	role_comm_title = "HWO"
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING, ACCESS_CANC_GUNNER)

/datum/equipment_preset/uscm/canc_player/rto
	name = "CANC Commando Radio Transmissions Operator"
	assignment = JOB_SQUAD_RTO_CANC
	paygrades = list(PAY_SHORT_CA4 = JOB_PLAYTIME_TIER_0)
	languages = list(LANGUAGE_CHINESE, LANGUAGE_ENGLISH)
	role_comm_title = "CRTO"
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING, ACCESS_CANC_RTO)

/datum/equipment_preset/uscm/canc_player/medic
	name = "CANC Commando Operative Combat Medic"
	assignment = JOB_SQUAD_MEDIC_CANC
	paygrades = list(PAY_SHORT_CA4 = JOB_PLAYTIME_TIER_0)
	skills = /datum/skills/combat_medic/recon
	role_comm_title = "OCM"
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING, ACCESS_CANC_MEDICAL)

/datum/equipment_preset/uscm/canc_player/tl
	name = "CANC Commando Assistant Operative Commander"
	assignment = JOB_SQUAD_TEAM_LEADER_CANC
	paygrades = list(PAY_SHORT_CA6 = JOB_PLAYTIME_TIER_0)
	role_comm_title = "AOC"
	skills = /datum/skills/tl/recon
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING, ACCESS_CANC_TL, ACCESS_CANC_ARMORY, ACCESS_CANC_SENIOR_LEAD)

/datum/equipment_preset/uscm/canc_player/leader
	name = "CANC Commando Operative Commander"
	assignment = JOB_SQUAD_LEADER_CANC
	paygrades = list(PAY_SHORT_CA7 = JOB_PLAYTIME_TIER_0)
	languages = list(LANGUAGE_CHINESE, LANGUAGE_RUSSIAN, LANGUAGE_ENGLISH)
	role_comm_title = "CMDR"
	skills = /datum/skills/SL
	access = list(ACCESS_CANC_GENERAL, ACCESS_CANC_ENGINEERING, ACCESS_CANC_LEADER, ACCESS_CANC_ARMORY, ACCESS_CANC_SENIOR_LEAD, ACCESS_CANC_FLIGHT, ACCESS_CANC_MEDICAL)
