# Interno: @s es un aldeano. Un trade guarda "uses" solo si se usó alguna vez (0 no se guarda), así que
# borrarlo lo deja como recién repuesto. Sin ningún "uses" no tiene nada que reponer.
execute unless data entity @s Offers.Recipes[].uses run return 0
data remove entity @s Offers.Recipes[].uses
scoreboard players add #r sm.calc 1
particle minecraft:happy_villager ~ ~1.2 ~ 0.3 0.4 0.3 0 12
