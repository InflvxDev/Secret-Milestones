# Hito 1: abrir 500 cofres de botín sin abrir. @s ya llegó a la meta.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/loot_500/check_run with storage secret_milestones:tmp who
