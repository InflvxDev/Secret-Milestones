# Interno: {id}. Marcas del botón: ◆ si su estadística está activa, ✔N si N jugadores lo obtuvieron
$execute if data storage secret_milestones:link on.$(id) run data modify storage secret_milestones:tmp ui.actions[-1].label.extra append value {text:" ◆",color:"green"}
$execute if data storage secret_milestones:link on.$(id) run data modify storage secret_milestones:tmp ui.actions[-1].tooltip.extra set value [{text:"\nSu estadística está activa en StatsCraft.",color:"green"}]
data modify storage secret_milestones:tmp lc set value {c:0}
$execute store result storage secret_milestones:tmp lc.c int 1 run data get storage secret_milestones:claimed $(id)
execute unless data storage secret_milestones:tmp lc{c:0} run function secret_milestones:admin/list_count with storage secret_milestones:tmp lc
data remove storage secret_milestones:tmp lc
