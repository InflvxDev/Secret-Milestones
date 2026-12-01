# Interno: termina el viaje de @s (aterrizó, falló, murió o se desconectó): libera el chunk del destino si lo
# forzó este viaje, y lo borra de la lista.
scoreboard players set @s sm.chw 0
data modify storage secret_milestones:tmp chd set value {}
execute store result storage secret_milestones:tmp chd.id int 1 run scoreboard players get @s sm.id
function secret_milestones:item/dimension_chorus/done_run with storage secret_milestones:tmp chd
data remove storage secret_milestones:tmp chd
