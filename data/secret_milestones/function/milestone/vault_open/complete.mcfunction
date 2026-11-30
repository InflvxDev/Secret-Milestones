# Interno: recompensa y aviso. Solo lo ve @s, para no revelar el secreto.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/master_key
title @s times 10 80 20
title @s subtitle {text:"TheMasterKey",color:"#4FD8C8"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Abriste 100 bóvedas normales y 30 ominosas. Recompensa: ",color:"gray"},{text:"TheMasterKey",color:"#4FD8C8"},{text:". Abre cualquier bóveda, normal u ominosa, aunque ya la hayas abierto, y nunca se gasta.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 120 force @s
