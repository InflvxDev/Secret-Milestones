# Interno: {u}
$execute if data storage secret_milestones:claimed movement[{u:$(u)}] run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"dark_gray"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed movement[0] run function secret_milestones:link/reveal {id:"movement"}
$data modify storage secret_milestones:claimed movement append value {u:$(u)}
function secret_milestones:milestone/movement/complete
