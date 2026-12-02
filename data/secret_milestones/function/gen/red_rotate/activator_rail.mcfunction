# GENERADO por tools/generate.py: no editar a mano
execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south,powered=false,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=east_west,powered=false,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west,powered=false,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=north_south,powered=false,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south,powered=false,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=east_west,powered=false,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west,powered=false,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=north_south,powered=false,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south,powered=true,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=east_west,powered=true,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west,powered=true,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=north_south,powered=true,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south,powered=true,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=east_west,powered=true,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west,powered=true,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:activator_rail[shape=north_south,powered=true,waterlogged=true]"}
return fail
