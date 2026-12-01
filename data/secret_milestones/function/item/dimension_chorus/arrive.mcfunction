# Interno: cada tick después de aterrizar (sm.chfx). Al llegar a 0: los efectos de llegada.
scoreboard players remove @s sm.chfx 1
execute if score @s sm.chfx matches 1.. run return 0
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.8 0.4 0.06 30 normal @a
execute at @s run particle minecraft:dust{color:[0.78,0.49,1.0],scale:1.2} ~ ~1 ~ 0.4 0.7 0.4 0 12 normal @a
execute at @s run playsound minecraft:item.chorus_fruit.teleport player @a ~ ~ ~ 1 0.6
execute at @s run playsound minecraft:block.end_portal_frame.fill player @s ~ ~ ~ 0.5 1.4
