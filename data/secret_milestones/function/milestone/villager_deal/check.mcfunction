# Hito 16: 20.000 trades, 200 curas de aldeanos zombi y 1000 aldeanos matados. @s ya llegó a las tres metas.
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
function secret_milestones:milestone/villager_deal/check_run with storage secret_milestones:tmp who
