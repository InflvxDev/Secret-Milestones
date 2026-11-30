# Interno: @s está vivo y tiene Return by Death por devolver (lo soltó al morir, o era más de uno). Uno por vez.
function secret_milestones:reward/return_by_death
scoreboard players remove @s sm.rzback 1
execute if score @s sm.rzback matches 1.. run function secret_milestones:item/return_by_death/back
