# Interno: agrega el nombre de oq[0] y sigue (recursivo, hasta 12)
data modify storage secret_milestones:tmp ou set value {}
data modify storage secret_milestones:tmp ou.u set from storage secret_milestones:tmp oq[0].u
data modify storage secret_milestones:tmp on set value "?"
function secret_milestones:admin/owners_name with storage secret_milestones:tmp ou
execute if score #on sm.calc matches 1.. run data modify storage secret_milestones:tmp ui.body[-1].contents append value {text:", ",color:"dark_gray"}
data modify storage secret_milestones:tmp ui.body[-1].contents append value {text:"",color:"white"}
data modify storage secret_milestones:tmp ui.body[-1].contents[-1].text set from storage secret_milestones:tmp on
data remove storage secret_milestones:tmp oq[0]
scoreboard players add #on sm.calc 1
data remove storage secret_milestones:tmp ou
data remove storage secret_milestones:tmp on
execute if score #on sm.calc matches ..11 if data storage secret_milestones:tmp oq[0] run function secret_milestones:admin/owners_loop
