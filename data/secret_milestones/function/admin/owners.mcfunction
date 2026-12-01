# Interno: {id}. Línea «Lo obtuvieron (N): nombres» del detalle (hasta 12 nombres, después «y N más»)
data modify storage secret_milestones:tmp ow set value {c:0,k:0}
$execute store result storage secret_milestones:tmp ow.c int 1 run data get storage secret_milestones:claimed $(id)
execute if data storage secret_milestones:tmp ow{c:0} run return run data modify storage secret_milestones:tmp ui.body append value {type:"minecraft:plain_message",width:310,contents:{text:"Nadie lo ha obtenido todavía.",color:"gray",italic:true}}
function secret_milestones:admin/owners_head with storage secret_milestones:tmp ow
$data modify storage secret_milestones:tmp oq set from storage secret_milestones:claimed $(id)
scoreboard players set #on sm.calc 0
function secret_milestones:admin/owners_loop
execute store result score #om sm.calc run data get storage secret_milestones:tmp oq
execute if score #om sm.calc matches 1.. run function secret_milestones:admin/owners_more
data remove storage secret_milestones:tmp oq
data remove storage secret_milestones:tmp ow
