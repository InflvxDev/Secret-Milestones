# Interno: {id}. #lrev = 1 si alguien ya completó el hito (misma condición que reveal en link/export_one)
$execute if data storage secret_milestones:claimed $(id)[0] run scoreboard players set #lrev sm.calc 1
