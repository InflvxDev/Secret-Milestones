# Interno: como el jugador. #tier = (combo - 1) / 2, como mucho 3.
scoreboard players operation #tier sm.calc = @s sm.combo
scoreboard players remove #tier sm.calc 1
scoreboard players operation #tier sm.calc /= #2 sm.calc
execute if score #tier sm.calc matches 4.. run scoreboard players set #tier sm.calc 3
execute if score #tier sm.calc matches ..-1 run scoreboard players set #tier sm.calc 0
