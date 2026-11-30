# Interno: recompensa del advancement ore_place. @s colocó una mena (de los hitos 16 o 17).
# Anota la posición exacta y qué mena es, para todo el server, sin restarle progreso a nadie.
# El mismo método que el debris (milestone/debris_beacon/on_place).
scoreboard players set #hits sm.calc 0
data modify storage secret_milestones:tmp at set value {}
function secret_milestones:gen/ore_place_hits
advancement revoke @s only secret_milestones:ore_place
# Una colocación da 1 franja por eje: otra cosa es un /advancement grant
execute unless score #hits sm.calc matches 3 run return 0
data modify storage secret_milestones:tmp pl set value {}
data modify storage secret_milestones:tmp pl.d set from entity @s Dimension
scoreboard players set #found sm.calc 0
execute at @s run function secret_milestones:gen/ore_candidates with storage secret_milestones:tmp at
# Todos los candidatos ya estaban anotados (o quedó fuera de alcance): se volvió a poner en un hueco
# anotado, así que ya hay una minada que no debe contar.
execute if score #found sm.calc matches 0 run function secret_milestones:milestone/ore_mark/orphan
