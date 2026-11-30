# Interno: {k}. @s abrió bóvedas desde el último tick: k = n (llave normal) u o (llave ominosa).
# La estadística used:<llave> solo sube cuando la bóveda acepta la llave y suelta el botín: con la llave
# equivocada, o si @s ya la había abierto, no sube. Y cada bóveda le da botín una sola vez a cada jugador.
$scoreboard players operation #n sm.calc = @s sm.vk.$(k)
$scoreboard players reset @s sm.vk.$(k)
execute if entity @s[gamemode=creative] run return 0
data modify storage secret_milestones:tmp who set value {}
$data modify storage secret_milestones:tmp who.k set value "$(k)"
execute store result storage secret_milestones:tmp who.id int 1 run scoreboard players get @s sm.id
function secret_milestones:milestone/vault_open/add with storage secret_milestones:tmp who
