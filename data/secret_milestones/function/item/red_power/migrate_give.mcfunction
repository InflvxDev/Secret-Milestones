# Interno: da #n llaves nuevas (recursivo)
function secret_milestones:reward/red_power
scoreboard players remove #n sm.calc 1
execute if score #n sm.calc matches 1.. run function secret_milestones:item/red_power/migrate_give
