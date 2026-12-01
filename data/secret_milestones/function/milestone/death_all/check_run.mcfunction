# Interno: {u, id}. El hambre solo mata en Difícil (#diff = 3): ahí también se pide.
$execute if data storage secret_milestones:claimed death_all[{u:$(u)}] run return 0
$execute if score #diff sm.calc matches 3 unless data storage secret_milestones:deaths p$(id).starve run return 0
# Durante la ceremonia de otro hito espera (se reintenta cada segundo): cada hito tiene su momento
execute if score @s sm.cer matches 1.. run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#9B59D0"}
# El primero en completarlo revela la meta en StatsCraft para todos (link/reveal)
execute unless data storage secret_milestones:claimed death_all[0] run function secret_milestones:link/reveal {id:"death_all"}
$data modify storage secret_milestones:claimed death_all append value {u:$(u)}
function secret_milestones:milestone/death_all/complete
