# Interno: tmp ch {d, s} y el destino en #x #y #z. Fuerza el chunk del destino para que cargue (como hace un
# portal) y anota el viaje en storage secret_milestones:chorus wait. Casi siempre ya está cargado o carga al instante.
execute store result storage secret_milestones:tmp ch.x int 1 run scoreboard players get #x sm.calc
execute store result storage secret_milestones:tmp ch.y int 1 run scoreboard players get #y sm.calc
execute store result storage secret_milestones:tmp ch.z int 1 run scoreboard players get #z sm.calc
execute store result storage secret_milestones:tmp ch.id int 1 run scoreboard players get @s sm.id
function secret_milestones:item/dimension_chorus/start_run with storage secret_milestones:tmp ch
# La fruta hace efecto: partículas de portal y su zumbido
particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.6 25 normal @a
playsound minecraft:block.portal.trigger player @s ~ ~ ~ 0.3 2
function secret_milestones:item/dimension_chorus/try
