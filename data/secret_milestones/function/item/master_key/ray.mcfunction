# Interno: avanza de a 0,1 bloques hasta la primera bóveda (6 bloques como mucho), como el de la Thorfinn Harvest.
execute if block ~ ~ ~ minecraft:vault align xyz positioned ~.5 ~.5 ~.5 run return run function secret_milestones:item/master_key/open
scoreboard players add #ray sm.calc 1
execute if score #ray sm.calc matches ..60 if block ~ ~ ~ #secret_milestones:ray_pass positioned ^ ^ ^0.1 run function secret_milestones:item/master_key/ray
