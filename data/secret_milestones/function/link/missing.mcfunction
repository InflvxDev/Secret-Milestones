# Interno: lo que le falta al jugador tmp lr {id} en la parte tmp lp -> tmp lo {miss, missn, more} (vacío si nada)
#   miss: textos separados por comas (hasta 30, para que la lista quepa en la pantalla, o lo que diga max en la parte)
#   missn: cuántos faltan en total; more: cuántos no entraron en miss (solo si hay)
data modify storage secret_milestones:tmp lo set value {}
data modify storage secret_milestones:tmp lx set value []
data modify storage secret_milestones:tmp lr.miss set from storage secret_milestones:tmp lp.miss
function secret_milestones:link/missing_run with storage secret_milestones:tmp lr
execute unless data storage secret_milestones:tmp lx[0] run return 0
execute store result storage secret_milestones:tmp lo.missn int 1 run data get storage secret_milestones:tmp lx
data modify storage secret_milestones:tmp lo.miss set value []
scoreboard players set #lx sm.calc 30
execute if data storage secret_milestones:tmp lp.max store result score #lx sm.calc run data get storage secret_milestones:tmp lp.max
function secret_milestones:link/missing_loop
execute if data storage secret_milestones:tmp lx[0] store result storage secret_milestones:tmp lo.more int 1 run data get storage secret_milestones:tmp lx
# Nadie lo completó todavía: la cantidad delataría la meta
execute if score #lrev sm.calc matches 2 run data modify storage secret_milestones:tmp lo.missn set value "???"
