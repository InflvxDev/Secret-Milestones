# Interno: @s soltó una brújula de recuperación (Q o arrastrándola fuera del inventario).
# Si era el Return by Death vuelve a sus manos, y lo lleva a donde murió (una vez por muerte).
scoreboard players reset @s sm.rzq
tag @s add sm.rzme
scoreboard players set #n sm.calc 0
execute as @e[type=minecraft:item,distance=..8] if items entity @s contents minecraft:recovery_compass[minecraft:custom_data~{secret_milestones:"return_by_death"}] if function secret_milestones:item/return_by_death/mine run function secret_milestones:item/return_by_death/keep
tag @s remove sm.rzme
execute if score #n sm.calc matches 0 run return 0
# A la mano si la soltó de ahí (quedó vacía); el resto, al inventario (item/return_by_death/back, en este mismo tick)
execute unless items entity @s weapon.mainhand * run scoreboard players remove #n sm.calc 1
execute unless items entity @s weapon.mainhand * run function secret_milestones:item/return_by_death/hand
scoreboard players operation @s sm.rzback += #n sm.calc
function secret_milestones:item/return_by_death/go
