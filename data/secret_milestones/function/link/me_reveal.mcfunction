# Interno: {id} (tmp lm). #lrev = 1 si alguien ya completó el hito (misma condición que reveal en link/export_one),
# 2 si no, pero su lista de lo que falta se ve siempre (always en gen/stats): la cantidad sale como ???
execute if data storage secret_milestones:tmp lm.parts[0].always run scoreboard players set #lrev sm.calc 2
$execute if data storage secret_milestones:claimed $(id)[0] run scoreboard players set #lrev sm.calc 1
