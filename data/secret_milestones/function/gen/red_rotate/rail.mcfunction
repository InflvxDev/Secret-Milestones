# GENERADO por tools/generate.py: no editar a mano
execute if block ~ ~ ~ minecraft:rail[shape=north_south,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=east_west,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=east_west,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_south,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=north_south,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=east_west,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:rail[shape=east_west,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_south,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:rail[shape=south_east,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=south_west,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=south_west,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_west,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=north_west,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_east,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=north_east,waterlogged=false] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=south_east,waterlogged=false]"}
execute if block ~ ~ ~ minecraft:rail[shape=south_east,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=south_west,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:rail[shape=south_west,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_west,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:rail[shape=north_west,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=north_east,waterlogged=true]"}
execute if block ~ ~ ~ minecraft:rail[shape=north_east,waterlogged=true] run return run function secret_milestones:item/red_power/set {b:"minecraft:rail[shape=south_east,waterlogged=true]"}
return fail
