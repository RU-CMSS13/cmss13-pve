/obj/item/reagent_container/food/drinks/bottle/american_cola
	name = "Американ кола"
	desc = "Увесистая стеклянная бутылка с культовой сладкой газировкой. Везти хрупкое стекло на борту десантного корабля — дурной тон и нарушение устава, но контрабандисты с колоний знают: за глоток настоящей холодной колы морпех отдаст половину жалованья. А пустой бутылкой, если что, можно и отбиться."
	icon = 'modular/soft_drinks/bottles.dmi'
	icon_state = "american_cola_bottle"
	volume = 30
	var/soda_reagent = "cola"
	var/taste_note = "На вкус — кола."

/obj/item/reagent_container/food/drinks/bottle/american_cola/Initialize(mapload)
	. = ..()
	reagents.add_reagent(soda_reagent, volume)

/obj/item/reagent_container/food/drinks/bottle/american_cola/attack(mob/living/target, mob/living/user)
	var/original_amount = reagents.get_reagent_amount(soda_reagent)
	. = ..()
	if(. && original_amount > reagents.get_reagent_amount(soda_reagent))
		to_chat(target, SPAN_NOTICE(taste_note))

/obj/item/reagent_container/food/drinks/bottle/american_cola/pepsi
	name = "Пепси"
	desc = "Тяжелая стеклянная бутылка с культовой сладкой газировкой и зазубренной металлической пробкой. Спор о том, что лучше — кола или пепси, не утихает среди колониальных морпехов даже во время орбитальной высадки. Зато все сходятся в одном: в холодном виде она отлично смывает вкус армейского пайка."
	icon_state = "pepsi_glass_bottle"
	soda_reagent = "pepsi"
	taste_note = "На вкус — пепси."
