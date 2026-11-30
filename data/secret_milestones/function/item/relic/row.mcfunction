# Interno: {i, n}. El hito i (desde 0); n = i + 1 es el valor del botón
$data modify storage secret_milestones:tmp m set from storage secret_milestones:db milestones[$(i)]
execute if data storage secret_milestones:tmp m{id:"platinum"} run return 0
data modify storage secret_milestones:tmp m.u set from storage secret_milestones:tmp who.u
$data modify storage secret_milestones:tmp m.n set value $(n)
function secret_milestones:item/relic/row_run with storage secret_milestones:tmp m
