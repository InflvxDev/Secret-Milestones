# Interno: aterriza @s aquí, en el destino (el centro del bloque, con los pies en este bloque).
scoreboard players set #cf sm.calc 1
# Los de alrededor ven y oyen que se fue
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.7 0.3 0.05 20 normal @a
execute at @s run playsound minecraft:item.chorus_fruit.teleport player @a ~ ~ ~ 0.8 0.7
execute rotated as @s run tp @s ~ ~ ~ ~ ~
# Los efectos de llegada, 2 ticks después (arrive): así el cliente ya cargó la otra dimensión
scoreboard players set @s sm.chfx 2
