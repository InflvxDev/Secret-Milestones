# Interno: cada tick, en cada corcho clavado (@s es el marker que lo sostiene). Lo deja quieto en su lugar; si ya
# no está, es que se recogió el sedal, o que el juego lo cortó: el jugador cambió de ítem, se alejó más de 32
# bloques o pasó un minuto en el suelo (FishingHook.shouldStopFishing y su "life"). La caña no anota nada al
# recogerlo (minecraft.used solo sube al lanzar), así que si sigue con el Anzuelo en la mano, a 32 bloques o
# menos y antes del minuto, lo recogió: el gancho lo lleva hacia aquí (pull).
scoreboard players add @s sm.hage 1
scoreboard players set #b sm.calc 0
scoreboard players operation #own sm.calc = @s sm.id
execute as @a if score @s sm.id = #own sm.calc run tag @s add sm.abme
execute as @e[type=minecraft:fishing_bobber,tag=sm.gs,distance=..3] if score @s sm.id = #own sm.calc run function secret_milestones:item/abyss_hook/keep
tag @a[tag=sm.abme] remove sm.abme
execute if score #b sm.calc matches 1 run return 0
# Enganchó a un mob: se suelta
execute if score #b sm.calc matches 2 run return run kill @s
tag @s add sm.gnow
execute if score @s sm.hage matches ..1190 as @a[gamemode=!spectator,distance=..32] if score @s sm.id = #own sm.calc if function secret_milestones:item/abyss_hook/holding at @s run function secret_milestones:item/abyss_hook/pull
kill @s
