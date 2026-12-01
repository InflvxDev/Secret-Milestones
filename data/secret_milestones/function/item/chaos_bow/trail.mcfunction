# Interno: cada tick, en cada flecha del Españita Chaos Bow. Una estela morada (el color del caos) mientras vuela;
# al clavarse se apaga para siempre.
execute unless predicate secret_milestones:moving run return run tag @s remove sm.carrow
particle minecraft:dust{color:[0.55,0.15,0.75],scale:0.9} ~ ~ ~ 0 0 0 0 1
particle minecraft:witch ~ ~ ~ 0 0 0 0 1
