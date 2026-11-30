# Interno: {id, k}. Suma #n a lo guardado de @s
$execute store result score @s sm.v$(k) run data get storage secret_milestones:vaults p$(id).$(k)
$scoreboard players operation @s sm.v$(k) += #n sm.calc
$execute store result storage secret_milestones:vaults p$(id).$(k) int 1 run scoreboard players get @s sm.v$(k)
