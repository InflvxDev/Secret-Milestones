# Interno: tmp m (el hito, con u). Una sola vez por recompensa, solo de hitos obtenidos, y solo si no la tiene:
# así el Relicario recupera lo perdido sin duplicar nada.
$execute unless data storage secret_milestones:claimed $(id)[{u:$(u)}] run return 0
$execute if data storage secret_milestones:relic $(id)[{u:$(u)}] run return run tellraw @s [{text:"Ya recuperaste ",color:"red"},{text:"$(name)",color:"$(color)"},{text:" una vez.",color:"red"}]
$execute if function secret_milestones:gen/reward_has/$(reward) run return run tellraw @s [{text:"Ya tienes ",color:"red"},{text:"$(name)",color:"$(color)"},{text:" encima.",color:"red"}]
$execute if function secret_milestones:gen/reward_ender/$(reward) run return run tellraw @s [{text:"Ya tienes ",color:"red"},{text:"$(name)",color:"$(color)"},{text:" en el cofre de ender.",color:"red"}]
execute unless function secret_milestones:player/space run return run tellraw @s {text:"Libera un espacio del inventario para recuperarla.",color:"red"}
$data modify storage secret_milestones:relic $(id) append value {u:$(u)}
$function secret_milestones:reward/$(reward)
$tellraw @s [{text:"Relicario: ",color:"#E5E4E2"},{text:"recuperaste ",color:"gray"},{text:"$(name)",color:"$(color)"},{text:". Ya no la podrás recuperar otra vez.",color:"gray"}]
execute at @s run playsound minecraft:block.beacon.power_select player @s ~ ~ ~ 1 1.4
execute at @s run playsound minecraft:block.end_portal_frame.fill player @s ~ ~ ~ 1 1
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.4 0.6 0.4 0.05 30 force @s
