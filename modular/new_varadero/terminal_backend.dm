/// Original data-terminal processing with this fork's live telecommunications registry.
/// Restricted to mapped data objectives; does not activate the retired intel loot spawner.
SUBSYSTEM_DEF(varadero_objectives)
	name = "Varadero Data Terminals"
	wait = 5.5 SECONDS
	init_order = SS_INIT_OBJECTIVES
	var/list/objectives = list()
	var/list/processing_objectives = list()
	var/list/current_active_run = list()
	var/list/statistics = list("data_retrieval_total_instances" = 0, "data_retrieval_total_points_earned" = 0, "data_retrieval_completed" = 0)
	var/datum/cm_objective/communications/comms

/datum/controller/subsystem/varadero_objectives/Initialize(start_timeofday)
	comms = new
	RegisterSignal(SSdcs, COMSIG_GLOB_MODE_PRESETUP, PROC_REF(pre_round_start))
	return SS_INIT_SUCCESS

/datum/controller/subsystem/varadero_objectives/fire(resumed)
	comms.state = length(SSradio.tcomm_machines_ground) ? OBJECTIVE_COMPLETE : OBJECTIVE_INACTIVE
	if(!resumed)
		current_active_run = processing_objectives.Copy()
	while(length(current_active_run))
		var/datum/cm_objective/objective = current_active_run[length(current_active_run)]
		current_active_run.len--
		if(QDELETED(objective))
			continue
		objective.process()
		objective.check_completion()
		if(objective.state == OBJECTIVE_COMPLETE)
			stop_processing_objective(objective)
		if(MC_TICK_CHECK)
			return

/datum/controller/subsystem/varadero_objectives/proc/pre_round_start()
	SIGNAL_HANDLER
	for(var/datum/cm_objective/objective as anything in objectives.Copy())
		objective.Initialize()
		objective.pre_round_start()

/datum/controller/subsystem/varadero_objectives/proc/add_objective(datum/cm_objective/objective)
	LAZYADD(objectives, objective)

/datum/controller/subsystem/varadero_objectives/proc/remove_objective(datum/cm_objective/objective)
	objectives -= objective

/datum/controller/subsystem/varadero_objectives/proc/start_processing_objective(datum/cm_objective/objective)
	processing_objectives |= objective

/datum/controller/subsystem/varadero_objectives/proc/stop_processing_objective(datum/cm_objective/objective)
	processing_objectives -= objective

/datum/cm_objective/communications
	name = "Restore Colony Communications"
	objective_flags = OBJECTIVE_DO_NOT_TREE
	value = OBJECTIVE_EXTREME_VALUE
	controller = TREE_MARINE
