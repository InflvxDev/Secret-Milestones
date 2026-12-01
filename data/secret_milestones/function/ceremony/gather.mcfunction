# Interno: {r, y, a}. Un anillo de la preparación (el color sale de tmp c) y el portal que se junta en @s
$data modify storage secret_milestones:tmp c.r set value $(r)
$data modify storage secret_milestones:tmp c.y set value $(y)
$data modify storage secret_milestones:tmp c.a set value $(a)
function secret_milestones:ceremony/ring with storage secret_milestones:tmp c
particle minecraft:portal ~ ~1 ~ 0.8 0.6 0.8 1 12 force @s
