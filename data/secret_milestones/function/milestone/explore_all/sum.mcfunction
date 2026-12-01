# Interno: {id}. Cuántos biomas y estructuras lleva, en #s
$execute store result score #s sm.calc run data get storage secret_milestones:explore p$(id).ob
$execute store result score #a sm.calc run data get storage secret_milestones:explore p$(id).nb
scoreboard players operation #s sm.calc += #a sm.calc
$execute store result score #a sm.calc run data get storage secret_milestones:explore p$(id).eb
scoreboard players operation #s sm.calc += #a sm.calc
$execute store result score #a sm.calc run data get storage secret_milestones:explore p$(id).os
scoreboard players operation #s sm.calc += #a sm.calc
$execute store result score #a sm.calc run data get storage secret_milestones:explore p$(id).ns
scoreboard players operation #s sm.calc += #a sm.calc
$execute store result score #a sm.calc run data get storage secret_milestones:explore p$(id).es
scoreboard players operation #s sm.calc += #a sm.calc
