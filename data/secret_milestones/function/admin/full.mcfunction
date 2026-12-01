# Interno: el admin no tiene espacio para la recompensa
data modify storage secret_milestones:tmp status set value {text:"Inventario lleno: libera un espacio.",color:"red"}
execute at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.8 0.7
function secret_milestones:admin/detail
