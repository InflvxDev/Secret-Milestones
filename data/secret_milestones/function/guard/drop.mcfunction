# Interno: {s}. Saca de @s lo que hay en el espacio s y lo deja caer delante (tal cual: encantamientos, nombre...).
# Tarda 5 s en poder recogerse, así no vuelve a entrar al instante si sigue parado encima.
execute at @s run summon minecraft:item ~ ~1.2 ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:100s,Tags:["sm.ej"],Motion:[0.0d,0.2d,0.0d]}
$item replace entity @e[type=minecraft:item,tag=sm.ej,limit=1] contents from entity @s $(s)
$item replace entity @s $(s) with minecraft:air
tag @e[type=minecraft:item,tag=sm.ej] remove sm.ej
