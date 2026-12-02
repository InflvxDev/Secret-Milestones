# Interno: @s es el corcho clavado, en el marker que lo sostiene. Se queda quieto: en el aire (en una pared o el
# techo) el juego le resta 0,03 de gravedad cada tick, así que se le da 0,03 hacia arriba; en el suelo no hay
# gravedad. Si se movió (un pistón, una explosión) vuelve a su lugar.
# Si enganchó a un mob que pasó, se suelta y sigue como en vanilla.
execute at @s if function secret_milestones:item/abyss_hook/hooked run return run function secret_milestones:item/abyss_hook/unstick
scoreboard players set #b sm.calc 1
execute if entity @s[nbt={OnGround:1b}] run data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute unless entity @s[nbt={OnGround:1b}] run data modify entity @s Motion set value [0.0d,0.03d,0.0d]
execute unless entity @s[distance=..0.05] run tp @s ~ ~ ~
