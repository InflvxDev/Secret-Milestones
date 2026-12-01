# Interno: {id, num}. Línea del estado en StatsCraft: si sale, con qué número, y si su meta ya se reveló
execute unless data storage secret_milestones:link statscraft run return 0
$execute unless data storage secret_milestones:link on.$(id) run return run data modify storage secret_milestones:tmp ui.body append value {type:"minecraft:plain_message",width:310,contents:{text:"◇ No sale en StatsCraft.",color:"gray"}}
$execute if data storage secret_milestones:claimed $(id)[0] run return run data modify storage secret_milestones:tmp ui.body append value {type:"minecraft:plain_message",width:310,contents:[{text:"◆ En StatsCraft como Hito Secreto #$(num)",color:"green"},{text:"  ·  meta revelada",color:"gold"}]}
$data modify storage secret_milestones:tmp ui.body append value {type:"minecraft:plain_message",width:310,contents:[{text:"◆ En StatsCraft como Hito Secreto #$(num)",color:"green"},{text:"  ·  meta en ???",color:"light_purple"}]}
