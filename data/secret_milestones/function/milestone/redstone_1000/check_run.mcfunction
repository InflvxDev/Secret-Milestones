# Interno: {u}
$execute if data storage secret_milestones:claimed redstone_1000[{u:$(u)}] run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"red"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed redstone_1000[0] run function secret_milestones:link/reveal {id:"redstone_1000"}
$data modify storage secret_milestones:claimed redstone_1000 append value {u:$(u)}
function secret_milestones:milestone/redstone_1000/complete
