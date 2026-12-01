# Interno: {x, y, z, d, t}. Lo ve y lo oye solo @s.
$title @s actionbar [{text:""},{text:"Debris a $(d) bloques: ",color:"gold"},{text:"$(t)",color:"white"}]
$execute facing ~$(x) ~$(y) ~$(z) run function secret_milestones:item/debris_finder/trail
# El pitido sube cuanto más cerca está (1 bloque: agudo; 8: grave), como frío o caliente
$scoreboard players set #d sm.calc $(d)
execute if score #d sm.calc matches 1 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 2
execute if score #d sm.calc matches 2 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1.8
execute if score #d sm.calc matches 3 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1.6
execute if score #d sm.calc matches 4 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1.45
execute if score #d sm.calc matches 5 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1.3
execute if score #d sm.calc matches 6 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1.15
execute if score #d sm.calc matches 7 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 1
execute if score #d sm.calc matches 8 at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.6 0.9
return 1
