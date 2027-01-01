#define GAS_MASK_DRY_DELAY (1.5 SECONDS)
#define GAS_MASK_DRY_SECONDS 7

/datum/weather_event
	var/visor_rain_rate = 0

/datum/weather_event/light_rain
	visor_rain_rate = 0.19

/datum/weather_event/heavy_rain
	visor_rain_rate = 0.30

/datum/weather_event/monsoon
	visor_rain_rate = 0.40

/datum/weather_event/hybrisa_very_light_rain
	visor_rain_rate = 0.12

/datum/weather_event/hybrisa_light_rain
	visor_rain_rate = 0.19

/datum/weather_event/clash_rain
	visor_rain_rate = 0.19

/datum/weather_event/soro/very_light_rain
	visor_rain_rate = 0.12

/datum/weather_event/soro/light_rain
	visor_rain_rate = 0.19

/datum/weather_event/soro/monsoon
	visor_rain_rate = 0.40

/obj/item/clothing/mask/gas/proc/has_condensation_glass()
	var/static/list/non_glass_masks = list(
		/obj/item/clothing/mask/gas/bear,
		/obj/item/clothing/mask/gas/clown_hat,
		/obj/item/clothing/mask/gas/fake_mustache,
		/obj/item/clothing/mask/gas/kutjevo,
		/obj/item/clothing/mask/gas/mime,
		/obj/item/clothing/mask/gas/monkeymask,
		/obj/item/clothing/mask/gas/plaguedoctor,
		/obj/item/clothing/mask/gas/voice/space_ninja,
	)
	return ((flags_inventory & COVEREYES) || (istype(src, /obj/item/clothing/mask/gas/pmc) && !istype(src, /obj/item/clothing/mask/gas/pmc/balaclava))) && !is_type_in_list(src, non_glass_masks)

/mob/living/carbon/human
	var/obj/item/clothing/mask/gas/condensation_mask
	var/visor_wetness = 0
	var/visor_last_sample = 0
	var/visor_dry_after = 0

/mob/living/carbon/human/proc/refresh_gas_mask_condensation()
	if(!client)
		return

	var/first_person = stat != DEAD && (!client.eye || client.eye == src)
	var/obj/item/clothing/mask/gas/mask = wear_mask
	if(stat == DEAD || !istype(mask) || !mask.has_condensation_glass())
		condensation_mask = null
		visor_wetness = 0
		clear_gas_mask_visor()
	else
		render_gas_mask_visor(mask, gas_mask_rain_rate(), world.time, first_person)

	refresh_visor_blood(first_person)

/mob/living/carbon/human/proc/refresh_visor_blood(first_person)
	if(!first_person)
		clear_fullscreen("visor_blood", FALSE)
		return

	var/face_blood = wear_mask?.blood_color || glasses?.blood_color || head?.blood_color
	var/stain_color = face_blood || wear_suit?.blood_color || w_uniform?.blood_color
	if(!stain_color)
		clear_fullscreen("visor_blood", FALSE)
		return

	var/atom/movable/screen/fullscreen/visor_blood/stains = overlay_fullscreen("visor_blood", /atom/movable/screen/fullscreen/visor_blood)
	stains.color = stain_color
	stains.alpha = face_blood ? 168 : 102

/mob/living/carbon/human/proc/clear_gas_mask_visor()
	clear_fullscreen("gas_visor", FALSE)

/mob/living/carbon/human/proc/render_gas_mask_visor(obj/item/clothing/mask/gas/mask, rain_rate, now, first_person)
	if(mask != condensation_mask)
		condensation_mask = mask
		visor_wetness = min(rain_rate, 0.24)
		visor_dry_after = now + GAS_MASK_DRY_DELAY
	else
		var/elapsed = clamp(now - visor_last_sample, 0, 2 SECONDS)
		update_visor_wetness(rain_rate, now, elapsed)
	visor_last_sample = now

	if(!first_person)
		clear_gas_mask_visor()
		return

	var/atom/movable/screen/fullscreen/gas_visor/visor = overlay_fullscreen("gas_visor", /atom/movable/screen/fullscreen/gas_visor)
	visor.set_breath_visible(!(species?.flags & (NO_BREATHE|IS_SYNTHETIC)))
	visor.set_water_alpha(round(sqrt(visor_wetness) * 255))

/mob/living/carbon/human/proc/update_visor_wetness(rain_rate, now, elapsed)
	if(rain_rate > 0)
		visor_wetness = min(1, visor_wetness + rain_rate * elapsed / (1 SECONDS))
		visor_dry_after = now + GAS_MASK_DRY_DELAY
	else if(now > visor_dry_after)
		var/drying_time = min(elapsed, now - visor_dry_after)
		visor_wetness = max(0, visor_wetness - drying_time / (GAS_MASK_DRY_SECONDS SECONDS))

/mob/living/carbon/human/proc/gas_mask_rain_rate()
	var/rain_rate = SSweather.weather_event_instance?.visor_rain_rate
	if(!rain_rate || !SSweather.is_weather_event || !isturf(loc))
		return 0
	var/area/current_area = get_area(src)
	if(!current_area?.weather_enabled || current_area.ceiling > CEILING_NONE || !(current_area in SSweather.weather_areas))
		return 0
	var/turf/current = loc
	var/turf/above = SSmapping.get_turf_above(current)
	if(above && !istype(above, /turf/open/space) && !istransparentturf(above))
		return 0
	return rain_rate

/atom/movable/screen/fullscreen/gas_visor
	icon = 'modular/gas_mask_visor/icons/visor_glass.dmi'
	icon_state = "glass"
	layer = FULLSCREEN_WEATHER_LAYER + 0.004
	appearance_flags = KEEP_TOGETHER
	var/mutable_appearance/breath
	var/mutable_appearance/water
	var/water_alpha = 0

/atom/movable/screen/fullscreen/gas_visor/proc/set_breath_visible(visible)
	if(visible && !breath)
		breath = mutable_appearance('modular/gas_mask_visor/icons/visor_breath.dmi', "breath")
		overlays += breath
	else if(!visible && breath)
		overlays -= breath
		breath = null

/atom/movable/screen/fullscreen/gas_visor/proc/set_water_alpha(new_alpha)
	if(new_alpha == water_alpha)
		return
	if(water)
		overlays -= water
	water_alpha = new_alpha
	if(!new_alpha)
		return
	if(!water)
		water = mutable_appearance('modular/gas_mask_visor/icons/condensation.dmi', "drops")
	water.alpha = new_alpha
	overlays += water

/atom/movable/screen/fullscreen/visor_blood
	icon = 'modular/gas_mask_visor/icons/visor_blood.dmi'
	icon_state = "traces"
	layer = FULLSCREEN_WEATHER_LAYER + 0.005

SUBSYSTEM_DEF(gasmask_visor)
	name = "Gas mask condensation"
	flags = SS_NO_INIT
	wait = 0.5 SECONDS
	priority = SS_PRIORITY_SOUNDSCAPE
	var/list/currentrun = list()

/datum/controller/subsystem/gasmask_visor/fire(resumed = FALSE)
	if(!resumed)
		currentrun = GLOB.clients.Copy()
	while(length(currentrun))
		var/client/viewer = currentrun[length(currentrun)]
		currentrun.len--
		var/mob/living/carbon/human/person = viewer?.mob
		if(ishuman(person))
			person.refresh_gas_mask_condensation()
		if(MC_TICK_CHECK)
			return

#undef GAS_MASK_DRY_DELAY
#undef GAS_MASK_DRY_SECONDS
