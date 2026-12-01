# Interno: {id}. @s acaba de completar el hito id (lo llama milestone/<id>/complete, también "Probar hito" del panel).
# Empieza su ceremonia de 3 segundos: el tema (color, partícula y sonido del registry, fx) se guarda por jugador
# en storage secret_milestones:cer y ceremony/tick la avanza (sm.cer = tick de la ceremonia, 0 = ninguna).
#   1-19  preparación: anillos de su color que se cierran en espiral y suben, y un sonido que crece
#   20    revelación: título y chat (milestone/<id>/announce), fanfarria, estallido y lo propio del hito
#   21-60 cierre: chispas de su color y dos tintineos
# Todo lo ve y lo oye solo @s, para no revelar el secreto.
data modify storage secret_milestones:tmp cs set value {}
$data modify storage secret_milestones:tmp cs set from storage secret_milestones:db milestones[{id:"$(id)"}].fx
$data modify storage secret_milestones:tmp cs.id set value "$(id)"
data modify storage secret_milestones:tmp cs.u set from entity @s UUID
function secret_milestones:ceremony/start_run with storage secret_milestones:tmp cs
data remove storage secret_milestones:tmp cs
scoreboard players set @s sm.cer 1
