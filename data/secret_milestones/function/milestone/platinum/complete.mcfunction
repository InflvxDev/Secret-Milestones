# Interno: recompensa y aviso a @s. El aviso a todo el servidor está en check_run.
# También lo usa "Probar hito" del panel, por eso aquí no se marca como obtenido.
function secret_milestones:reward/platinum_relic
title @s times 10 100 20
title @s subtitle {text:"Relicario de Platino",color:"#E5E4E2"}
title @s title {text:"¡Hito de Platino!",color:"#E5E4E2",bold:true}
tellraw @s [{text:""},{text:"¡Hito de Platino! ",color:"#E5E4E2",bold:true},{text:"Completaste todos los hitos secretos. Recompensa: ",color:"gray"},{text:"Relicario de Platino",color:"#E5E4E2"},{text:". Clic derecho: recupera una vez cada recompensa de hito que hayas perdido.",color:"gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.2
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.5 200 force @s
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 1 0.6 0.05 80 force @s
