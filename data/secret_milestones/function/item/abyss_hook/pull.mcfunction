# Interno: @s recogió el sedal con el corcho clavado en el marker sm.gnow. El gancho lo empuja hacia ahí de una
# vez (no tira de forma continua): con más fuerza cuanto más lejos, un poco hacia arriba, hasta 3 bloques por tick.
# Todo en centésimas de bloque. Más allá de 20 millones de bloques (camino a las Farlands) no hace nada.
execute store result score #px sm.calc run data get entity @s Pos[0]
execute store result score #pz sm.calc run data get entity @s Pos[2]
execute unless score #px sm.calc matches -20000000..20000000 run return 0
execute unless score #pz sm.calc matches -20000000..20000000 run return 0
# Hacia dónde: del pecho del jugador al corcho
execute store result score #px sm.calc run data get entity @s Pos[0] 100
execute store result score #py sm.calc run data get entity @s Pos[1] 100
execute store result score #pz sm.calc run data get entity @s Pos[2] 100
execute store result score #wx sm.calc run data get entity @n[type=minecraft:marker,tag=sm.gnow] Pos[0] 100
execute store result score #wy sm.calc run data get entity @n[type=minecraft:marker,tag=sm.gnow] Pos[1] 100
execute store result score #wz sm.calc run data get entity @n[type=minecraft:marker,tag=sm.gnow] Pos[2] 100
scoreboard players operation #wx sm.calc -= #px sm.calc
scoreboard players operation #wy sm.calc -= #py sm.calc
scoreboard players remove #wy sm.calc 100
scoreboard players operation #wz sm.calc -= #pz sm.calc
# Velocidad: 0,11 por bloque de distancia (con el roce del aire llega más o menos hasta el corcho) y 0,3 hacia arriba
scoreboard players operation #wx sm.calc *= #11 sm.calc
scoreboard players operation #wy sm.calc *= #11 sm.calc
scoreboard players operation #wz sm.calc *= #11 sm.calc
scoreboard players operation #wx sm.calc /= #100 sm.calc
scoreboard players operation #wy sm.calc /= #100 sm.calc
scoreboard players operation #wz sm.calc /= #100 sm.calc
scoreboard players add #wy sm.calc 30
function secret_milestones:item/abyss_hook/clamp
# Los ejes de la cámara de @s (izquierda, arriba, adelante), en milésimas: un marker a 10 bloques en cada uno
execute summon minecraft:marker run tag @s add sm.gf
function secret_milestones:item/abyss_hook/axis {a:"x",d:"^10 ^ ^"}
function secret_milestones:item/abyss_hook/axis {a:"y",d:"^ ^10 ^"}
function secret_milestones:item/abyss_hook/axis {a:"z",d:"^ ^ ^10"}
kill @e[type=minecraft:marker,tag=sm.gf]
# El empuje en esos ejes: el producto escalar con cada uno
function secret_milestones:item/abyss_hook/dot {a:"x"}
function secret_milestones:item/abyss_hook/dot {a:"y"}
function secret_milestones:item/abyss_hook/dot {a:"z"}
# Lo da el encantamiento secret_milestones:grapple de la caña, en este tick o el siguiente (gen/grapple_bits)
function secret_milestones:gen/grapple_bits
scoreboard players set @s sm.gp 3
playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.6 1.5
playsound minecraft:entity.fishing_bobber.retrieve player @a ~ ~ ~ 1 0.7
particle minecraft:cloud ~ ~0.2 ~ 0.3 0.1 0.3 0.03 10
particle minecraft:bubble_pop ~ ~1 ~ 0.3 0.4 0.3 0.05 15
