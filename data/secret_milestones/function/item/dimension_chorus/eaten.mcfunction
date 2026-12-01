# Interno: cada vez que @s termina de comer la Fruta Interdimensional (lo llama gen/chorus_refill al tick siguiente,
# en su posición). Calcula el destino y lo carga (start); el viaje lo hace try cuando el destino cargó.
#   Overworld -> Nether: X y Z / 8      Nether -> Overworld: X y Z x 8      End -> Overworld: mismas X y Z
# Si quedó un viaje anterior a medias, se cancela
execute if score @s sm.chw matches 1.. run function secret_milestones:item/dimension_chorus/done
# Recarga: hasta este tick del mundo la fruta queda "recargando" (cooldown). #chorus_cd sale de gen/chorus_load
execute store result score @s sm.chcd run time query gametime
scoreboard players operation @s sm.chcd += #chorus_cd sm.calc
execute if dimension minecraft:overworld run return run function secret_milestones:item/dimension_chorus/to_nether
execute if dimension minecraft:the_nether run return run function secret_milestones:item/dimension_chorus/to_overworld
execute if dimension minecraft:the_end run return run function secret_milestones:item/dimension_chorus/from_end
function secret_milestones:item/dimension_chorus/fail {t:"La fruta no reconoce esta dimensión"}
