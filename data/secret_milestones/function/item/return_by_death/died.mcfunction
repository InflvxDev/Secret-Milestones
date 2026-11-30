# Interno: @s acaba de morir (milestone/death_all/on_death), y storage tmp death.k dice de qué.
# Lo que soltó del Return by Death se guarda y vuelve al reaparecer (item/return_by_death/back).
# Con keepInventory no suelta nada y se queda en el inventario.
scoreboard players set #n sm.calc 0
execute as @e[type=minecraft:item,distance=..4] if items entity @s contents minecraft:recovery_compass[minecraft:custom_data~{secret_milestones:"return_by_death"}] run function secret_milestones:item/return_by_death/keep
scoreboard players operation @s sm.rzback += #n sm.calc
# El próximo uso lo lleva a donde murió (sm.rzarm 1), menos desde el vacío: ahí no hay dónde pararse (2)
scoreboard players set @s sm.rzarm 1
execute if data storage secret_milestones:tmp death{k:"out_of_world"} run scoreboard players set @s sm.rzarm 2
