# Interno: al cargar o desinstalar. Libera los chunks de los viajes que quedaron a medias (/reload, o el server
# se apagó mientras cargaba un destino).
execute unless data storage secret_milestones:chorus wait[0] run return run data modify storage secret_milestones:chorus wait set value []
data modify storage secret_milestones:tmp chd set from storage secret_milestones:chorus wait[0]
execute if data storage secret_milestones:tmp chd{k:0b} run function secret_milestones:item/dimension_chorus/release with storage secret_milestones:tmp chd
data remove storage secret_milestones:tmp chd
data remove storage secret_milestones:chorus wait[0]
function secret_milestones:item/dimension_chorus/cleanup
