# Interno: {t}. @s abrió un cofre de botín sin abrir con la CleptoKey en la segunda mano:
# se vuelve a tirar la tabla de botín de ese cofre y lo que sale va directo al inventario (lo que no entra cae a sus pies).
$loot give @s loot minecraft:$(t)
execute at @s run playsound minecraft:block.vault.eject_item player @s ~ ~ ~ 1 1.2
title @s actionbar {text:"CleptoKey: doble botín",color:"#C8963E"}
