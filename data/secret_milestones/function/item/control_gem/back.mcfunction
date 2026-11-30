# Interno: devuelve a @s las #n Control Gem que soltó, una por vez.
function secret_milestones:reward/control_gem
scoreboard players remove #n sm.calc 1
execute if score #n sm.calc matches 1.. run function secret_milestones:item/control_gem/back
