# GENERADO por tools/generate.py: no editar a mano
# Interno: 1 si @s tiene en el cofre de ender la recompensa del hito soil_250k
execute if items entity @s enderchest.* *[minecraft:custom_data~{secret_milestones:"terra_magnet"}] run return 1
return fail
