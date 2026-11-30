# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito bow_all
execute if items entity @s enderchest.* minecraft:bow[minecraft:enchantments~[{enchantments:"minecraft:infinity"},{enchantments:"minecraft:mending"}]] run return 1
return fail
