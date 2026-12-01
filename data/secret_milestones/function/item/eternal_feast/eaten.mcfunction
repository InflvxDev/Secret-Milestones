# Interno: cada vez que @s termina de comer el Eternal Feast (lo llama gen/feast_refill, al tick siguiente).
# Probabilidad de #feast_boost milésimas (en load) de una bendición: un efecto bueno al azar, más fuerte que
# cualquier poción o ítem de vanilla, por 1 minuto.
# Al volver a llenarse: un tintineo suave y chispas en el plato (el eructo de vanilla ya marca que comió)
execute at @s run playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.6 1.6
execute at @s anchored eyes positioned ^ ^-0.5 ^0.5 run particle minecraft:wax_on ~ ~ ~ 0.2 0.15 0.2 0 5
execute store result score #r sm.calc run random value 0..999
execute if score #r sm.calc < #feast_boost sm.calc run function secret_milestones:item/eternal_feast/boost
