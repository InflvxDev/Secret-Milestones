# Interno: una vez por segundo, si terminó la recarga de la Control Gem de @s. Avisa solo si la lleva encima.
scoreboard players set @s sm.cgcd 0
function secret_milestones:gen/cd/control_gem_off
execute unless function secret_milestones:gen/reward_has/control_gem run return 0
title @s actionbar {text:"Control Gem está lista",color:"#2BD96B"}
execute at @s run playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 1 1.2
