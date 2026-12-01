# Interno: {reward}. Botón "Obtener recompensa"
$function secret_milestones:reward/$(reward)
data modify storage secret_milestones:tmp status set value {text:"Recibiste ",color:"green",extra:[{text:""}]}
data modify storage secret_milestones:tmp status.extra[0].text set from storage secret_milestones:tmp m.name
execute at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.8 1
function secret_milestones:admin/detail
