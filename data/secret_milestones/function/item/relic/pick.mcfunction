# Interno: @s eligió un hito en el Relicario (/trigger sm.relic set n, n = posición en milestone/registry).
# El trigger se cierra aquí: hay que volver a abrir el Relicario para elegir otro.
scoreboard players operation #r sm.calc = @s sm.relic
scoreboard players reset @s sm.relic
# Tiene que tener el Relicario encima
execute unless function secret_milestones:gen/reward_has/platinum_relic run return 0
scoreboard players remove #r sm.calc 1
data modify storage secret_milestones:tmp rp set value {}
execute store result storage secret_milestones:tmp rp.i int 1 run scoreboard players get #r sm.calc
data modify storage secret_milestones:tmp rp.u set from entity @s UUID
function secret_milestones:item/relic/pick_get with storage secret_milestones:tmp rp
