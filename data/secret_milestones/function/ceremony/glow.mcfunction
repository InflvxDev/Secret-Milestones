# Interno: el cierre, cada 4 ticks: chispas del color de la recompensa que suben alrededor de @s
scoreboard players operation #cg sm.calc = @s sm.cer
scoreboard players operation #cg sm.calc %= #4 sm.calc
execute unless score #cg sm.calc matches 2 run return 0
function secret_milestones:ceremony/glow_run with storage secret_milestones:tmp c
