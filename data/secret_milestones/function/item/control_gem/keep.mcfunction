# Interno: como una Control Gem tirada. La suma a #n y la borra.
execute store result score #a sm.calc run data get entity @s Item.count
scoreboard players operation #n sm.calc += #a sm.calc
kill @s
