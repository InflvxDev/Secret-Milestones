# API para StatsCraft (tag #statscraft:ext/missing). Entrada: storage statscraft:ext req {num, p, id}.
# Deja en statscraft:ext missing {miss, missn, more} lo que le falta al jugador id (el que mandó link/values) en la
# parte p del hito num. Solo con la meta revelada, o siempre si la parte tiene always. Se pide por cada fila que se muestra, no por todos los jugadores.
data remove storage statscraft:ext missing
function secret_milestones:link/find with storage statscraft:ext req
execute unless data storage secret_milestones:tmp lp.miss run return 0
scoreboard players set #lrev sm.calc 0
function secret_milestones:link/me_reveal with storage secret_milestones:tmp lm
execute unless score #lrev sm.calc matches 1.. run return 0
data modify storage secret_milestones:tmp lr set value {id:0}
data modify storage secret_milestones:tmp lr.id set from storage statscraft:ext req.id
function secret_milestones:link/missing
data modify storage statscraft:ext missing set from storage secret_milestones:tmp lo
