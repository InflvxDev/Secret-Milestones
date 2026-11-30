# Interno: recompensa y aviso. Solo lo ve @s, para no revelar el secreto.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/cleptokey
title @s times 10 80 20
title @s subtitle {text:"CleptoKey",color:"#C8963E"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Abriste 500 cofres de botín. Recompensa: ",color:"gray"},{text:"CleptoKey",color:"#C8963E"},{text:". En la segunda mano, los cofres que nadie había abierto te dan el doble de botín.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 120 force @s
