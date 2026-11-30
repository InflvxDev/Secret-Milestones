# Interno: {id, k}. Anota la forma: cada una cuenta una sola vez.
$data modify storage secret_milestones:deaths p$(id).$(k) set value 1b
function secret_milestones:milestone/death_all/restore with storage secret_milestones:tmp death
