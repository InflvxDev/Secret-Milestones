# Interno: {id}. Fila del panel.
$execute store result storage secret_milestones:tmp row.t int 1 run data get storage secret_milestones:villagers p$(id).t
$execute store result storage secret_milestones:tmp row.c int 1 run data get storage secret_milestones:villagers p$(id).c
$execute store result storage secret_milestones:tmp row.k int 1 run data get storage secret_milestones:villagers p$(id).k
function secret_milestones:milestone/villager_deal/progress_text with storage secret_milestones:tmp row
