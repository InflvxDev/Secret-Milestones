# Interno: {t}. @s abrió un cofre de botín sin abrir con la CleptoKey en la segunda mano:
# se vuelve a tirar la tabla de botín de ese cofre y lo que sale va directo al inventario (lo que no entra cae a sus pies).
$loot give @s loot minecraft:$(t)
# Solo lo oye @s (es un robo): el botín extra cae al bolsillo con un tintineo. La pantalla del cofre tapa el mundo,
# así que el peso va en el sonido; las chispas doradas se ven al cerrarlo.
execute at @s run playsound minecraft:block.vault.eject_item player @s ~ ~ ~ 1 1.2
execute at @s run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 1 0.8
execute at @s run playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 1 1.5
execute at @s anchored eyes positioned ^ ^-0.4 ^0.5 run particle minecraft:wax_on ~ ~ ~ 0.3 0.2 0.3 0 8 normal @s
title @s actionbar {text:"CleptoKey: doble botín",color:"#C8963E"}
