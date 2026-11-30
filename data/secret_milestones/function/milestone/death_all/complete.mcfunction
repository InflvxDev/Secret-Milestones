# Interno: recompensa y aviso. Solo lo ve @s, para no revelar el secreto.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/return_by_death
title @s times 10 80 20
title @s subtitle {text:"Return by Death",color:"#9B59D0"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Moriste de todas las formas posibles. Recompensa: ",color:"gray"},{text:"Return by Death",color:"#9B59D0"},{text:". Suéltala para volver a donde moriste, una vez por muerte. No se pierde al morir.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 120 force @s
