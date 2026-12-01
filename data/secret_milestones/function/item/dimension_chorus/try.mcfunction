# Interno: cada tick mientras @s espera su viaje (sm.chw), y una vez al comer. Si el destino ya cargó, busca
# dónde aterrizar y lo lleva; si no, sigue esperando hasta que sm.chw llegue a 0.
scoreboard players remove @s sm.chw 1
# Muerto no viaja
execute if data entity @s {Health:0.0f} run return run function secret_milestones:item/dimension_chorus/done
data modify storage secret_milestones:tmp ch set value {}
execute store result storage secret_milestones:tmp ch.id int 1 run scoreboard players get @s sm.id
function secret_milestones:item/dimension_chorus/get with storage secret_milestones:tmp ch
execute unless data storage secret_milestones:tmp ch.d run return run scoreboard players set @s sm.chw 0
function secret_milestones:item/dimension_chorus/try_run with storage secret_milestones:tmp ch
