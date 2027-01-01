#ifndef ACCESS_MARINE_GENERAL
#define ACCESS_MARINE_GENERAL ACCESS_MARINE_PREP
#endif
#ifndef GUN_TRICKSTER
#define GUN_TRICKSTER (1<<19)
#endif
#ifndef JOB_COLONY_JOE
#define JOB_COLONY_JOE "Colony Working Joe"
#endif
#ifndef OBJ_IS_STYLISH
#define OBJ_IS_STYLISH (1<<4)
#endif
#ifndef BUILDSTATE_FUNCTIONAL
#define BUILDSTATE_FUNCTIONAL 0
#endif
#ifndef BUILDSTATE_DAMAGE_WRENCH
#define BUILDSTATE_DAMAGE_WRENCH 1
#endif
#ifndef BUILDSTATE_DAMAGE_WIRE
#define BUILDSTATE_DAMAGE_WIRE 2
#endif
#ifndef BUILDSTATE_DAMAGE_WELD
#define BUILDSTATE_DAMAGE_WELD 3
#endif
#ifndef REACTOR_FAIL_CHECK_TICKS
#define REACTOR_FAIL_CHECK_TICKS 100
#endif
#ifndef CHARGER_DESTROY
#define CHARGER_DESTROY charger_ability.momentum * 40
#endif
#ifndef CCA_MOMENTUM_LOSS_QUARTER
#define CCA_MOMENTUM_LOSS_QUARTER 2
#endif

#ifndef boxed_message
#define boxed_message(str) ("<div class='boxed_message'>" + str + "</div>")
#endif

#ifndef FACTION_ARES
#define FACTION_ARES "Ares"
#endif
#ifndef FACTION_LIST_ARES_ALONE
#define FACTION_LIST_ARES_ALONE list(FACTION_ARES)
#endif
#ifndef GUN_CAN_WARNING_SHOT
#define GUN_CAN_WARNING_SHOT (1<<20)
#endif
#ifndef ADJACENT_CLICK_DELAY
#define ADJACENT_CLICK_DELAY (1<<16)
#endif
#ifndef LANGUAGE_ARTEMIS
#define LANGUAGE_ARTEMIS "ARTEMIS Link"
#endif
#ifndef OBJECTIVE_DELETED
#define OBJECTIVE_DELETED (1<<3)
#endif
#ifndef SS_INIT_CMTV
#define SS_INIT_CMTV 84
#endif
#ifndef COMSIG_CLIENT_EYE_CHANGED
#define COMSIG_CLIENT_EYE_CHANGED "client_eye_changed"
#endif
#ifndef COMSIG_CLIENT_PIXEL_X_CHANGED
#define COMSIG_CLIENT_PIXEL_X_CHANGED "client_pixel_x_changed"
#endif
#ifndef COMSIG_CLIENT_PIXEL_Y_CHANGED
#define COMSIG_CLIENT_PIXEL_Y_CHANGED "client_pixel_y_changed"
#endif
#ifndef COMSIG_CLIENT_VIEW_CHANGED
#define COMSIG_CLIENT_VIEW_CHANGED "client_changed_view"
#endif
#define GUN_BATTLEFIELD_EXECUTION (1<<21)
#define CONFIG_ENTRY_SENSITIVE CONFIG_ENTRY_HIDDEN

#define MUTINY_MUTINEER (1<<20)

#ifndef WEAR_AS_GARB
#define WEAR_AS_GARB "as_garb"
#endif

// Native bit21 is NO_ZFALL; native select_gamemode_skin already applies palette prefixes.
#define MAP_COLOR_INDEX (1<<22)

#define WEAPON_DELAY_VERY_FAST 2
#ifndef COMSIG_GUN_ALT_IFF_TOGGLED
#define COMSIG_GUN_ALT_IFF_TOGGLED COMSIG_GUN_IFF_TOGGLED
#endif
