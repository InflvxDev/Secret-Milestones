# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene encima la recompensa del hito farlands
execute if items entity @s container.* *[minecraft:custom_data~{secret_milestones:"farlands_explorer"}] run return 1
execute if items entity @s armor.* *[minecraft:custom_data~{secret_milestones:"farlands_explorer"}] run return 1
execute if items entity @s weapon.offhand *[minecraft:custom_data~{secret_milestones:"farlands_explorer"}] run return 1
return fail
