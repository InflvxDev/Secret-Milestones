# Interno: @s soltó el Return by Death. Lo lleva al bloque donde murió (LastDeathLocation, lo mismo que
# marca la brújula), si todavía no lo usó desde esa muerte.
execute if score @s sm.rzarm matches 2 run return run title @s actionbar {text:"Moriste en el vacío: no hay a dónde volver",color:"#9B59D0"}
execute unless score @s sm.rzarm matches 1 run return run title @s actionbar {text:"Ya volviste: vuelve a morir para usarla otra vez",color:"#9B59D0"}
execute unless data entity @s LastDeathLocation run return run title @s actionbar {text:"Ya volviste: vuelve a morir para usarla otra vez",color:"#9B59D0"}
scoreboard players set @s sm.rzarm 0
data modify storage secret_milestones:tmp rz set value {}
data modify storage secret_milestones:tmp rz.d set from entity @s LastDeathLocation.dimension
execute store result storage secret_milestones:tmp rz.x int 1 run data get entity @s LastDeathLocation.pos[0]
execute store result storage secret_milestones:tmp rz.y int 1 run data get entity @s LastDeathLocation.pos[1]
execute store result storage secret_milestones:tmp rz.z int 1 run data get entity @s LastDeathLocation.pos[2]
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.05 80
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 0.6
function secret_milestones:item/return_by_death/go_run with storage secret_milestones:tmp rz
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.05 80
execute at @s run playsound minecraft:block.respawn_anchor.set_spawn player @a ~ ~ ~ 1 0.6
title @s actionbar {text:"Return by Death",color:"#9B59D0",italic:true}
