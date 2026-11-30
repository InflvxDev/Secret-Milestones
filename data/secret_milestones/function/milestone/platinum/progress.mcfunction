# Interno: {u, ...} (la fila del panel trae el UUID). Cuántos de los demás hitos obtuvo.
function secret_milestones:gen/platinum with storage secret_milestones:tmp row
execute store result storage secret_milestones:tmp row.v int 1 run scoreboard players get #n sm.calc
execute store result storage secret_milestones:tmp row.g int 1 run scoreboard players get #plat_goal sm.calc
function secret_milestones:milestone/platinum/progress_text with storage secret_milestones:tmp row
