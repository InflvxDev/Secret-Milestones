# Interno: en el corcho (su posición es el centro de abajo; mide 0,25 de lado). 1 si toca un bloque sólido por
# algún lado: los 4 de los costados, abajo y arriba. Lo que no frena al corcho (aire, pasto, flores, antorchas,
# rieles...) está en tags/block/hook_pass.json.
execute positioned ~0.2 ~0.12 ~ unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
execute positioned ~-0.2 ~0.12 ~ unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
execute positioned ~ ~0.12 ~0.2 unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
execute positioned ~ ~0.12 ~-0.2 unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
execute positioned ~ ~-0.08 ~ unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
execute positioned ~ ~0.33 ~ unless block ~ ~ ~ #secret_milestones:hook_pass run return 1
return fail
