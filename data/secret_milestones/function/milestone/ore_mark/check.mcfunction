# Interno: {k}. @s minó #mined menas k. Deja en #left las naturales: si cerca falta una mena k de las
# anotadas como colocadas, es la que acaba de minar y no cuenta. La anotada que sigue en su sitio no le
# quita nada a quien mina al lado. Con o sin Toque de seda, igual.
scoreboard players operation #left sm.calc = #mined sm.calc
data modify storage secret_milestones:tmp zone set value {}
$data modify storage secret_milestones:tmp zone.k set value "$(k)"
data modify storage secret_milestones:tmp pos set from entity @s Pos
data modify storage secret_milestones:tmp zone.d set from entity @s Dimension
execute store result score #px sm.calc run data get storage secret_milestones:tmp pos[0] 0.0625
execute store result score #py sm.calc run data get storage secret_milestones:tmp pos[1] 0.0625
execute store result score #pz sm.calc run data get storage secret_milestones:tmp pos[2] 0.0625
function secret_milestones:gen/ore_around
