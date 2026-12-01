# Interno: terminó la recarga de la Fruta Interdimensional de @s: vuelve a poder comerse. Avisa solo si la lleva encima.
scoreboard players set @s sm.chcd 0
function secret_milestones:gen/chorus_ready
execute unless function secret_milestones:gen/reward_has/dimension_chorus run return 0
execute at @s run playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.5 1.8
