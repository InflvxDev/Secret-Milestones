# Interno: {id, c, k}. Cada lugar cuenta una sola vez.
$execute if data storage secret_milestones:explore p$(id).$(c).$(k) run return 0
$data modify storage secret_milestones:explore p$(id).$(c).$(k) set value 1b
$function secret_milestones:milestone/explore_all/sum {id:$(id)}
scoreboard players operation @s sm.exp = #s sm.calc
