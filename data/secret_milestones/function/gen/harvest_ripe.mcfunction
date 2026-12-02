# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si el bloque de aquí está maduro (lo cortaría gen/harvest_cut)
execute if block ~ ~ ~ minecraft:wheat[age=7] run return 1
execute if block ~ ~ ~ minecraft:carrots[age=7] run return 1
execute if block ~ ~ ~ minecraft:potatoes[age=7] run return 1
execute if block ~ ~ ~ minecraft:beetroots[age=3] run return 1
execute if block ~ ~ ~ minecraft:nether_wart[age=3] run return 1
execute if block ~ ~ ~ minecraft:melon if block ~1 ~ ~ minecraft:attached_melon_stem[facing=west] run return 1
execute if block ~ ~ ~ minecraft:attached_melon_stem[facing=west] if block ~-1 ~ ~ minecraft:melon run return 1
execute if block ~ ~ ~ minecraft:melon if block ~-1 ~ ~ minecraft:attached_melon_stem[facing=east] run return 1
execute if block ~ ~ ~ minecraft:attached_melon_stem[facing=east] if block ~1 ~ ~ minecraft:melon run return 1
execute if block ~ ~ ~ minecraft:melon if block ~ ~ ~1 minecraft:attached_melon_stem[facing=north] run return 1
execute if block ~ ~ ~ minecraft:attached_melon_stem[facing=north] if block ~ ~ ~-1 minecraft:melon run return 1
execute if block ~ ~ ~ minecraft:melon if block ~ ~ ~-1 minecraft:attached_melon_stem[facing=south] run return 1
execute if block ~ ~ ~ minecraft:attached_melon_stem[facing=south] if block ~ ~ ~1 minecraft:melon run return 1
execute if block ~ ~ ~ minecraft:pumpkin if block ~1 ~ ~ minecraft:attached_pumpkin_stem[facing=west] run return 1
execute if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=west] if block ~-1 ~ ~ minecraft:pumpkin run return 1
execute if block ~ ~ ~ minecraft:pumpkin if block ~-1 ~ ~ minecraft:attached_pumpkin_stem[facing=east] run return 1
execute if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=east] if block ~1 ~ ~ minecraft:pumpkin run return 1
execute if block ~ ~ ~ minecraft:pumpkin if block ~ ~ ~1 minecraft:attached_pumpkin_stem[facing=north] run return 1
execute if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=north] if block ~ ~ ~-1 minecraft:pumpkin run return 1
execute if block ~ ~ ~ minecraft:pumpkin if block ~ ~ ~-1 minecraft:attached_pumpkin_stem[facing=south] run return 1
execute if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=south] if block ~ ~ ~1 minecraft:pumpkin run return 1
return fail
