# GENERADO por tools/generate.py: no editar a mano
# Interno: el bioma y las estructuras donde está @s, en the_nether
execute if biome ~ ~ ~ minecraft:basalt_deltas run function secret_milestones:milestone/explore_all/hit {c:"nb",k:"basalt_deltas"}
execute if biome ~ ~ ~ minecraft:crimson_forest run function secret_milestones:milestone/explore_all/hit {c:"nb",k:"crimson_forest"}
execute if biome ~ ~ ~ minecraft:nether_wastes run function secret_milestones:milestone/explore_all/hit {c:"nb",k:"nether_wastes"}
execute if biome ~ ~ ~ minecraft:soul_sand_valley run function secret_milestones:milestone/explore_all/hit {c:"nb",k:"soul_sand_valley"}
execute if biome ~ ~ ~ minecraft:warped_forest run function secret_milestones:milestone/explore_all/hit {c:"nb",k:"warped_forest"}
execute if predicate secret_milestones:explore/bastion_remnant run function secret_milestones:milestone/explore_all/hit {c:"ns",k:"bastion_remnant"}
execute if predicate secret_milestones:explore/fortress run function secret_milestones:milestone/explore_all/hit {c:"ns",k:"fortress"}
execute if predicate secret_milestones:explore/nether_fossil run function secret_milestones:milestone/explore_all/hit {c:"ns",k:"nether_fossil"}
execute if predicate secret_milestones:explore/ruined_portal_nether run function secret_milestones:milestone/explore_all/hit {c:"ns",k:"ruined_portal_nether"}
