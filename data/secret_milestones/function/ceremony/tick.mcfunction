# Interno: cada tick, para quien está en una ceremonia (sm.cer 1..), en su posición. Carga su tema en tmp c.
data modify storage secret_milestones:tmp cu set value {}
data modify storage secret_milestones:tmp cu.u set from entity @s UUID
data remove storage secret_milestones:tmp c
function secret_milestones:ceremony/load with storage secret_milestones:tmp cu
execute unless data storage secret_milestones:tmp c run return run scoreboard players set @s sm.cer 0
# Preparación: 5 anillos, cada uno más chico, más alto y girado (espiral que se cierra sobre @s)
execute if score @s sm.cer matches 1 run function secret_milestones:ceremony/gather {r:2.6,y:0.2,a:0}
execute if score @s sm.cer matches 5 run function secret_milestones:ceremony/gather {r:2.1,y:0.45,a:15}
execute if score @s sm.cer matches 9 run function secret_milestones:ceremony/gather {r:1.6,y:0.7,a:30}
execute if score @s sm.cer matches 13 run function secret_milestones:ceremony/gather {r:1.1,y:0.95,a:45}
execute if score @s sm.cer matches 17 run function secret_milestones:ceremony/gather {r:0.6,y:1.2,a:60}
execute if score @s sm.cer matches 1 run playsound minecraft:block.trial_spawner.about_to_spawn_item master @s ~ ~ ~ 1 0.9
execute if score @s sm.cer matches 10 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 0.6 1.4
# Revelación
execute if score @s sm.cer matches 20 run function secret_milestones:ceremony/climax with storage secret_milestones:tmp c
# Cierre
execute if score @s sm.cer matches 26..58 run function secret_milestones:ceremony/glow
execute if score @s sm.cer matches 32 run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.6 1.2
execute if score @s sm.cer matches 46 run playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 0.5 1.6
# Fin
scoreboard players add @s sm.cer 1
execute if score @s sm.cer matches 61.. run function secret_milestones:ceremony/stop with storage secret_milestones:tmp cu
data remove storage secret_milestones:tmp c
data remove storage secret_milestones:tmp cu
