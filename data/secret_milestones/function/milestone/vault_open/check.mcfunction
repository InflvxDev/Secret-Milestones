# Hito 4: abrir 100 bóvedas normales y 30 ominosas. @s ya llegó a las dos metas.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/vault_open/check_run with storage secret_milestones:tmp who
