# Interno: @s soltó una esmeralda (Q o arrastrándola fuera del inventario). Si era la Control Gem, vuelve a su
# inventario y repone el stock de los aldeanos cercanos (si no está en recarga).
scoreboard players reset @s sm.cgq
tag @s add sm.cgme
scoreboard players set #n sm.calc 0
execute as @e[type=minecraft:item,distance=..8] if items entity @s contents minecraft:emerald[minecraft:custom_data~{secret_milestones:"control_gem"}] if function secret_milestones:item/control_gem/mine run function secret_milestones:item/control_gem/keep
tag @s remove sm.cgme
execute if score #n sm.calc matches 0 run return 0
function secret_milestones:item/control_gem/back
function secret_milestones:item/control_gem/pulse
# La que volvió es nueva: si está en recarga, se ve apagada (cd:1b, con Secret-Milestones-RP)
execute if score @s sm.cgcd matches 1.. run function secret_milestones:gen/cd/control_gem_on
