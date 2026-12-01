# Interno: quedaron #om sin mostrar
data modify storage secret_milestones:tmp ow set value {}
execute store result storage secret_milestones:tmp ow.m int 1 run scoreboard players get #om sm.calc
function secret_milestones:admin/owners_more_run with storage secret_milestones:tmp ow
