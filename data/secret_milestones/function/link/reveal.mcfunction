# Interno: {id}. @s es el primero en completar este hito (se llama justo antes de anotarlo en claimed).
# Si su estadística está activa y StatsCraft está instalado, desde ahora StatsCraft muestra la meta a todos
# (link/export_one marca reveal) y se avisa a los demás sin decir quién fue. Platino no pasa por aquí: ya se anuncia.
$execute unless data storage secret_milestones:link on.$(id) run return 0
function secret_milestones:link/check
execute unless data storage secret_milestones:link statscraft run return 0
$data modify storage secret_milestones:tmp rv set from storage secret_milestones:db stats[{id:"$(id)"}]
tag @s add sm.rvme
tellraw @a[tag=!sm.rvme] [{text:"",color:"gray"},{text:"✦ ",color:"light_purple"},{text:"Alguien completó el "},{text:"Hito Secreto #",color:"light_purple",bold:true,extra:[{storage:"secret_milestones:tmp",nbt:"rv.num"}]},{text:" ("},{storage:"secret_milestones:tmp",nbt:"rv.need",color:"white"},{text:"). Su meta ya se ve en "},{text:"StatsCraft",color:"gold"},{text:"."}]
execute as @a[tag=!sm.rvme] at @s run playsound minecraft:block.enchantment_table.use master @s ~ ~ ~ 0.8 0.8
tag @s remove sm.rvme
data remove storage secret_milestones:tmp rv
