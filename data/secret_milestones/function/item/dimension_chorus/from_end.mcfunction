# Interno: del End al Overworld, con las mismas X y Z
execute store result score #x sm.calc run data get entity @s Pos[0]
execute store result score #z sm.calc run data get entity @s Pos[2]
function secret_milestones:item/dimension_chorus/to_surface
