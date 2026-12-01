# GENERADO por tools/generate.py: no editar a mano
# Interno: una vez por segundo, como un jugador en survival o aventura y en su posición.
data modify storage secret_milestones:tmp ex set value {}
execute store result storage secret_milestones:tmp ex.id int 1 run scoreboard players get @s sm.id
execute if dimension minecraft:overworld run return run function secret_milestones:gen/explore_overworld
execute if dimension minecraft:the_nether run return run function secret_milestones:gen/explore_the_nether
execute if dimension minecraft:the_end run return run function secret_milestones:gen/explore_the_end
