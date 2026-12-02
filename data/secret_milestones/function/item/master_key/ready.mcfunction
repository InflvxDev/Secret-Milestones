# Interno: una vez por segundo, si terminó la recarga de TheMasterKey de @s. Avisa solo si la lleva encima.
scoreboard players set @s sm.mkcd 0
function secret_milestones:gen/cd/master_key_off
execute unless function secret_milestones:gen/reward_has/master_key run return 0
title @s actionbar {text:"TheMasterKey está lista",color:"#4FD8C8"}
execute at @s run playsound minecraft:block.vault.activate player @s ~ ~ ~ 0.5 1.4
