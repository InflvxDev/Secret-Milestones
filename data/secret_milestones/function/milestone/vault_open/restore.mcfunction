# Interno: {id}. Carga el progreso de @s (0 si es nuevo).
$execute store result score @s sm.vn run data get storage secret_milestones:vaults p$(id).n
$execute store result score @s sm.vo run data get storage secret_milestones:vaults p$(id).o
