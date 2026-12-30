# Interno: pasa lx[0] a miss y sigue (recursivo), hasta #lx lugares
data modify storage secret_milestones:tmp lo.miss append from storage secret_milestones:tmp lx[0]
data remove storage secret_milestones:tmp lx[0]
scoreboard players remove #lx sm.calc 1
execute unless data storage secret_milestones:tmp lx[0] run return 0
execute if score #lx sm.calc matches ..0 run return 0
data modify storage secret_milestones:tmp lo.miss append value {text:", "}
function secret_milestones:link/missing_loop
