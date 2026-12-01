# Interno: del Nether al Overworld, con X y Z multiplicadas por 8
execute store result score #x sm.calc run data get entity @s Pos[0] 8
execute store result score #z sm.calc run data get entity @s Pos[2] 8
function secret_milestones:item/dimension_chorus/to_surface
