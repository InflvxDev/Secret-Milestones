# Interno: {id}. p<id>.old marca que ya se sumó (y cuánto, para el panel).
scoreboard players operation @s sm.valid += #sum sm.calc
$execute store result storage secret_milestones:stone p$(id).valid int 1 run scoreboard players get @s sm.valid
$execute store result score #total sm.calc run data get storage secret_milestones:stone p$(id).mined
scoreboard players operation #total sm.calc += #sum sm.calc
$execute store result storage secret_milestones:stone p$(id).mined int 1 run scoreboard players get #total sm.calc
$execute store result storage secret_milestones:stone p$(id).old int 1 run scoreboard players get #sum sm.calc
