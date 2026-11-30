# Interno: {d, x, y, z, kx, ky, kz, b}. Anota la primera que no estuviera anotada.
$execute if data storage secret_milestones:ore_marks "$(d)"."$(kx),$(ky),$(kz)"[{x:$(x),y:$(y),z:$(z)}] run return 0
$data modify storage secret_milestones:ore_marks "$(d)"."$(kx),$(ky),$(kz)" append value {x:$(x),y:$(y),z:$(z),b:"$(b)"}
scoreboard players set #found sm.calc 1
