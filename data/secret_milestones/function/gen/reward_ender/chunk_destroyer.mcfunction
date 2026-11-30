# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito stone_1m
execute if items entity @s enderchest.* minecraft:netherite_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:efficiency",levels:{min:10}}]] run return 1
return fail
