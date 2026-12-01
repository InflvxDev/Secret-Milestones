# GENERADO por tools/generate.py: no editar a mano
# Interno: el bioma y las estructuras donde está @s, en the_end
execute if biome ~ ~ ~ minecraft:end_barrens run function secret_milestones:milestone/explore_all/hit {c:"eb",k:"end_barrens"}
execute if biome ~ ~ ~ minecraft:end_highlands run function secret_milestones:milestone/explore_all/hit {c:"eb",k:"end_highlands"}
execute if biome ~ ~ ~ minecraft:end_midlands run function secret_milestones:milestone/explore_all/hit {c:"eb",k:"end_midlands"}
execute if biome ~ ~ ~ minecraft:small_end_islands run function secret_milestones:milestone/explore_all/hit {c:"eb",k:"small_end_islands"}
execute if biome ~ ~ ~ minecraft:the_end run function secret_milestones:milestone/explore_all/hit {c:"eb",k:"the_end"}
execute if predicate secret_milestones:explore/end_city run function secret_milestones:milestone/explore_all/hit {c:"es",k:"end_city"}
