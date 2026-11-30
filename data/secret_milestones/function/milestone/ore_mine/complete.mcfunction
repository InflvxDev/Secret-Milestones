# Interno: recompensa y aviso. Solo lo ve @s, para no revelar el secreto.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/forge_pick
title @s times 10 80 20
title @s subtitle {text:"Forge Pick",color:"#FF7A1A"}
title @s title {text:"¡Hito secreto!",color:"gold",bold:true}
tellraw @s [{text:""},{text:"¡Hito secreto descubierto! ",color:"gold",bold:true},{text:"Minaste todas las menas de la superficie. Recompensa: ",color:"gray"},{text:"Forge Pick",color:"#FF7A1A"},{text:". Funde al minar: el hierro, el oro y el cobre salen como lingotes.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.4 120 force @s
