# Interno: al Overworld, en #x #z. Sin pasar del borde del mundo vanilla (29.999.984): como mucho a 29.999.000.
execute if score #x sm.calc matches 29999001.. run scoreboard players set #x sm.calc 29999000
execute if score #x sm.calc matches ..-29999001 run scoreboard players set #x sm.calc -29999000
execute if score #z sm.calc matches 29999001.. run scoreboard players set #z sm.calc 29999000
execute if score #z sm.calc matches ..-29999001 run scoreboard players set #z sm.calc -29999000
# Aterriza en la superficie: la altura solo sirve para ver si el destino ya cargó
scoreboard players set #y sm.calc 64
data modify storage secret_milestones:tmp ch set value {d:"minecraft:overworld",s:"overworld"}
function secret_milestones:item/dimension_chorus/start
