# Interno: @s todavía está en recarga. Cuánto falta, en minutos y segundos.
scoreboard players operation #s sm.calc = @s sm.cgcd
scoreboard players operation #s sm.calc -= #now sm.calc
scoreboard players operation #s sm.calc /= #20 sm.calc
scoreboard players operation #m sm.calc = #s sm.calc
scoreboard players operation #m sm.calc /= #60 sm.calc
scoreboard players operation #s sm.calc %= #60 sm.calc
title @s actionbar [{text:"Control Gem se recarga: ",color:"#2BD96B"},{score:{name:"#m",objective:"sm.calc"},color:"white"},{text:" min ",color:"white"},{score:{name:"#s",objective:"sm.calc"},color:"white"},{text:" s",color:"white"}]
execute at @s run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1
