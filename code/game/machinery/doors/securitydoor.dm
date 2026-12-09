/obj/machinery/door/poddoor/securitydoor
	name = "security door"
	desc = "A heavyset block of metal. The method of actuation used makes prying it open near impossible, though more power hungry compared to other doors. Automatically opens in case of emergency if depowered."
	icon = 'icons/obj/doors/security_door.dmi'
	damage_deflection = 80
	max_integrity = 900 //effectively a reinforced wall.
	recipe_type = /datum/crafting_recipe/security_poddoor
	open_sound = 'sound/machines/poddoors/blastdoor.ogg'
	close_sound = 'sound/machines/poddoors/blastdoor.ogg'
	door_align_type = /obj/machinery/door/poddoor/securitydoor
	show_nav_computer_icon = FALSE
	idle_power_usage = BASE_MACHINE_IDLE_CONSUMPTION * 0.1
	active_power_usage = 1 KW

/datum/armor/poddoor_security
	melee = 60
	bullet = 100
	laser = 100
	energy = 100
	bomb = 40
	fire = 100
	acid = 70

/obj/machinery/door/poddoor/securitydoor/preopen
	icon_state = "open"
	density = FALSE
	opacity = FALSE

/obj/machinery/door/poddoor/securitydoor/attack_alien(mob/living/carbon/alien/adult/user, list/modifiers)
	if(density && hasPower())
		add_fingerprint(user)
		user.visible_message(span_warning("[user] tries to open [src]!"),\
					span_noticealien("You try to dig your claws into [src] with all your might, but it pushes down as much as you push up!"),\
					span_warning("You hear hear something banging on a door..."))
		playsound(src, 'sound/items/weapons/block_shield.ogg', 100, TRUE)
	else
		return ..()

/obj/machinery/door/poddoor/securitydoor/open(forced)
	. = ..()
	update_use_power(IDLE_POWER_USE)

/obj/machinery/door/poddoor/securitydoor/close(forced)
	. = ..()
	update_use_power(ACTIVE_POWER_USE)


/obj/machinery/door/poddoor/securitydoor/process(seconds_per_tick)
	if(machine_stat & NOPOWER)
		open()
