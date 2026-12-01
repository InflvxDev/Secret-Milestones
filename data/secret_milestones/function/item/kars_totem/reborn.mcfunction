# Interno: 12 ticks después de que el Kars Totem salvó a alguien (sm.kfx), el renacer.
execute as @a[tag=sm.kfx] at @s run playsound minecraft:block.respawn_anchor.charge player @a ~ ~ ~ 1 1.2
execute as @a[tag=sm.kfx] at @s run playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.8
execute as @a[tag=sm.kfx] at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.6 0.3 0.06 25
execute as @a[tag=sm.kfx] run title @s actionbar {text:"I am the Ultimate Life Form",color:"light_purple",italic:true}
tag @a remove sm.kfx
