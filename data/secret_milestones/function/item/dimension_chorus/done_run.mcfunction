# Interno: {id}
$data modify storage secret_milestones:tmp chd set from storage secret_milestones:chorus wait[{id:$(id)}]
execute if data storage secret_milestones:tmp chd{k:0b} run function secret_milestones:item/dimension_chorus/release with storage secret_milestones:tmp chd
$data remove storage secret_milestones:chorus wait[{id:$(id)}]
