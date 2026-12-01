# Interno: @s sacó el Debris Finder (no lo tenía en la mano desde hace 10 s). Se enciende como un ancla de reaparición.
execute at @s run playsound minecraft:block.respawn_anchor.charge player @s ~ ~ ~ 0.4 1.4
execute at @s anchored eyes positioned ^-0.4 ^-0.5 ^0.5 run particle minecraft:small_flame ~ ~ ~ 0.1 0.15 0.1 0.01 6
