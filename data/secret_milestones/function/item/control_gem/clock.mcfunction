# Interno: cada tick, en el centro del reloj de la Control Gem (@s). Durante 3 segundos se dibuja en el suelo un
# círculo verde del alcance de la gema (32 bloques) con las marcas de las horas, y dos manecillas que giran hacia
# atrás, como si el tiempo de los aldeanos retrocediera: la de los minutos da dos vueltas y la de las horas 1/6.
# Las partículas salen de tools/generate.py (gen/clock_*).
scoreboard players add @s sm.cgt 1
execute if score @s sm.cgt matches 61.. run return run kill @s
# Ángulos: empiezan en las 12 (180, el norte) y bajan (hacia atrás, contra las agujas del reloj vistas desde arriba)
scoreboard players operation #a sm.calc = @s sm.cgt
scoreboard players operation #a sm.calc *= #12 sm.calc
scoreboard players operation #b sm.calc = #180 sm.calc
scoreboard players operation #b sm.calc -= #a sm.calc
execute store result storage secret_milestones:tmp cgk.m int 1 run scoreboard players get #b sm.calc
scoreboard players operation #b sm.calc = #180 sm.calc
scoreboard players operation #b sm.calc -= @s sm.cgt
execute store result storage secret_milestones:tmp cgk.h int 1 run scoreboard players get #b sm.calc
function secret_milestones:item/control_gem/clock_hands with storage secret_milestones:tmp cgk
particle minecraft:end_rod ~ ~0.3 ~ 0.05 0.05 0.05 0 1 force @a[distance=..128]
# El círculo cada 2 ticks, y el tic-tac (al revés: el tac primero) cada 5
scoreboard players operation #w sm.calc = @s sm.cgt
scoreboard players operation #w sm.calc %= #2 sm.calc
execute if score #w sm.calc matches 1 run function secret_milestones:gen/clock_ring
scoreboard players operation #w sm.calc = @s sm.cgt
scoreboard players operation #w sm.calc %= #10 sm.calc
execute if score #w sm.calc matches 0 run playsound minecraft:block.note_block.hat block @a[distance=..48] ~ ~ ~ 0.8 0.6
execute if score #w sm.calc matches 5 run playsound minecraft:block.note_block.hat block @a[distance=..48] ~ ~ ~ 0.8 0.9
execute if score @s sm.cgt matches 1 run particle minecraft:reverse_portal ~ ~0.5 ~ 0.6 0.3 0.6 0.05 60 force @a[distance=..128]
