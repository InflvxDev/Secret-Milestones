# Panel de admin: /function secret_milestones:menu (requiere OP)
# Marca a @s como admin por 2 minutos desde el último botón: así los botones del panel
# pueden usar /trigger sm.admin (sin la pantalla de "Confirm Command Execution").
execute unless function secret_milestones:admin/grant run return fail
# Abrir el panel requiere OP: desde ahora @s puede tener objetos de hitos que no obtuvo (ver gen/guard)
tag @s add sm.op
data remove storage secret_milestones:tmp status
scoreboard players set #p sm.calc 0
function secret_milestones:admin/main
