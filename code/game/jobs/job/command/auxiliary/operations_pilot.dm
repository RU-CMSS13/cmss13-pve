/datum/job/command/pilot/operations_pilot
	title = JOB_OPERATIONS_PILOT
	total_positions = 1
	spawn_positions = 1
	supervisors = "the auxiliary support officer"
	flags_startup_parameters = ROLE_ADD_TO_DEFAULT
	gear_preset = /datum/equipment_preset/uscm_ship/op
	entry_message_body = "<a href='"+WIKI_PLACEHOLDER+"'>Your job is to fly, protect, and maintain the AD-19D blackfoot.</a> While you are an officer, your authority is limited to the vtol, where you have authority over the enlisted personnel."

/obj/effect/landmark/start/pilot/operations_pilot
	name = JOB_OPERATIONS_PILOT
	icon_state = "dp_spawn"
	job = /datum/job/command/pilot/operations_pilot

AddTimelock(/datum/job/command/pilot/operations_pilot, list(
	JOB_SQUAD_ROLES = 15 HOURS,
	JOB_ENGINEER_ROLES = 10 HOURS,
	JOB_MEDIC_ROLES = 10 HOURS,
	JOB_COMMAND_ROLES = 5 HOURS,
))

/datum/skills/operations_pilot
	name = "Operations Pilot"
	skills = list(
		SKILL_PILOT = SKILL_PILOT_EXPERT,
		SKILL_POWERLOADER = SKILL_POWERLOADER_MASTER,
		SKILL_LEADERSHIP = SKILL_LEAD_TRAINED,
		SKILL_OVERWATCH = SKILL_OVERWATCH_TRAINED,
		SKILL_FIREMAN = SKILL_FIREMAN_TRAINED,
		SKILL_MEDICAL = SKILL_MEDICAL_MEDIC,
		SKILL_SURGERY = SKILL_SURGERY_NOVICE,
		SKILL_JTAC = SKILL_JTAC_TRAINED,
		SKILL_INTEL = SKILL_INTEL_TRAINED,
		SKILL_ENGINEER = SKILL_ENGINEER_TRAINED,
	)

/datum/equipment_preset/uscm_ship/op
	parent_type = /datum/equipment_preset/uscm_ship/dp
	name = "USCM Operations Pilot (OP) (Cryo)"
	assignment = JOB_OPERATIONS_PILOT
	rank = JOB_OPERATIONS_PILOT
	role_comm_title = "OP"
	skills = /datum/skills/operations_pilot
