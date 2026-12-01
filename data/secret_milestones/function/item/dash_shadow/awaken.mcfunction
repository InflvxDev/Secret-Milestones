# Interno: @s se puso los Dash Shadow (no los tenía desde hace 10 s). Su sombra se despega un instante.
execute at @s run playsound minecraft:entity.illusioner.mirror_move player @s ~ ~ ~ 0.5 1.4
execute at @s run particle minecraft:dust{color:[0.08,0.05,0.12],scale:1.4} ~ ~0.6 ~ 0.25 0.35 0.25 0 14
execute at @s run particle minecraft:smoke ~ ~0.5 ~ 0.2 0.3 0.2 0.01 6
