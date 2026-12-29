# Interno: en el corcho. 1 si está en una fish farm antigua: a 2 bloques o menos hay agua y también una de sus piezas
# (tags/block/hook_farm: bloque musical, placa de presión, trampilla o puerta de hierro, cuerda). Ahí no se clava en
# nada: al pescar, la trampilla se cierra y se abre, el corcho puede caer encima de ella y, con el clic derecho
# mantenido, el gancho movía al jugador.
scoreboard players set #fw sm.calc 0
scoreboard players set #fp sm.calc 0
execute positioned ~-2 ~ ~-2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-2 ~ ~-1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-2 ~ ~ run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-2 ~ ~1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-2 ~ ~2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-1 ~ ~-2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-1 ~ ~-1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-1 ~ ~ run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-1 ~ ~1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~-1 ~ ~2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~ ~ ~-2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~ ~ ~-1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~ ~ ~ run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~ ~ ~1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~ ~ ~2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~1 ~ ~-2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~1 ~ ~-1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~1 ~ ~ run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~1 ~ ~1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~1 ~ ~2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~2 ~ ~-2 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~2 ~ ~-1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~2 ~ ~ run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~2 ~ ~1 run function secret_milestones:item/abyss_hook/farm_column
execute positioned ~2 ~ ~2 run function secret_milestones:item/abyss_hook/farm_column
execute if score #fw sm.calc matches 1 if score #fp sm.calc matches 1 run return 1
return fail
