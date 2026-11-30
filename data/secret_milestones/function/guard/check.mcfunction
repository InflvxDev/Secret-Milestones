# Interno: {m, p}. @s tiene encima la recompensa del hito m (p = cómo se reconoce). Si no obtuvo ese hito, sale
# de su inventario: así no sirve que otro jugador se la pase, ni recogerla del suelo o sacarla de un cofre.
$data modify storage secret_milestones:tmp g set value {m:"$(m)",p:'$(p)'}
data modify storage secret_milestones:tmp g.u set from entity @s UUID
function secret_milestones:guard/check_run with storage secret_milestones:tmp g
