# Interno: @s es el corcho del Anzuelo del Abismo de #own, todavía suelto. Se clava en cuanto toca un bloque
# sólido por cualquier lado (touch), o cuando el juego lo frena en seco (Motion 0: lo hace en el tick en que choca).
# En el agua o la lava es pesca normal, y si enganchó a un mob o un ítem se deja como en vanilla.
# Si choca justo encima de agua (over_water) tampoco se clava: cae y pesca. Así sirven las fish farms antiguas, donde
# el corcho rebota en el bloque musical o la trampilla y cae al agua de la valla, debajo de la placa de presión.
execute if block ~ ~ ~ #secret_milestones:hook_fluid run return 0
execute if block ~ ~-0.2 ~ #secret_milestones:hook_fluid run return 0
execute unless function secret_milestones:item/abyss_hook/stopped unless function secret_milestones:item/abyss_hook/touch run return 0
execute if function secret_milestones:item/abyss_hook/over_water run return 0
execute if function secret_milestones:item/abyss_hook/hooked run return 0
# Dentro de una de esas granjas no se clava en nada, tampoco en la trampilla (in_farm)
execute if function secret_milestones:item/abyss_hook/in_farm run return 0
function secret_milestones:item/abyss_hook/stick
