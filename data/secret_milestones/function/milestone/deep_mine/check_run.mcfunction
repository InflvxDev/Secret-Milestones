# Interno: {u}
$execute if data storage secret_milestones:claimed deep_mine[{u:$(u)}] run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"dark_aqua"}
$data modify storage secret_milestones:claimed deep_mine append value {u:$(u)}
function secret_milestones:milestone/deep_mine/complete
