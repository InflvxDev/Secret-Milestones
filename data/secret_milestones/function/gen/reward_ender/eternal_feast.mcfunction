# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito feast_500
execute if items entity @s enderchest.* *[minecraft:custom_data~{secret_milestones:"eternal_feast"}] run return 1
return fail
