# Interno: {id}
$execute if data storage secret_milestones:link on.$(id) run return run function secret_milestones:admin/stat_off with storage secret_milestones:tmp m
$data modify storage secret_milestones:link on.$(id) set value 1b
execute at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.7 1.6
data modify storage secret_milestones:tmp status set value {text:"✔ Estadística activada: los jugadores ya ven este hito en StatsCraft (sin el nombre de la recompensa; la meta, cuando alguien lo complete).",color:"green"}
