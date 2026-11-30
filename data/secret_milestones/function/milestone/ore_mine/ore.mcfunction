# Interno: {k, g}. @s minó una mena de piedra (las de deepslate son del hito 18).
# Con o sin Toque de seda cuenta. Las que alguien colocó no cuentan (ore_mark/check): así poner y romper
# la misma mena no sirve, y colocar menas de decoración no resta.
$scoreboard players operation #mined sm.calc = @s sm.or.$(k)
$scoreboard players reset @s sm.or.$(k)
$function secret_milestones:milestone/ore_mark/check {k:"$(k)"}
scoreboard players operation #mined sm.calc = #left sm.calc
execute if score #mined sm.calc matches ..0 run return 0
data modify storage secret_milestones:tmp ore set value {}
execute store result storage secret_milestones:tmp ore.id int 1 run scoreboard players get @s sm.id
$data modify storage secret_milestones:tmp ore.k set value "$(k)"
$data modify storage secret_milestones:tmp ore.g set value $(g)
function secret_milestones:milestone/ore_mine/add with storage secret_milestones:tmp ore
