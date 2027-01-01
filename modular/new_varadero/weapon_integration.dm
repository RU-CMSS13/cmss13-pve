// Source choke effects use per-shot state because native ammunition datums are shared.
/obj/item/attachable/shotgun_choke
	var/varadero_bonus_scatter = 0
	var/varadero_range_add = 0

/obj/item/attachable/shotgun_choke/proc/varadero_before_fire(datum/source, obj/projectile/projectile, atom/target, mob/shooter)
	SIGNAL_HANDLER
	projectile.varadero_range_add += varadero_range_add
	projectile.varadero_bonus_scatter += varadero_bonus_scatter

/obj/projectile
	var/varadero_range_add = 0
	var/varadero_bonus_scatter = 0

/obj/projectile/proc/varadero_copy_pellet_modifiers(obj/projectile/pellet)
	pellet.varadero_range_add = varadero_range_add
	pellet.scatter = max(0, pellet.scatter + varadero_bonus_scatter)

// Original source attachment kits retain their own actual weapons. Native bracers
// without kits continue using the existing wristblade implementation unchanged.
/obj/item/clothing/gloves/yautja/hunter
	var/list/varadero_attachment_kits

/obj/item/bracer_attachments/afterattack(obj/item/clothing/gloves/yautja/hunter/bracers, mob/living/carbon/human/user, proximity)
	if(!proximity || !istype(bracers) || !istype(user) || user.gloves != bracers || user.is_mob_incapacitated())
		return ..()
	if(!attached_weapon || bracers.wristblades_deployed || length(bracers.varadero_attachment_kits) >= 2)
		return FALSE
	if(!user.drop_inv_item_to_loc(src, bracers))
		return FALSE
	LAZYADD(bracers.varadero_attachment_kits, src)
	to_chat(user, SPAN_NOTICE("You mount [src] on [bracers]."))
	return TRUE

/obj/item/clothing/gloves/yautja/hunter/proc/attachment_internal(mob/living/carbon/human/user, forced = FALSE)
	return wristblades_internal(user, forced)

/obj/item/clothing/gloves/yautja/hunter/proc/varadero_toggle_attachments(mob/living/carbon/human/user)
	var/list/weapons = list(left_wristblades, right_wristblades)
	for(var/index in 1 to min(2, length(varadero_attachment_kits)))
		var/obj/item/bracer_attachments/kit = varadero_attachment_kits[index]
		weapons[index] = kit.attached_weapon
	if(wristblades_deployed)
		for(var/obj/item/weapon as anything in weapons)
			if(weapon.loc == user)
				var/atom/destination = src
				for(var/obj/item/bracer_attachments/kit as anything in varadero_attachment_kits)
					if(kit.attached_weapon == weapon)
						destination = kit
						break
				user.drop_inv_item_to_loc(weapon, destination, FALSE, TRUE)
		wristblades_deployed = FALSE
		playsound(user, 'modular/new_varadero/sound/weapons/wristblades_off.ogg', 15, TRUE)
	else
		if(user.get_active_hand())
			to_chat(user, SPAN_WARNING("Your hand must be free to deploy the attachment!"))
			return FALSE
		var/left_active = !!user.hand
		var/obj/limb/active_limb = user.get_limb(left_active ? "l_hand" : "r_hand")
		if(!active_limb?.is_usable() || !drain_power(user, 50))
			return FALSE
		var/obj/limb/inactive_limb = user.get_limb(left_active ? "r_hand" : "l_hand")
		user.put_in_active_hand(weapons[left_active ? 1 : 2])
		if(!user.get_inactive_hand() && inactive_limb?.is_usable())
			user.put_in_inactive_hand(weapons[left_active ? 2 : 1])
		wristblades_deployed = TRUE
		playsound(user, 'modular/new_varadero/sound/weapons/wristblades_on.ogg', 15, TRUE)
	for(var/datum/action/predator_action/bracer/wristblade/action in user.actions)
		action.update_button_icon(wristblades_deployed)
	return TRUE

/obj/item/clothing/gloves/yautja/hunter/verb/varadero_remove_attachment()
	set name = "Remove Bracer Attachment"
	set category = "Yautja.Weapons"
	set src in usr
	var/mob/living/carbon/human/user = usr
	if(!istype(user) || user.gloves != src || user.is_mob_incapacitated() || wristblades_deployed || !length(varadero_attachment_kits))
		return
	var/obj/item/bracer_attachments/kit = input(user, "Choose the attachment to remove.", name) as null|anything in varadero_attachment_kits
	if(!kit || user.gloves != src || user.is_mob_incapacitated() || wristblades_deployed || !(kit in varadero_attachment_kits))
		return
	varadero_attachment_kits -= kit
	kit.forceMove(get_turf(user))
	user.put_in_hands(kit)
