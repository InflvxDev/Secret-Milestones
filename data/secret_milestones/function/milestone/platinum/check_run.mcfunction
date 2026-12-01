# Interno: {u}. Cuenta haber obtenido los demás hitos (gen/platinum, sale de milestone/registry): perder una
# recompensa no lo quita, y las de "Obtener recompensa" del panel no cuentan.
$execute if data storage secret_milestones:claimed platinum[{u:$(u)}] run return 0
function secret_milestones:gen/platinum with storage secret_milestones:tmp who
execute if score #n sm.calc < #plat_goal sm.calc run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#E5E4E2"}
$data modify storage secret_milestones:claimed platinum append value {u:$(u)}
function secret_milestones:milestone/platinum/complete
# El único hito que se anuncia a todo el servidor (aquí y no en complete: "Probar hito" del panel no lo anuncia)
tellraw @a [{text:"",color:"gray"},{text:"✦ ",color:"#E5E4E2"},{selector:"@s",color:"white",bold:true},{text:" completó "},{text:"todos los hitos secretos",color:"#E5E4E2",bold:true},{text:" y consiguió el "},{text:"Hito de Platino",color:"#E5E4E2",bold:true},{text:" ✦",color:"#E5E4E2"}]
# Los demás también lo oyen (@s ya lo oyó en complete)
tag @s add sm.plme
execute as @a[tag=!sm.plme] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 0.8
tag @s remove sm.plme
