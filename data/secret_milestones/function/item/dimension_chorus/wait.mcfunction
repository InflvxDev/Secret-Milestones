# Interno: @s hizo clic derecho con la fruta recargando (advancement chorus_wait). Mientras mantiene el clic llega
# cada tick: solo suena al empezar, el aviso se renueva. Si la recarga ya terminó (la sacó de un cofre), la arregla.
advancement revoke @s only secret_milestones:chorus_wait
execute store result score #cnow sm.calc run time query gametime
execute unless score @s sm.chcd > #cnow sm.calc run return run function secret_milestones:item/dimension_chorus/ready
scoreboard players operation #s sm.calc = @s sm.chcd
scoreboard players operation #s sm.calc -= #cnow sm.calc
scoreboard players add #s sm.calc 19
scoreboard players operation #s sm.calc /= #20 sm.calc
title @s actionbar [{text:"La fruta se recarga: ",color:"#C77DFF"},{score:{name:"#s",objective:"sm.calc"},color:"white"},{text:" s",color:"white"}]
execute unless score @s sm.chuse matches 1.. at @s run playsound minecraft:block.respawn_anchor.deplete player @s ~ ~ ~ 0.4 1.6
scoreboard players set @s sm.chuse 5
