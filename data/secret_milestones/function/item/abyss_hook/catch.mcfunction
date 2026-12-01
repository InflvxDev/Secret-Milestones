# Interno: recompensa del advancement abyss_catch. @s sacó un tesoro con el Anzuelo del Abismo (en cualquier agua).
# El tesoro sube del fondo: burbujas y runas del conducto en el corcho (aún existe en este momento), y un brillo grave.
advancement revoke @s only secret_milestones:abyss_catch
tag @s add sm.abme
execute as @e[type=minecraft:fishing_bobber,distance=..48] if function secret_milestones:item/abyss_hook/mine at @s run function secret_milestones:item/abyss_hook/surface
tag @s remove sm.abme
execute at @s run playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 0.8 0.7
