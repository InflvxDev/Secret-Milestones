# Interno: recompensa y aviso. Solo lo ve @s, para no revelar el secreto.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/control_gem
title @s times 10 80 20
title @s subtitle {text:"Control Gem",color:"#2BD96B"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Hiciste 20.000 trades, curaste 200 aldeanos zombi y mataste 1000 aldeanos. Recompensa: ",color:"gray"},{text:"Control Gem",color:"#2BD96B"},{text:". En la mano te da Héroe de la aldea V, y al soltarla repone el stock de los aldeanos cercanos.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 120 force @s
