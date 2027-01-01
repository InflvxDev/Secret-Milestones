# Interno: una sola vez por jugador. Al principio el hito solo contaba stone: suma lo que @s ya había minado de las
# demás piedras, que Minecraft guarda en sus estadísticas. Sin cupo: no se sabe dónde las minó.
scoreboard players set @s sm.old 1
scoreboard players set #sum sm.calc 0
function secret_milestones:gen/stone_old
data modify storage secret_milestones:tmp old set value {}
execute store result storage secret_milestones:tmp old.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/stone_1m/old_run with storage secret_milestones:tmp old
data remove storage secret_milestones:tmp old
