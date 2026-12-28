# Interno: {id}
$execute store result score @s sm.loot run data get storage secret_milestones:loot p$(id).valid
scoreboard players add @s sm.loot 1
$execute store result storage secret_milestones:loot p$(id).valid int 1 run scoreboard players get @s sm.loot
# Abrió un cofre con la meta ya cumplida: puede recibir el hito (milestone/check_all)
execute if score @s sm.loot matches 400.. run tag @s add sm.lootok
