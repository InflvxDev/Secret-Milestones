# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito death_all
execute if items entity @s enderchest.* *[minecraft:custom_data~{secret_milestones:"return_by_death"}] run return 1
return fail
