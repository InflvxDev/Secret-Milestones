# Interno: {k, g}. @s minó una mena de deepslate.
# Con o sin Toque de seda cuenta. Las que alguien colocó no cuentan (ore_mark/check): así poner y romper
# la misma mena no sirve, y colocar menas de decoración no resta.
$scoreboard players operation #mined sm.calc = @s sm.dp.$(k)
$scoreboard players reset @s sm.dp.$(k)
$function secret_milestones:milestone/ore_mark/check {k:"$(k)"}
scoreboard players operation #mined sm.calc = #left sm.calc
execute if score #mined sm.calc matches ..0 run return 0
data modify storage secret_milestones:tmp deep set value {}
execute store result storage secret_milestones:tmp deep.id int 1 run scoreboard players get @s sm.id
$data modify storage secret_milestones:tmp deep.k set value "$(k)"
$data modify storage secret_milestones:tmp deep.g set value $(g)
function secret_milestones:milestone/deep_mine/add with storage secret_milestones:tmp deep
