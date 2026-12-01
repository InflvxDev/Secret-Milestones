# Interno: {u}
$execute if data storage secret_milestones:claimed villager_deal[{u:$(u)}] run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#2BD96B"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed villager_deal[0] run function secret_milestones:link/reveal {id:"villager_deal"}
$data modify storage secret_milestones:claimed villager_deal append value {u:$(u)}
function secret_milestones:milestone/villager_deal/complete
