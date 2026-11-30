# Interno: {id}. Cuántas menas tiene listas @s (0 si es nuevo).
$execute store result score @s sm.ore run data get storage secret_milestones:ores p$(id).done
