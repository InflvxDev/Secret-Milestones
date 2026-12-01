# Interno: del Overworld al Nether, con X y Z divididas por 8. Busca dónde aterrizar cerca de la altura de
# salida, entre 16 y 110 (por encima está el techo de bedrock).
execute store result score #x sm.calc run data get entity @s Pos[0] 0.125
execute store result score #z sm.calc run data get entity @s Pos[2] 0.125
execute store result score #y sm.calc run data get entity @s Pos[1]
execute if score #y sm.calc matches ..15 run scoreboard players set #y sm.calc 16
execute if score #y sm.calc matches 111.. run scoreboard players set #y sm.calc 110
data modify storage secret_milestones:tmp ch set value {d:"minecraft:the_nether",s:"nether"}
function secret_milestones:item/dimension_chorus/start
