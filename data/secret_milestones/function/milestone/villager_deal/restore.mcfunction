# Interno: {id}. Carga el progreso de @s (0 si es nuevo).
$execute store result score @s sm.vgt run data get storage secret_milestones:villagers p$(id).t
$execute store result score @s sm.vgc run data get storage secret_milestones:villagers p$(id).c
$execute store result score @s sm.vgk run data get storage secret_milestones:villagers p$(id).k
