# Interno: {id}. Cuántas formas lleva @s, sin contar el hambre (esa se mira aparte, solo en Difícil).
$execute store result score @s sm.death run data get storage secret_milestones:deaths p$(id)
$execute if data storage secret_milestones:deaths p$(id).starve run scoreboard players remove @s sm.death 1
