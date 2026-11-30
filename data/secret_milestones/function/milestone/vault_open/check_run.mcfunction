# Interno: {u}
$execute if data storage secret_milestones:claimed vault_open[{u:$(u)}] run return 0
# Sin espacio no se marca como obtenido: se reintenta cada segundo
execute unless function secret_milestones:player/space run return run title @s actionbar {text:"Te espera una recompensa secreta: libera un espacio del inventario",color:"#4FD8C8"}
$data modify storage secret_milestones:claimed vault_open append value {u:$(u)}
function secret_milestones:milestone/vault_open/complete
