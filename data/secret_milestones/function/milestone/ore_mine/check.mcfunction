# Hito 17: minar las menas de piedra. @s ya llegó a todas las metas.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/ore_mine/check_run with storage secret_milestones:tmp who
