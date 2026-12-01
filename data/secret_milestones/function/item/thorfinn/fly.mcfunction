# Interno: cada tick, para cada boomerang (@s), en su posición.
scoreboard players add @s sm.hage 1
# Estela dorada y un zumbido cada 4 ticks mientras gira
particle minecraft:dust{color:[1.0,0.7,0.1],scale:0.8} ~ ~ ~ 0.1 0.1 0.1 0 1
scoreboard players operation #w sm.calc = @s sm.hage
scoreboard players operation #w sm.calc %= #4 sm.calc
execute if score #w sm.calc matches 0 run playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.3 1.8
data modify storage secret_milestones:tmp th set value {}
execute store result storage secret_milestones:tmp th.own int 1 run scoreboard players get @s sm.id
scoreboard players operation #own sm.calc = @s sm.id
# Por si algo falla (un chunk que se descargó...): a los 30 segundos vuelve solo
execute if score @s sm.hage matches 600.. run return run function secret_milestones:item/thorfinn/finish with storage secret_milestones:tmp th
execute if score @s sm.hbs matches 1 run return run function secret_milestones:item/thorfinn/out with storage secret_milestones:tmp th
function secret_milestones:item/thorfinn/back with storage secret_milestones:tmp th
