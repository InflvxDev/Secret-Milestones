# Interno: agrega el botón del hito #i y sigue (recursivo)
data modify storage secret_milestones:tmp b set value {}
execute store result storage secret_milestones:tmp b.i int 1 run scoreboard players get #i sm.calc
scoreboard players add #i sm.calc 1
execute store result storage secret_milestones:tmp b.n int 1 run scoreboard players get #i sm.calc
function secret_milestones:item/relic/row with storage secret_milestones:tmp b
execute if score #i sm.calc < #total sm.calc run function secret_milestones:item/relic/loop
