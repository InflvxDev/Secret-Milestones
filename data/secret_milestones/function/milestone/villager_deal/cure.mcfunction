# Interno: recompensa del advancement villager_cure. @s curó un aldeano zombi (le dio la manzana de oro).
advancement revoke @s only secret_milestones:villager_cure
execute if entity @s[gamemode=creative] run return 0
scoreboard players set #n sm.calc 1
data modify storage secret_milestones:tmp who set value {k:"c"}
execute store result storage secret_milestones:tmp who.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/villager_deal/add with storage secret_milestones:tmp who
