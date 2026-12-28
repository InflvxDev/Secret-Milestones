# Hito 7: llegar a un millón de bloques del centro (X o Z). @s ya llegó a la meta.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/farlands/check_run with storage secret_milestones:tmp who
