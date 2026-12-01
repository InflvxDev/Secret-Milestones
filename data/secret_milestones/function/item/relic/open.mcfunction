# Interno: muestra a @s un botón por hito: solo los que obtuvo y no recuperó tienen acción (ver relic/row_run).
# Los botones usan /trigger sm.relic (no hace falta OP); se habilita aquí y se cierra al elegir.
data modify storage secret_milestones:tmp ui set value {type:"minecraft:multi_action",title:{text:"Relicario de Platino",color:"#E5E4E2",bold:true},external_title:{text:"Relicario de Platino",color:"#E5E4E2"},body:[{type:"minecraft:plain_message",width:310,contents:{text:"Recupera una recompensa que hayas perdido. Cada una se puede recuperar una sola vez, y solo si no la tienes encima ni en el cofre de ender.",color:"gray"}}],columns:2,pause:false,after_action:"close",actions:[]}
data modify storage secret_milestones:tmp who set value {}
data modify storage secret_milestones:tmp who.u set from entity @s UUID
execute store result score #total sm.calc run data get storage secret_milestones:db milestones
scoreboard players set #i sm.calc 0
function secret_milestones:item/relic/loop
scoreboard players enable @s sm.relic
execute at @s run playsound minecraft:block.amethyst_block.resonate player @s ~ ~ ~ 0.6 1.5
function secret_milestones:admin/show with storage secret_milestones:tmp
