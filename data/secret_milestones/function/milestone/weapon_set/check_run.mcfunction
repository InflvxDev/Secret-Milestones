# Interno: {u}. Cuenta haber obtenido los 3 hitos de armas, no tenerlas encima:
# perder una no lo quita, y las de "Obtener recompensa" del panel no cuentan.
# Arco (hito 5), espada (hito 20) y mazo (hito 13).
$execute if data storage secret_milestones:claimed weapon_set[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed bow_all[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed armor_set[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed tool_set[{u:$(u)}] run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#4D8CFF"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed weapon_set[0] run function secret_milestones:link/reveal {id:"weapon_set"}
$data modify storage secret_milestones:claimed weapon_set append value {u:$(u)}
function secret_milestones:milestone/weapon_set/complete
