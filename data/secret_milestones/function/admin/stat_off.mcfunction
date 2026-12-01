# Interno: {id}
$data remove storage secret_milestones:link on.$(id)
execute at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.7 0.9
data modify storage secret_milestones:tmp status set value {text:"Estadística desactivada: ya no sale en StatsCraft.",color:"yellow"}
