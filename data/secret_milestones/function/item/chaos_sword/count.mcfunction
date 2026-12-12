# Interno: como la víctima. Cuántos efectos da el caos (#n) según el tramo del combo (#tier), y cuáles
# (#e1, #e2, #e3: distintos entre sí, elegidos con peso por item/chaos_sword/pick).
#   Tramo:              0      1      2      3
#   Mobs, 2 efectos:    20%    40%    60%    siempre (y 35% de que sean 3)
#   Jugadores, 2:       20%    35%    50%    75% (y 15% de que sean 3)
scoreboard players set #n sm.calc 1
execute store result score #r sm.calc run random value 0..999
execute if entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/count_player
execute unless entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/count_mob
scoreboard players set #e1 sm.calc 0
scoreboard players set #e2 sm.calc 0
scoreboard players set #e3 sm.calc 0
function secret_milestones:item/chaos_sword/pick
scoreboard players operation #e1 sm.calc = #p sm.calc
execute if score #n sm.calc matches 2.. run function secret_milestones:item/chaos_sword/pick
execute if score #n sm.calc matches 2.. run scoreboard players operation #e2 sm.calc = #p sm.calc
execute if score #n sm.calc matches 3.. run function secret_milestones:item/chaos_sword/pick
execute if score #n sm.calc matches 3.. run scoreboard players operation #e3 sm.calc = #p sm.calc
