# Interno: como un Return by Death tirado (al soltarlo o al morir). Lo suma a #n y lo borra.
execute store result score #a sm.calc run data get entity @s Item.count
scoreboard players operation #n sm.calc += #a sm.calc
kill @s
