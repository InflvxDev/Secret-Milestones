# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito movement
execute if items entity @s enderchest.* *[minecraft:custom_data~{secret_milestones:"dash_shadow"}] run return 1
return fail
