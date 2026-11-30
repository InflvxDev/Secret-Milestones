# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito hurt
execute if items entity @s enderchest.* *[minecraft:custom_data~{secret_milestones:"aegis_heart"}] run return 1
return fail
