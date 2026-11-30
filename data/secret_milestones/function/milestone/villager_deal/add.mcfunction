# Interno: {id, k}. Suma #n a lo guardado de @s (k = t trades, c curas, k aldeanos matados)
$execute store result score @s sm.vg$(k) run data get storage secret_milestones:villagers p$(id).$(k)
$scoreboard players operation @s sm.vg$(k) += #n sm.calc
$execute store result storage secret_milestones:villagers p$(id).$(k) int 1 run scoreboard players get @s sm.vg$(k)
