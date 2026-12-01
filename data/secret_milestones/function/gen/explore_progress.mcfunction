# GENERADO por tools/generate.py: no editar a mano
# Interno: {id}. Fila del panel
$function secret_milestones:milestone/explore_all/sum {id:$(id)}
execute store result storage secret_milestones:tmp row.t int 1 run scoreboard players get #s sm.calc
$execute store result storage secret_milestones:tmp row.ob int 1 run data get storage secret_milestones:explore p$(id).ob
$execute store result storage secret_milestones:tmp row.nb int 1 run data get storage secret_milestones:explore p$(id).nb
$execute store result storage secret_milestones:tmp row.eb int 1 run data get storage secret_milestones:explore p$(id).eb
$execute store result storage secret_milestones:tmp row.os int 1 run data get storage secret_milestones:explore p$(id).os
$execute store result storage secret_milestones:tmp row.ns int 1 run data get storage secret_milestones:explore p$(id).ns
$execute store result storage secret_milestones:tmp row.es int 1 run data get storage secret_milestones:explore p$(id).es
function secret_milestones:gen/explore_progress_text with storage secret_milestones:tmp row
