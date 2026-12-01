# Interno: {t}. El viaje no se pudo hacer: avisa y lo cancela.
$title @s actionbar {text:"$(t)",color:"#C77DFF"}
execute at @s run playsound minecraft:block.respawn_anchor.deplete player @s ~ ~ ~ 0.6 1.2
function secret_milestones:item/dimension_chorus/done
# No viajó: no gasta la recarga
scoreboard players set @s sm.chcd 0
function secret_milestones:gen/chorus_ready
