# GENERADO por tools/generate.py: no editar a mano
# Interno: {id}. Biomas del End que le faltan al jugador -> tmp lx
$execute unless data storage secret_milestones:explore p$(id).eb.end_barrens run data modify storage secret_milestones:tmp lx append value {translate:"biome.minecraft.end_barrens"}
$execute unless data storage secret_milestones:explore p$(id).eb.end_highlands run data modify storage secret_milestones:tmp lx append value {translate:"biome.minecraft.end_highlands"}
$execute unless data storage secret_milestones:explore p$(id).eb.end_midlands run data modify storage secret_milestones:tmp lx append value {translate:"biome.minecraft.end_midlands"}
$execute unless data storage secret_milestones:explore p$(id).eb.small_end_islands run data modify storage secret_milestones:tmp lx append value {translate:"biome.minecraft.small_end_islands"}
$execute unless data storage secret_milestones:explore p$(id).eb.the_end run data modify storage secret_milestones:tmp lx append value {translate:"biome.minecraft.the_end"}
