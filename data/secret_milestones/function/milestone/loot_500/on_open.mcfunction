# Interno: recompensa del advancement loot_open. @s abrió un contenedor de botín que nadie había abierto
# (el botín se genera una sola vez). Un cofre doble llama dos veces: cuenta 2.
scoreboard players set #hits sm.calc 0
data modify storage secret_milestones:tmp loot set value {}
function secret_milestones:gen/loot_hits
# Se revoca para detectar el siguiente cofre
advancement revoke @s only secret_milestones:loot_open
# Más de uno a la vez no es un cofre real: es un /advancement grant @a everything
execute unless score #hits sm.calc matches 1 run return 0
execute if entity @s[gamemode=creative] run return 0
# CleptoKey en la segunda mano: doble botín
execute if items entity @s weapon.offhand minecraft:trial_key[minecraft:custom_data~{secret_milestones:"cleptokey"}] run function secret_milestones:item/cleptokey/double with storage secret_milestones:tmp loot
data modify storage secret_milestones:tmp who set value {}
execute store result storage secret_milestones:tmp who.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/loot_500/on_open_run with storage secret_milestones:tmp who
