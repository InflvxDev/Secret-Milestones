# Interno: recompensa del advancement death. @s acaba de morir: lo da el golpe que lo mató.
scoreboard players set #hits sm.calc 0
data modify storage secret_milestones:tmp death set value {}
function secret_milestones:gen/death_hits
# Se revoca para detectar la siguiente muerte
advancement revoke @s only secret_milestones:death
# Más de uno a la vez no es una muerte real: es un /advancement grant @a everything
execute if score #hits sm.calc matches 2.. run return 0
# Return by Death: vale para cualquier muerte (también /kill o PvP)
execute at @s run function secret_milestones:item/return_by_death/died
# Para el hito solo cuentan las formas de la lista, y no en creativo (ahí solo se muere en el vacío o con /kill)
execute unless score #hits sm.calc matches 1 run return 0
execute if entity @s[gamemode=creative] run return 0
execute store result storage secret_milestones:tmp death.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/death_all/on_death_run with storage secret_milestones:tmp death
