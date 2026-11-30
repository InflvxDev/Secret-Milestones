# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene encima la recompensa del hito stone_1m
execute if items entity @s container.* minecraft:netherite_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:efficiency",levels:{min:10}}]] run return 1
execute if items entity @s armor.* minecraft:netherite_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:efficiency",levels:{min:10}}]] run return 1
execute if items entity @s weapon.offhand minecraft:netherite_pickaxe[minecraft:enchantments~[{enchantments:"minecraft:efficiency",levels:{min:10}}]] run return 1
return fail
