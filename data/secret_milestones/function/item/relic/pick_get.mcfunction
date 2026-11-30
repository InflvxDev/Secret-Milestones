# Interno: {i, u}. Busca el hito i (desde 0)
$execute unless data storage secret_milestones:db milestones[$(i)] run return 0
$data modify storage secret_milestones:tmp m set from storage secret_milestones:db milestones[$(i)]
execute if data storage secret_milestones:tmp m{id:"platinum"} run return 0
data modify storage secret_milestones:tmp m.u set from storage secret_milestones:tmp rp.u
function secret_milestones:item/relic/pick_run with storage secret_milestones:tmp m
