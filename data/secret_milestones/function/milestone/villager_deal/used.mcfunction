# Interno: {k}. Estadística de @s desde el último tick: k = t (trades con aldeanos, cada vez que saca el
# resultado de un trade) o k (aldeanos matados). Las curas llegan por milestone/villager_deal/cure.
$scoreboard players operation #n sm.calc = @s sm.vt.$(k)
$scoreboard players reset @s sm.vt.$(k)
execute if entity @s[gamemode=creative] run return 0
data modify storage secret_milestones:tmp who set value {}
$data modify storage secret_milestones:tmp who.k set value "$(k)"
execute store result storage secret_milestones:tmp who.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/villager_deal/add with storage secret_milestones:tmp who
