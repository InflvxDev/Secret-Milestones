# Hito 21: explorar todos los biomas y estructuras de las tres dimensiones. @s ya llegó a la meta.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/explore_all/check_run with storage secret_milestones:tmp who
