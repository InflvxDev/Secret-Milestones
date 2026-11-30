# Interno: @s todavía está en recarga. Cuánto falta, en minutos y segundos.
scoreboard players operation #s sm.calc = @s sm.mkcd
scoreboard players operation #s sm.calc -= #now sm.calc
scoreboard players operation #s sm.calc /= #20 sm.calc
scoreboard players operation #m sm.calc = #s sm.calc
scoreboard players operation #m sm.calc /= #60 sm.calc
scoreboard players operation #s sm.calc %= #60 sm.calc
title @s actionbar [{text:"TheMasterKey se recarga: ",color:"#4FD8C8"},{score:{name:"#m",objective:"sm.calc"},color:"white"},{text:" min ",color:"white"},{score:{name:"#s",objective:"sm.calc"},color:"white"},{text:" s",color:"white"}]
playsound minecraft:block.vault.insert_item_fail block @s ~ ~ ~ 1 1
