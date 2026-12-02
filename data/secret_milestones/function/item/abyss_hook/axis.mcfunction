# Interno: {a, d}. Como el jugador, en sus pies. Lleva el marker sm.gf a d (10 bloques en el eje a de su cámara) y
# guarda ese eje en milésimas: #<a>x, #<a>y, #<a>z.
$execute rotated as @s run tp @e[type=minecraft:marker,tag=sm.gf,limit=1] $(d)
$execute store result score #$(a)x sm.calc run data get entity @e[type=minecraft:marker,tag=sm.gf,limit=1] Pos[0] 100
$execute store result score #$(a)y sm.calc run data get entity @e[type=minecraft:marker,tag=sm.gf,limit=1] Pos[1] 100
$execute store result score #$(a)z sm.calc run data get entity @e[type=minecraft:marker,tag=sm.gf,limit=1] Pos[2] 100
$scoreboard players operation #$(a)x sm.calc -= #px sm.calc
$scoreboard players operation #$(a)y sm.calc -= #py sm.calc
$scoreboard players operation #$(a)z sm.calc -= #pz sm.calc
