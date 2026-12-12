# Interno: lo llama el encantamiento secret_milestones:chaos justo después de cada golpe con la espada,
# como la víctima (@s). El que pegó es su "attacker".
# 1) El golpe suma al combo del que pegó (item/chaos_sword/combo), que da el tramo #tier (0 a 3).
# 2) Se tira el caos (item/chaos_sword/roll). Si sale, item/chaos_sword/count decide cuántos efectos (1 a 3)
#    y cuáles, y item/chaos_sword/apply los da: más largos y más fuertes cuanto más alto el tramo.
scoreboard players set #proc sm.calc 0
scoreboard players set #tier sm.calc 0
execute on attacker if entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/combo
execute on attacker if entity @s[type=minecraft:player] run function secret_milestones:item/chaos_sword/roll
execute if score #proc sm.calc matches 0 run return 0
function secret_milestones:item/chaos_sword/count
scoreboard players operation #ceff sm.calc = #e1 sm.calc
function secret_milestones:item/chaos_sword/apply
execute if score #n sm.calc matches 2.. run scoreboard players operation #ceff sm.calc = #e2 sm.calc
execute if score #n sm.calc matches 2.. run function secret_milestones:item/chaos_sword/apply
execute if score #n sm.calc matches 3.. run scoreboard players operation #ceff sm.calc = #e3 sm.calc
execute if score #n sm.calc matches 3.. run function secret_milestones:item/chaos_sword/apply
# Partículas y sonido: más cuanto más alto el tramo y cuantos más efectos
execute at @s run particle minecraft:witch ~ ~1 ~ 0.3 0.5 0.3 0 20
execute if score #tier sm.calc matches 1.. at @s run particle minecraft:witch ~ ~1 ~ 0.4 0.6 0.4 0 20
execute if score #tier sm.calc matches 2.. at @s run particle minecraft:dragon_breath ~ ~1 ~ 0.4 0.6 0.4 0.01 15
execute if score #tier sm.calc matches 3 at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.6 0.4 0.02 15
execute if score #tier sm.calc matches 0 at @s run playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.7 1.3
execute if score #tier sm.calc matches 1 at @s run playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.8 1.15
execute if score #tier sm.calc matches 2 at @s run playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.9 1.0
execute if score #tier sm.calc matches 3 at @s run playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 1 0.8
execute if score #tier sm.calc matches 3 at @s run playsound minecraft:entity.wither.shoot player @a ~ ~ ~ 0.4 1.6
execute if score #n sm.calc matches 2.. at @s run playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.7 1.8
