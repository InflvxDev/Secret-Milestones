# Interno: {k}. Suma en #sum cuántos bloques k minó @s según sus estadísticas. Un predicado solo responde si son
# "al menos n", así que el número se busca bit a bit (de 2^23 a 1: hasta 16 millones).
$data modify storage secret_milestones:tmp old set value {k:"$(k)",n:1}
scoreboard players set #o sm.calc 0
scoreboard players set #try sm.calc 0
# Si no minó ninguno, no hace falta buscar
execute unless function secret_milestones:milestone/stone_1m/old_any run return 0
scoreboard players set #bit sm.calc 8388608
function secret_milestones:milestone/stone_1m/old_bit
scoreboard players operation #sum sm.calc += #o sm.calc
