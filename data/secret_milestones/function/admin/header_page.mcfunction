# Interno: {p, t} solo si hay más de una página
$data modify storage secret_milestones:tmp ui.body append value {type:"minecraft:plain_message",width:400,contents:{text:"Página $(p) de $(t)",color:"gray"}}
