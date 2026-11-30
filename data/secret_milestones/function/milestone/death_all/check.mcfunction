# Hito 2: morir de todas las formas posibles. @s ya tiene todas menos, quizás, el hambre.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
execute store result storage secret_milestones:tmp who.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/death_all/check_run with storage secret_milestones:tmp who
