# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene encima la recompensa del hito bow_all
execute if items entity @s container.* minecraft:bow[minecraft:enchantments~[{enchantments:"minecraft:infinity"},{enchantments:"minecraft:mending"}]] run return 1
execute if items entity @s armor.* minecraft:bow[minecraft:enchantments~[{enchantments:"minecraft:infinity"},{enchantments:"minecraft:mending"}]] run return 1
execute if items entity @s weapon.offhand minecraft:bow[minecraft:enchantments~[{enchantments:"minecraft:infinity"},{enchantments:"minecraft:mending"}]] run return 1
return fail
