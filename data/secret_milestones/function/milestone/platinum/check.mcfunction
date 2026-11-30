# Hito 23: obtener todos los demás hitos. Se revisa cada segundo para todos.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/platinum/check_run with storage secret_milestones:tmp who
