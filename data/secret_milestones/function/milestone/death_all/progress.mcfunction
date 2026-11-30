# Interno: {id}. Fila del panel: formas de morir que lleva, sobre el total.
function secret_milestones:milestone/death_all/shown with storage secret_milestones:tmp row
execute store result storage secret_milestones:tmp row.c int 1 run scoreboard players get #c sm.calc
execute store result storage secret_milestones:tmp row.g int 1 run scoreboard players get #death_total sm.calc
function secret_milestones:milestone/death_all/progress_text with storage secret_milestones:tmp row
