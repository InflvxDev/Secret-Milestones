# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene encima la recompensa del hito debris_beacon
execute if items entity @s container.* *[minecraft:custom_data~{secret_milestones:"debris_finder"}] run return 1
execute if items entity @s armor.* *[minecraft:custom_data~{secret_milestones:"debris_finder"}] run return 1
execute if items entity @s weapon.offhand *[minecraft:custom_data~{secret_milestones:"debris_finder"}] run return 1
return fail
