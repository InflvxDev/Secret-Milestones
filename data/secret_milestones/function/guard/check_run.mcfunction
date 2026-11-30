# Interno: tmp g {m, p, u}
$execute if data storage secret_milestones:claimed $(m)[{u:$(u)}] run return 0
function secret_milestones:gen/guard_eject with storage secret_milestones:tmp g
title @s actionbar {text:"Ese objeto es de un hito secreto que todavía no conseguiste",color:"red"}
execute at @s run playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 0.5
