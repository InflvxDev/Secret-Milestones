# Interno: tmp m (el hito, con u y n). Salen todos los hitos (un multi_action no admite cero botones): los que
# @s no obtuvo en gris, los que ya recuperó tachados, y solo los demás tienen acción.
$execute unless data storage secret_milestones:claimed $(id)[{u:$(u)}] run return run function secret_milestones:item/relic/row_off {t:"Todavía no obtuviste este hito",s:0b}
$execute if data storage secret_milestones:relic $(id)[{u:$(u)}] run return run function secret_milestones:item/relic/row_off {t:"Ya la recuperaste",s:1b}
$data modify storage secret_milestones:tmp ui.actions append value {width:150,label:{text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"$(sprite)",color:"white"},{text:" "},{text:""}]},tooltip:{text:"Recuperar (solo una vez)",color:"gray"},action:{type:"minecraft:run_command",command:"trigger sm.relic set $(n)"}}
data modify storage secret_milestones:tmp ui.actions[-1].label.extra[2].text set from storage secret_milestones:tmp m.name
data modify storage secret_milestones:tmp ui.actions[-1].label.extra[2].color set from storage secret_milestones:tmp m.color
