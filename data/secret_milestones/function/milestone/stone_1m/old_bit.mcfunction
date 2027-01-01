# Interno: prueba un bit y sigue con el siguiente (recursivo)
scoreboard players operation #try sm.calc = #o sm.calc
scoreboard players operation #try sm.calc += #bit sm.calc
execute store result storage secret_milestones:tmp old.n int 1 run scoreboard players get #try sm.calc
execute if function secret_milestones:milestone/stone_1m/old_any run scoreboard players operation #o sm.calc = #try sm.calc
scoreboard players operation #bit sm.calc /= #2 sm.calc
execute if score #bit sm.calc matches 1.. run function secret_milestones:milestone/stone_1m/old_bit
