# Interno: {d, kx, ky, kz}
$execute store result score #n sm.calc run data get storage secret_milestones:ore_orphans "$(d)"."$(kx),$(ky),$(kz)"
execute if score #n sm.calc matches 1.. run function secret_milestones:milestone/ore_mark/orphan_take with storage secret_milestones:tmp near
data remove storage secret_milestones:tmp marks
$data modify storage secret_milestones:tmp marks set from storage secret_milestones:ore_marks "$(d)"."$(kx),$(ky),$(kz)"
execute if score #left sm.calc matches 1.. if data storage secret_milestones:tmp marks[0] run function secret_milestones:milestone/ore_mark/scan_loop
