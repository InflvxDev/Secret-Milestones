# Interno: {u, m}. Va en esta pasada si lo obtuvo (#pp 1) o si no (#pp 0)
scoreboard players set #pg sm.calc 0
$execute if data storage secret_milestones:claimed $(m)[{u:$(u)}] run scoreboard players set #pg sm.calc 1
execute unless score #pg sm.calc = #pp sm.calc run return 0
function secret_milestones:admin/progress_row with storage secret_milestones:tmp row
execute if score #pg sm.calc matches 1 run data modify storage secret_milestones:tmp ui.body[-1].contents[0] set value {text:"✔ ",color:"aqua",bold:true}
