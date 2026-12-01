# Interno: {id, d, s, x, y, z, k}. gen/chorus_nether y gen/chorus_overworld buscan dónde aterrizar (ver
# tools/generate.py, CHORUS_*) y llaman a land, que deja #cf en 1.
$execute in $(d) unless loaded $(x) $(y) $(z) if score @s sm.chw matches 1.. run return 0
$execute in $(d) unless loaded $(x) $(y) $(z) run return run function secret_milestones:item/dimension_chorus/fail {t:"El destino no terminó de cargar: vuelve a intentarlo"}
scoreboard players set #cf sm.calc 0
$execute in $(d) positioned $(x) $(y) $(z) align xyz positioned ~0.5 ~ ~0.5 run function secret_milestones:gen/chorus_$(s)
execute if score #cf sm.calc matches 0 run return run function secret_milestones:item/dimension_chorus/fail {t:"No hay dónde aterrizar cerca del destino"}
function secret_milestones:item/dimension_chorus/done
