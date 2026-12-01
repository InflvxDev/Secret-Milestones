# Interno: {u}. Cuenta haber obtenido los 4 hitos de herramientas, no tenerlas encima:
# perder una no lo quita, y las de "Obtener recompensa" del panel no cuentan.
# El pico vale cualquiera de los tres: Chunk Destroyer (10), Debris Finder (11) o Forge Pick (18).
$execute if data storage secret_milestones:claimed tool_set[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed stone_1m[{u:$(u)}] unless data storage secret_milestones:claimed debris_beacon[{u:$(u)}] unless data storage secret_milestones:claimed ore_mine[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed log_100k[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed soil_250k[{u:$(u)}] run return 0
$execute unless data storage secret_milestones:claimed harvest[{u:$(u)}] run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#7FE9FF"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed tool_set[0] run function secret_milestones:link/reveal {id:"tool_set"}
$data modify storage secret_milestones:claimed tool_set append value {u:$(u)}
function secret_milestones:milestone/tool_set/complete
