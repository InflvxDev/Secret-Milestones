# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene encima la recompensa del hito life_1000
execute if items entity @s container.* *[minecraft:custom_data~{secret_milestones:"kars_totem"}] run return 1
execute if items entity @s armor.* *[minecraft:custom_data~{secret_milestones:"kars_totem"}] run return 1
execute if items entity @s weapon.offhand *[minecraft:custom_data~{secret_milestones:"kars_totem"}] run return 1
return fail
