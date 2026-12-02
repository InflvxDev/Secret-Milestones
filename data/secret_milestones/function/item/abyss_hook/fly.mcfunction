# Interno: @s es el corcho del Anzuelo del Abismo de #own, todavía suelto. Se clava en cuanto toca un bloque
# sólido por cualquier lado (touch), o cuando el juego lo frena en seco (Motion 0: lo hace en el tick en que choca).
# En el agua o la lava es pesca normal, y si enganchó a un mob o un ítem se deja como en vanilla.
execute if block ~ ~ ~ #secret_milestones:hook_fluid run return 0
execute if block ~ ~-0.2 ~ #secret_milestones:hook_fluid run return 0
execute unless entity @s[nbt={Motion:[0.0d,0.0d,0.0d]}] unless function secret_milestones:item/abyss_hook/touch run return 0
execute if function secret_milestones:item/abyss_hook/hooked run return 0
function secret_milestones:item/abyss_hook/stick
